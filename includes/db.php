<?php
// Налаштування підключення до бази даних
define('DB_HOST', 'localhost');
define('DB_NAME', 'donor_center');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_CHARSET', 'utf8mb4');

// Підключення до бази даних
try {
    $pdo = new PDO(
        "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=" . DB_CHARSET,
        DB_USER,
        DB_PASS
    );

    // Налаштування — показувати помилки якщо щось піде не так
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    // Повертати дані як масив PHP (зручніше працювати)
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);

} catch (PDOException $e) {
    // Якщо підключення не вдалось — показати помилку
    die("Помилка підключення до бази даних: " . $e->getMessage());
}