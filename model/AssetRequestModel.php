<?php
require_once __DIR__ . '/../config/database.php';

class AssetRequestModel {
    private PDO $db;

    public function __construct() {
        $this->db = Database::getConnection();
    }

    public function findAll(): array {
        $stmt = $this->db->query(
            'SELECT r.*, u.name AS user_name, u.role AS user_role
             FROM asset_requests r
             LEFT JOIN users u ON r.user_id = u.id
             ORDER BY r.created_at DESC'
        );
        return $stmt->fetchAll();
    }

    public function findByUser(int $userId): array {
        $stmt = $this->db->prepare(
            'SELECT r.*, u.name AS user_name
             FROM asset_requests r
             LEFT JOIN users u ON r.user_id = u.id
             WHERE r.user_id = ?
             ORDER BY r.created_at DESC'
        );
        $stmt->execute([$userId]);
        return $stmt->fetchAll();
    }

    public function findById(int $id): array|false {
        $stmt = $this->db->prepare(
            'SELECT r.*, u.name AS user_name, u.role AS user_role
             FROM asset_requests r
             LEFT JOIN users u ON r.user_id = u.id
             WHERE r.id = ?'
        );
        $stmt->execute([$id]);
        return $stmt->fetch();
    }

    public function findByStatus(string $status): array {
        $stmt = $this->db->prepare(
            'SELECT r.*, u.name AS user_name, u.role AS user_role
             FROM asset_requests r
             LEFT JOIN users u ON r.user_id = u.id
             WHERE r.status = ?
             ORDER BY r.created_at DESC'
        );
        $stmt->execute([$status]);
        return $stmt->fetchAll();
    }

    public function generateTicketNumber(): string {
        $prefix = 'REQ-' . date('Ymd') . '-';
        $stmt   = $this->db->prepare(
            "SELECT ticket_number FROM asset_requests
             WHERE ticket_number LIKE ? ORDER BY id DESC LIMIT 1"
        );
        $stmt->execute([$prefix . '%']);
        $last = $stmt->fetchColumn();
        $seq  = $last ? (int) substr($last, strrpos($last, '-') + 1) + 1 : 1;
        return $prefix . str_pad($seq, 4, '0', STR_PAD_LEFT);
    }

    public function create(array $data): int {
        $stmt = $this->db->prepare(
            'INSERT INTO asset_requests
               (ticket_number, user_id, requestor_name, department, position,
                asset_type, asset_category, quantity, priority, reason,
                date_needed, notes, attachment_path)
             VALUES
               (:ticket_number, :user_id, :requestor_name, :department, :position,
                :asset_type, :asset_category, :quantity, :priority, :reason,
                :date_needed, :notes, :attachment_path)'
        );
        $stmt->execute([
            ':ticket_number'   => $data['ticket_number'],
            ':user_id'         => $data['user_id'],
            ':requestor_name'  => $data['requestor_name'],
            ':department'      => $data['department']      ?? null,
            ':position'        => $data['position']        ?? null,
            ':asset_type'      => $data['asset_type'],
            ':asset_category'  => $data['asset_category']  ?? null,
            ':quantity'        => $data['quantity']         ?? 1,
            ':priority'        => $data['priority']         ?? 'medium',
            ':reason'          => $data['reason'],
            ':date_needed'     => $data['date_needed']      ?? null,
            ':notes'           => $data['notes']            ?? null,
            ':attachment_path' => $data['attachment_path']  ?? null,
        ]);
        return (int) $this->db->lastInsertId();
    }

    public function updateStatus(int $id, string $status, array $extra = []): bool {
        $fields = ['status' => $status];
        if ($status === 'approved') {
            $fields['approved_by'] = $extra['approved_by'] ?? null;
            $fields['approved_at'] = date('Y-m-d H:i:s');
            $fields['admin_notes'] = $extra['admin_notes'] ?? null;
            $fields['qty_approved']= $extra['qty_approved'] ?? null;
        } elseif ($status === 'declined') {
            $fields['admin_notes'] = $extra['admin_notes'] ?? null;
        }
        $set  = implode(', ', array_map(fn($k) => "`$k` = ?", array_keys($fields)));
        $stmt = $this->db->prepare("UPDATE asset_requests SET $set WHERE id = ?");
        return $stmt->execute([...array_values($fields), $id]);
    }

    public function delete(int $id): bool {
        $stmt = $this->db->prepare('DELETE FROM asset_requests WHERE id = ?');
        return $stmt->execute([$id]);
    }

    public function getStats(?int $userId = null): array {
        if ($userId) {
            $base = 'SELECT status, COUNT(*) AS cnt FROM asset_requests WHERE user_id = ? GROUP BY status';
            $stmt = $this->db->prepare($base);
            $stmt->execute([$userId]);
        } else {
            $stmt = $this->db->query('SELECT status, COUNT(*) AS cnt FROM asset_requests GROUP BY status');
        }
        $rows    = $stmt->fetchAll();
        $result  = ['total' => 0, 'pending' => 0, 'approved' => 0, 'declined' => 0];
        foreach ($rows as $r) {
            $result[$r['status']] = (int) $r['cnt'];
            $result['total']     += (int) $r['cnt'];
        }
        return $result;
    }

    public function getDb(): PDO { return $this->db; }
}
