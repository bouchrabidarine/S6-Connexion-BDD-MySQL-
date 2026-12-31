
<?php
$host = "localhost";
$username = "root";
$password = "WJ28@krhps"; 
$dbname = "blog_n1";

$dsn = "mysql:host=$host;port=3307;dbname=$dbname;charset=utf8mb4";

try {
    $pdo = new PDO($dsn, $username, $password);

    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);

    echo "Connexion réussie";

} catch (PDOException $e) {
    die("Erreur de connexion : " . $e->getMessage());
}
