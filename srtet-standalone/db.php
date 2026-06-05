<?php
// Database Connection Handler
class DB {
    private static ?PDO $pdo = null;
    
    public static function connect(): PDO {
        if (self::$pdo !== null) {
            return self::$pdo;
        }
        
        // อ่านค่าจาก config
        $config = require __DIR__ . '/db_config.php';
        
        try {
            self::$pdo = new PDO(
                $config['dsn'],
                $config['user'],
                $config['pass'],
                $config['options']
            );
            
            return self::$pdo;
        } catch (PDOException $e) {
            error_log('Database connection failed: ' . $e->getMessage());
            http_response_code(500);
            die(json_encode([
                'success' => false,
                'error' => 'Database connection failed'
            ]));
        }
    }
    
    // Helper: Execute query with parameters
    public static function query(string $sql, array $params = []): PDOStatement {
        $pdo = self::connect();
        $stmt = $pdo->prepare($sql);
        $stmt->execute($params);
        return $stmt;
    }
    
    // Helper: Fetch single row
    public static function fetchOne(string $sql, array $params = []): ?array {
        $stmt = self::query($sql, $params);
        $result = $stmt->fetch(PDO::FETCH_ASSOC);
        return $result ?: null;
    }
    
    // Helper: Fetch all rows
    public static function fetchAll(string $sql, array $params = []): array {
        $stmt = self::query($sql, $params);
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    
    // Helper: Insert and return last insert ID
    public static function insert(string $sql, array $params = []): int {
        self::query($sql, $params);
        return (int) self::connect()->lastInsertId();
    }
    
    // Helper: Execute (UPDATE/DELETE) and return affected rows
    public static function execute(string $sql, array $params = []): int {
        $stmt = self::query($sql, $params);
        return $stmt->rowCount();
    }
}
