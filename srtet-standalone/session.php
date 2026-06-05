<?php
// Anonymous Session Manager for User Tracking
require_once __DIR__ . '/db.php';

class AnonymousSession {
    private static ?string $currentSessionId = null;
    
    /**
     * ดึง session_id ปัจจุบัน (สร้างใหม่ถ้ายังไม่มี)
     */
    public static function getSessionId(): string {
        if (self::$currentSessionId !== null) {
            return self::$currentSessionId;
        }
        
        // ตรวจสอบ cookie
        if (isset($_COOKIE['srtet_session'])) {
            $sessionId = $_COOKIE['srtet_session'];
            
            // ตรวจสอบว่า session_id นี้มีในฐานข้อมูลหรือไม่
            $exists = DB::fetchOne(
                "SELECT session_id FROM sessions WHERE session_id = ? LIMIT 1",
                [$sessionId]
            );
            
            if ($exists) {
                // อัปเดต last_accessed_at
                self::updateLastAccessed($sessionId);
                self::$currentSessionId = $sessionId;
                return $sessionId;
            }
        }
        
        // สร้าง session ใหม่
        return self::createNewSession();
    }
    
    /**
     * สร้าง session ใหม่
     */
    private static function createNewSession(): string {
        // สร้าง unique session_id
        $sessionId = bin2hex(random_bytes(32)); // 64 characters
        
        $userAgent = $_SERVER['HTTP_USER_AGENT'] ?? '';
        $ipAddress = self::getClientIp();
        $now = date('Y-m-d H:i:s');
        
        // บันทึกลง database
        DB::insert(
            "INSERT INTO sessions (session_id, user_agent, ip_address, created_at, last_accessed_at) 
             VALUES (?, ?, ?, ?, ?)",
            [$sessionId, $userAgent, $ipAddress, $now, $now]
        );
        
        // ตั้ง cookie (อายุ 1 ปี)
        setcookie(
            'srtet_session',
            $sessionId,
            time() + (365 * 24 * 60 * 60), // 1 year
            '/',
            '',
            false, // secure (set true for HTTPS)
            true   // httponly
        );
        
        self::$currentSessionId = $sessionId;
        return $sessionId;
    }
    
    /**
     * อัปเดต last_accessed_at
     */
    private static function updateLastAccessed(string $sessionId): void {
        DB::execute(
            "UPDATE sessions SET last_accessed_at = ? WHERE session_id = ?",
            [date('Y-m-d H:i:s'), $sessionId]
        );
    }
    
    /**
     * ดึง IP ของ client
     */
    private static function getClientIp(): string {
        $ip = '';
        
        if (!empty($_SERVER['HTTP_CLIENT_IP'])) {
            $ip = $_SERVER['HTTP_CLIENT_IP'];
        } elseif (!empty($_SERVER['HTTP_X_FORWARDED_FOR'])) {
            $ip = $_SERVER['HTTP_X_FORWARDED_FOR'];
        } else {
            $ip = $_SERVER['REMOTE_ADDR'] ?? '';
        }
        
        // Sanitize IP
        return filter_var($ip, FILTER_VALIDATE_IP) ? $ip : '0.0.0.0';
    }
    
    /**
     * ดึงข้อมูล session ปัจจุบัน
     */
    public static function getSessionInfo(): ?array {
        $sessionId = self::getSessionId();
        
        return DB::fetchOne(
            "SELECT * FROM sessions WHERE session_id = ? LIMIT 1",
            [$sessionId]
        );
    }
    
    /**
     * ล้าง session (ลบ cookie + database)
     */
    public static function clearSession(): void {
        if (isset($_COOKIE['srtet_session'])) {
            $sessionId = $_COOKIE['srtet_session'];
            
            // ลบจาก database
            DB::execute("DELETE FROM sessions WHERE session_id = ?", [$sessionId]);
            DB::execute("DELETE FROM lesson_progress WHERE session_id = ?", [$sessionId]);
            
            // ลบ cookie
            setcookie('srtet_session', '', time() - 3600, '/');
        }
        
        self::$currentSessionId = null;
    }
}
