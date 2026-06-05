<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ติดตั้งฐานข้อมูล - SRTET Standalone Player</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .container {
            background: white;
            border-radius: 15px;
            padding: 40px;
            max-width: 600px;
            width: 100%;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
        }
        
        h1 {
            color: #667eea;
            margin-bottom: 10px;
        }
        
        .subtitle {
            color: #718096;
            margin-bottom: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            color: #2d3748;
            font-weight: 600;
        }
        
        input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }
        
        input:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .btn {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.3s;
        }
        
        .btn:hover {
            transform: translateY(-2px);
        }
        
        .btn:disabled {
            background: #cbd5e0;
            cursor: not-allowed;
            transform: none;
        }
        
        .result {
            margin-top: 20px;
            padding: 15px;
            border-radius: 8px;
            display: none;
        }
        
        .result.success {
            background: #d1fae5;
            color: #065f46;
            border: 2px solid #10b981;
        }
        
        .result.error {
            background: #fee2e2;
            color: #991b1b;
            border: 2px solid #ef4444;
        }
        
        .result.show {
            display: block;
        }
        
        .note {
            background: #fef3c7;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #f59e0b;
        }
        
        .note strong {
            color: #92400e;
        }
        
        pre {
            background: #f7fafc;
            padding: 10px;
            border-radius: 5px;
            overflow-x: auto;
            font-size: 0.9rem;
            margin: 10px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔧 ติดตั้งฐานข้อมูล</h1>
        <p class="subtitle">SRTET Standalone Player - Database Installer</p>
        
        <div class="note">
            <strong>⚠️ หมายเหตุ:</strong> กรุณาตรวจสอบให้แน่ใจว่า MySQL Server ทำงานอยู่ และคุณมีสิทธิ์ในการสร้างฐานข้อมูล
        </div>
        
        <form id="installForm" method="post">
            <div class="form-group">
                <label for="host">MySQL Host</label>
                <input type="text" id="host" name="host" value="localhost" required>
            </div>
            
            <div class="form-group">
                <label for="port">Port</label>
                <input type="number" id="port" name="port" value="3306" required>
            </div>
            
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="username" value="root" required>
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="(ว่างไว้ถ้าไม่มี password)">
            </div>
            
            <button type="submit" class="btn">🚀 เริ่มติดตั้ง</button>
        </form>
        
        <div id="result" class="result"></div>
    </div>
    
    <script>
        document.getElementById('installForm').addEventListener('submit', async function(e) {
            e.preventDefault();
            
            const btn = this.querySelector('.btn');
            const result = document.getElementById('result');
            
            btn.disabled = true;
            btn.textContent = '⏳ กำลังติดตั้ง...';
            result.classList.remove('show', 'success', 'error');
            
            const formData = new FormData(this);
            
            try {
                const response = await fetch('install.php?do=install', {
                    method: 'POST',
                    body: formData
                });
                
                const data = await response.json();
                
                if (data.success) {
                    result.className = 'result success show';
                    result.innerHTML = `
                        <h3>✅ ติดตั้งสำเร็จ!</h3>
                        <p>${data.message}</p>
                        ${data.details ? `<pre>${data.details}</pre>` : ''}
                        <p style="margin-top: 15px;">
                            <strong>ขั้นตอนถัดไป:</strong><br>
                            1. ปรับแต่ง db_config.php ให้ตรงกับการตั้งค่าของคุณ<br>
                            2. ลบไฟล์ install.php เพื่อความปลอดภัย<br>
                            3. เริ่มใช้งาน: <a href="index.php">เข้าสู่ระบบ</a>
                        </p>
                    `;
                } else {
                    result.className = 'result error show';
                    result.innerHTML = `
                        <h3>❌ เกิดข้อผิดพลาด</h3>
                        <p>${data.error}</p>
                        ${data.details ? `<pre>${data.details}</pre>` : ''}
                    `;
                }
            } catch (error) {
                result.className = 'result error show';
                result.innerHTML = `
                    <h3>❌ เกิดข้อผิดพลาดในการเชื่อมต่อ</h3>
                    <p>${error.message}</p>
                `;
            } finally {
                btn.disabled = false;
                btn.textContent = '🚀 เริ่มติดตั้ง';
            }
        });
    </script>
</body>
</html>

<?php
// Database Installation Script
if (isset($_GET['do']) && $_GET['do'] === 'install') {
    header('Content-Type: application/json; charset=utf-8');
    
    $host = $_POST['host'] ?? 'localhost';
    $port = $_POST['port'] ?? 3306;
    $username = $_POST['username'] ?? 'root';
    $password = $_POST['password'] ?? '';
    
    try {
        // เชื่อมต่อ MySQL (ยังไม่เลือก database)
        $pdo = new PDO(
            "mysql:host=$host;port=$port;charset=utf8mb4",
            $username,
            $password,
            [
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
            ]
        );
        
        // อ่านไฟล์ SQL
        $sqlFile = __DIR__ . '/database.sql';
        if (!file_exists($sqlFile)) {
            throw new Exception('ไม่พบไฟล์ database.sql');
        }
        
        $sql = file_get_contents($sqlFile);
        
        // แยก statements (ตัดคำสั่งที่เป็น comment ออก)
        $statements = array_filter(
            array_map('trim', explode(';', $sql)),
            function($stmt) {
                return !empty($stmt) && 
                       !preg_match('/^--/', $stmt) && 
                       !preg_match('/^\/\*/', $stmt);
            }
        );
        
        $executed = 0;
        $errors = [];
        
        foreach ($statements as $statement) {
            try {
                $pdo->exec($statement);
                $executed++;
            } catch (PDOException $e) {
                // เก็บ error แต่ยังทำต่อ (บาง statement อาจ duplicate)
                $errors[] = substr($statement, 0, 50) . '... : ' . $e->getMessage();
            }
        }
        
        echo json_encode([
            'success' => true,
            'message' => "ติดตั้งฐานข้อมูลสำเร็จ! ดำเนินการ $executed statements",
            'details' => count($errors) > 0 ? 
                "คำเตือน (สามารถละเว้นได้):\n" . implode("\n", array_slice($errors, 0, 5)) : 
                null
        ], JSON_UNESCAPED_UNICODE);
        
    } catch (PDOException $e) {
        echo json_encode([
            'success' => false,
            'error' => 'ไม่สามารถเชื่อมต่อ MySQL ได้',
            'details' => $e->getMessage()
        ], JSON_UNESCAPED_UNICODE);
        
    } catch (Exception $e) {
        echo json_encode([
            'success' => false,
            'error' => $e->getMessage()
        ], JSON_UNESCAPED_UNICODE);
    }
    
    exit;
}
?>
