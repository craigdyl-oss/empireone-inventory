<?php
require_once __DIR__ . '/../services/AssetRequestService.php';
require_once __DIR__ . '/../model/NotificationModel.php';

class AssetRequestController {
    private AssetRequestService $service;
    private NotificationModel   $notif;

    public function __construct() {
        $this->service = new AssetRequestService();
        $this->notif   = new NotificationModel();
    }

    public function handle(string $method, ?int $id, array $body, array $query): void {
        $user   = $_SESSION['user'] ?? null;
        $userId = (int)($user['id']   ?? 0);
        $role   = $user['role']        ?? '';

        // GET /api/asset-requests?stats=1
        if ($method === 'GET' && isset($query['stats'])) {
            $uid = in_array($role, ['hr','tl']) ? $userId : null;
            $this->respond(['success' => true, 'data' => $this->service->getStats($uid)]);
            return;
        }

        // GET /api/asset-requests?notifications=1
        if ($method === 'GET' && isset($query['notifications'])) {
            $this->respond(['success' => true, 'data' => $this->notif->findByUser($userId)]);
            return;
        }

        // GET /api/asset-requests?notif_count=1
        if ($method === 'GET' && isset($query['notif_count'])) {
            $this->respond(['success' => true, 'data' => ['count' => $this->notif->countUnread($userId)]]);
            return;
        }

        // POST /api/asset-requests?mark_read=1
        if ($method === 'POST' && isset($query['mark_read'])) {
            $this->notif->markAllRead($userId);
            $this->respond(['success' => true]);
            return;
        }

        // POST /api/asset-requests/{id}?action=approve|decline
        if ($method === 'POST' && $id && isset($query['action'])) {
            $this->requireAdmin($role);
            $approver = $user['name'] ?? 'Admin';
            if ($query['action'] === 'approve') {
                $result = $this->service->approve($id, $body, $approver);
            } else {
                $result = $this->service->decline($id, $body, $approver);
            }
            $this->respond(['success' => true, 'data' => $result]);
            return;
        }

        match ($method) {
            'GET'    => $id ? $this->show($id, $role, $userId)
                            : $this->index($role, $userId),
            'POST'   => $this->store($body, $userId),
            'DELETE' => $this->destroy($id, $role),
            default  => $this->respond(['error' => 'Method not allowed'], 405),
        };
    }

    private function index(string $role, int $userId): void {
        $data = in_array($role, ['hr','tl'])
            ? $this->service->getByUser($userId)
            : $this->service->getAll();
        $this->respond(['success' => true, 'data' => $data]);
    }

    private function show(int $id, string $role, int $userId): void {
        $req = $this->service->getById($id);
        if (in_array($role, ['hr','tl']) && (int)$req['user_id'] !== $userId)
            $this->respond(['error' => 'Forbidden'], 403);
        $this->respond(['success' => true, 'data' => $req]);
    }

    private function store(array $body, int $userId): void {
        if (!empty($_POST)) $body = array_merge($body, $_POST);
        $req = $this->service->create($body, $userId);
        $this->respond(['success' => true, 'data' => $req], 201);
    }

    private function destroy(?int $id, string $role): void {
        $this->requireAdmin($role);
        if (!$id) { $this->respond(['error' => 'ID required'], 400); return; }
        $this->service->delete($id);
        $this->respond(['success' => true, 'message' => 'Deleted']);
    }

    private function requireAdmin(string $role): void {
        if ($role !== 'admin') {
            $this->respond(['error' => 'Admin access required'], 403);
            exit;
        }
    }

    private function respond(array $data, int $status = 200): void {
        http_response_code($status);
        echo json_encode($data);
    }
}
