<?php
session_start();
require_once('ini/condb.php'); 

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $username = trim($_POST['username']); 
    $password = trim($_POST['password']); 

    // --- ตรวจสอบพนักงานจากฐานข้อมูล (รวม Super Admin ที่อยู่ใน table staff แล้ว) ---
    $stmt = $mysqli->prepare("SELECT id, id_no, staff_name, id_sec, password, assigned_group FROM staff WHERE email = ? OR id_no = ?");
    $stmt->bind_param("ss", $username, $username);
    $stmt->execute();
    $result = $stmt->get_result();
    $user = $result->fetch_assoc();

    // ตรวจสอบรหัสผ่าน
    if ($user && ($password === $user['password'] || password_verify($password, $user['password']))) {
        session_regenerate_id(true);
        
        $_SESSION['staff_id']       = $user['id'];
        $_SESSION['staff_id_no']    = $user['id_no'];
        $_SESSION['admin_name']     = $user['staff_name'];
        $_SESSION['admin_role']     = ($user['assigned_group'] === 'super_admin') ? "super_admin" : ($user['assigned_group'] ?: "User");
        $_SESSION['assigned_group'] = $user['assigned_group']; 

        // =====================================================
        // 🔄 เช็คว่ามี URL ที่จำไว้ก่อนโดนเด้งมาหน้าล็อกอินหรือไม่
        // =====================================================
        if (isset($_SESSION['return_url'])) {
            $redirect_url = $_SESSION['return_url'];
            unset($_SESSION['return_url']); // ล้างค่าทิ้งเพื่อไม่ให้เด้งซ้ำรอยเดิมในครั้งต่อไป
            
            // เด้งกลับไปหน้าที่จำไว้
            header("Location: " . $redirect_url);
            exit();
        } else {
            // ถ้าไม่ได้จำหน้าไหนไว้ ให้เด้งไปหน้าแรกตามปกติ
            header("Location: index.php");
            exit();
        }
        // =====================================================
        
    } else {
        $error = "ชื่อผู้ใช้งาน หรือ รหัสผ่าน ไม่ถูกต้อง";
    }
}
?>
<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - SRTET Admin System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Sarabun:wght@300;400;600;700&display=swap');
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Sarabun', sans-serif; }
        body { 
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            display: flex; align-items: center; justify-content: center; min-height: 100vh; 
        }
        .login-card { 
            background: rgba(255, 255, 255, 0.95); padding: 50px 40px; border-radius: 24px; 
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.08); width: 100%; max-width: 400px; text-align: center;
        }
        .login-card img { max-height: 60px; margin-bottom: 20px; filter: drop-shadow(0 4px 8px rgba(0,0,0,0.1)); }
        .login-header h4 { font-weight: 700; color: #333; font-size: 22px; margin-bottom: 5px; }
        .login-header p { color: #777; font-size: 14px; margin-bottom: 35px; }  
        .input-group { position: relative; margin-bottom: 18px; text-align: left; }
        .input-group i { position: absolute; left: 18px; top: 50%; transform: translateY(-50%); color: #7571f9; font-size: 18px; }
        .form-control { 
            border-radius: 12px; padding: 15px 15px 15px 50px; border: 2px solid #f1f1f1; 
            width: 100%; font-size: 16px; background: #fdfdfd; transition: all 0.3s ease;
        }
        .form-control:focus { border-color: #7571f9; outline: none; box-shadow: 0 0 12px rgba(117, 113, 249, 0.15); }
        .btn-login { 
            background: linear-gradient(to right, #7571f9, #908dfa); color: #fff; border: none; 
            padding: 15px; width: 100%; border-radius: 12px; font-weight: 600; font-size: 16px;
            cursor: pointer; transition: 0.4s; margin-top: 15px; box-shadow: 0 8px 20px rgba(117, 113, 249, 0.25);
        }
        .btn-login:hover { transform: scale(1.02); box-shadow: 0 10px 25px rgba(117, 113, 249, 0.35); }
        .error-msg { 
            background: #fff5f5; color: #ff5e5e; font-size: 13px; padding: 10px;
            border-radius: 8px; margin-bottom: 20px; display: flex; align-items: center;
            justify-content: center; border-left: 4px solid #ff5e5e;
        }
        .back-link { margin-top: 25px; display: block; text-decoration: none; color: #999; font-size: 13px; }
        .back-link:hover { color: #7571f9; }
    </style>
</head>
<body>
    <div class="login-card">
        <img src="images/SRTET_logo.png" alt="SRTET Logo">
        <div class="login-header">
            <h4>ระบบจัดการข้อมูล</h4>
            <p>SRTET Intranet Admin Panel</p>
        </div>

        <?php if(!empty($error)): ?>
            <div class="error-msg">
                <i class="fa-solid fa-circle-exclamation mr-2"></i> 
                <?php echo htmlspecialchars($error); ?>
            </div>
        <?php endif; ?>

        <form action="" method="POST">
            <div class="input-group">
                <input type="text" name="username" class="form-control" placeholder="อีเมล หรือ รหัสพนักงาน" required autocomplete="off">
                <i class="fa-solid fa-user"></i>
            </div>
            <div class="input-group">
                <input type="password" name="password" class="form-control" placeholder="รหัสผ่าน" required>
                <i class="fa-solid fa-lock"></i>
            </div>
            <button type="submit" class="btn-login">เข้าสู่ระบบ</button>
        </form>
        
        <a href="index.php" class="back-link">
            <i class="fa-solid fa-arrow-left"></i> กลับหน้าหลักสำหรับพนักงาน
        </a>
    </div>
</body>
</html>