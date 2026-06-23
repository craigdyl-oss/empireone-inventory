<?php
require_once __DIR__ . '/../model/AssetRequestModel.php';
require_once __DIR__ . '/../model/NotificationModel.php';
require_once __DIR__ . '/../model/UserModel.php';
require_once __DIR__ . '/../model/ProductModel.php';
require_once __DIR__ . '/../model/CategoryModel.php';

class AssetRequestService {
    private AssetRequestModel  $model;
    private NotificationModel  $notif;
    private UserModel          $userModel;
    private ProductModel       $productModel;
    private CategoryModel      $categoryModel;

    public function __construct() {
        $this->model         = new AssetRequestModel();
        $this->notif         = new NotificationModel();
        $this->userModel     = new UserModel();
        $this->productModel  = new ProductModel();
        $this->categoryModel = new CategoryModel();
    }

    public function getAll(): array       { return $this->model->findAll(); }
    public function getByUser(int $id): array { return $this->model->findByUser($id); }
    public function getById(int $id): array {
        $r = $this->model->findById($id);
        if (!$r) throw new RuntimeException("Request not found", 404);
        return $r;
    }
    public function getStats(?int $userId = null): array { return $this->model->getStats($userId); }

    public function create(array $data, int $userId): array {
        $this->validateRequired($data, ['requestor_name','asset_type','reason']);
        $data['user_id']       = $userId;
        $data['ticket_number'] = $this->model->generateTicketNumber();
        $data['quantity']      = max(1, (int)($data['quantity'] ?? 1));

        // Handle attachment upload
        if (!empty($_FILES['attachment']) && $_FILES['attachment']['error'] === UPLOAD_ERR_OK) {
            $data['attachment_path'] = $this->saveAttachment($_FILES['attachment']);
        }

        $id  = $this->model->create($data);
        $req = $this->getById($id);

        // Notify all admins
        $this->notif->notifyAdmins(
            $this->model->getDb(),
            "New asset request [{$req['ticket_number']}] from {$req['requestor_name']} — {$req['asset_type']}",
            'request-admin.html'
        );
        return $req;
    }

    public function approve(int $id, array $data, string $approvedBy): array {
        $req = $this->getById($id);
        if ($req['status'] !== 'pending')
            throw new InvalidArgumentException("Request is already {$req['status']}", 409);

        $qtyApproved = (int)($data['qty_approved'] ?? $req['quantity']);

        $this->model->updateStatus($id, 'approved', [
            'approved_by'  => $approvedBy,
            'admin_notes'  => $data['admin_notes'] ?? null,
            'qty_approved' => $qtyApproved,
        ]);

        // ── Auto-create asset in inventory ─────────────────────────────────
        // Try to resolve category_id from the asset_category name
        $categoryId = null;
        if (!empty($req['asset_category'])) {
            $cats = $this->categoryModel->findAll();
            foreach ($cats as $cat) {
                if (strcasecmp(trim($cat['name']), trim($req['asset_category'])) === 0) {
                    $categoryId = (int)$cat['id'];
                    break;
                }
            }
        }

        // Generate a unique SKU: REQ-<ticket>-<timestamp>
        $sku = 'REQ-' . $req['ticket_number'] . '-' . time();

        // Only create if SKU doesn't already exist (idempotency guard)
        if (!$this->productModel->findBySku($sku)) {
            $this->productModel->create([
                'name'        => $req['asset_type'],
                'sku'         => $sku,
                'brand_model' => null,
                'description' => "Auto-created from asset request {$req['ticket_number']}. Requested by: {$req['requestor_name']}.",
                'category_id' => $categoryId,
                'supplier_id' => null,
                'quantity'    => $qtyApproved,
            ]);
        }
        // ───────────────────────────────────────────────────────────────────

        // Notify requestor
        $this->notif->create(
            $req['user_id'],
            "✅ Your request [{$req['ticket_number']}] for {$req['asset_type']} (×{$qtyApproved}) has been approved. It has been added to inventory.",
            'request-dashboard.html'
        );

        return $this->getById($id);
    }

    public function decline(int $id, array $data, string $declinedBy): array {
        $req = $this->getById($id);
        if ($req['status'] !== 'pending') throw new InvalidArgumentException("Request is already {$req['status']}", 409);
        $this->model->updateStatus($id, 'declined', [
            'admin_notes' => $data['admin_notes'] ?? null,
        ]);
        $this->notif->create($req['user_id'],
            "❌ Your request [{$req['ticket_number']}] for {$req['asset_type']} was declined." .
            (!empty($data['admin_notes']) ? " Reason: {$data['admin_notes']}" : ''),
            'request-dashboard.html'
        );
        return $this->getById($id);
    }

    public function delete(int $id): void { $this->model->delete($id); }

    private function saveAttachment(array $file): string {
        $allowed = ['image/jpeg','image/png','image/gif','image/webp','application/pdf',
                    'application/msword','application/vnd.openxmlformats-officedocument.wordprocessingml.document'];
        if (!in_array(mime_content_type($file['tmp_name']), $allowed))
            throw new InvalidArgumentException("Invalid file type", 400);
        if ($file['size'] > 5 * 1024 * 1024)
            throw new InvalidArgumentException("File must be under 5 MB", 400);
        $ext  = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
        $name = 'req_' . uniqid('', true) . '.' . $ext;
        $dir  = __DIR__ . '/../public/uploads/requests/';
        if (!is_dir($dir)) mkdir($dir, 0755, true);
        move_uploaded_file($file['tmp_name'], $dir . $name);
        return 'uploads/requests/' . $name;
    }

    private function validateRequired(array $data, array $keys): void {
        foreach ($keys as $k)
            if (empty($data[$k])) throw new InvalidArgumentException("Field '$k' is required", 400);
    }
}
