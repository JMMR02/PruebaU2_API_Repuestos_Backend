<?php
include "config.php";
include "utils.php";

$dbConn = connect($db);

// OBTENER PRODUCTOS
if ($_SERVER['REQUEST_METHOD'] == 'GET') {

    // 🔹 Obtener un solo producto por id
    if (isset($_GET['idProductos'])) {
        $idProductos = $_GET['idProductos'];
        $sql = $dbConn->prepare("
            SELECT p.idProductos AS idProducto,
                   p.nombre,
                   p.descripcion,
                   p.precio,
                   p.idCategoria,
                   c.nombre AS categoriaNombre
            FROM productos p
            LEFT JOIN categorias c ON p.idCategoria = c.idCategoria
            WHERE p.idProductos = :idProductos
        ");
        $sql->bindValue(':idProductos', $idProductos);
        $sql->execute();

        header("HTTP/1.1 200 OK");
        echo json_encode($sql->fetch(PDO::FETCH_ASSOC));
        exit();
    } 
    else {
        // 🔹 Obtener lista de todos los productos
        $sql = $dbConn->prepare("
            SELECT p.idProductos AS idProducto,
                   p.nombre,
                   p.descripcion,
                   p.precio,
                   p.idCategoria,
                   c.nombre AS categoriaNombre
            FROM productos p
            LEFT JOIN categorias c ON p.idCategoria = c.idCategoria
        ");
        $sql->execute();
        $sql->setFetchMode(PDO::FETCH_ASSOC);

        header("HTTP/1.1 200 OK");
        echo json_encode($sql->fetchAll());
        exit();
    }
}

// INSERTAR PRODUCTO
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $input = $_POST;
    $sql = "INSERT INTO productos (nombre, descripcion, precio, idCategoria)
            VALUES (:nombre, :descripcion, :precio, :idCategoria)";
    $statement = $dbConn->prepare($sql);
    bindAllValues($statement, $input);
    $statement->execute();

    $postCodigo = $dbConn->lastInsertId();
    if ($postCodigo) {
        $input['idProductos'] = $postCodigo;
        header("HTTP/1.1 200 OK");
        echo json_encode($input);
        exit();
    } else {
        echo json_encode("ERROR");
    }
}

// ELIMINAR PRODUCTO
if ($_SERVER['REQUEST_METHOD'] == 'DELETE') {
    if (!isset($_GET['idProductos'])) {
        header("HTTP/1.1 400 Bad Request");
        echo json_encode(["error" => "idProductos requerido"]);
        exit();
    }
    $codigo = $_GET['idProductos'];
    $statement = $dbConn->prepare("DELETE FROM productos WHERE idProductos = :idProductos");
    $statement->bindValue(':idProductos', $codigo);
    $statement->execute();

    header("HTTP/1.1 200 OK");
    echo json_encode(["success" => true]);
    exit();
}

// ACTUALIZAR PRODUCTO
if ($_SERVER['REQUEST_METHOD'] == 'PUT') {
    if (!isset($_GET['idProductos'])) {
        header("HTTP/1.1 400 Bad Request");
        echo json_encode(["error" => "idProductos requerido"]);
        exit();
    }
    $input = $_GET;
    $postCodigo = $input['idProductos'];
    $fields = getParams($input);

    $sql = "UPDATE productos SET $fields WHERE idProductos = :idProductos";
    $statement = $dbConn->prepare($sql);
    bindAllValues($statement, $input);
    $statement->bindValue(':idProductos', $postCodigo);
    $statement->execute();

    header("HTTP/1.1 200 OK");
    echo json_encode(["success" => true]);
    exit();
}
?>
