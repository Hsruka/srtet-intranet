<?php
require_once('ini/condb.php');
if (isset($_GET['id'])) {
    $id = intval($_GET['id']);
    $result = $mysqli->query("SELECT * FROM staff WHERE id = $id");
    echo json_encode($result->fetch_assoc());
}
?>