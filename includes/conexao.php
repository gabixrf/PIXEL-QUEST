
<?php

$servidor = $_SERVER['SERVER_NAME'] ?? 'localhost';

if ($servidor === 'localhost' || $servidor === '127.0.0.1') {

    // CONEXÃO LOCAL - XAMPP
    $host = "localhost";
    $banco = "pixel-quest";
    $usuario = "root";
    $senha = "";

} else {

    // CONEXÃO ONLINE
    $config = require __DIR__ . '/config.php';

    $host = $config['host'];
    $banco = $config['banco'];
    $usuario = $config['usuario'];
    $senha = $config['senha'];

}

try {

    $conexao = new PDO(
        "mysql:host=$host;dbname=$banco;charset=utf8mb4",
        $usuario,
        $senha
    );

    $conexao->setAttribute(
        PDO::ATTR_ERRMODE,
        PDO::ERRMODE_EXCEPTION
    );

    $conexao->setAttribute(
        PDO::ATTR_DEFAULT_FETCH_MODE,
        PDO::FETCH_ASSOC
    );

} catch (PDOException $erro) {

    die("Erro ao conectar ao banco de dados.");

}

?>
