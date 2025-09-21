<?php
include "config.php";
include "utils.php";

$dbConn =  connect($db);
// SELECT 
if ($_SERVER['REQUEST_METHOD'] == 'GET')
{
    if (isset($_GET['idCategoria']))
{
    $idCategoria = $_GET['idCategoria'];
    $sql = $dbConn->prepare("SELECT * from categorias where idCategoria =:idCategoria");
    $sql->bindValue(':idCategoria', $idCategoria);
    $sql->execute();
    header("HTTP/1.1 200 OK");
    echo json_encode( $sql->fetch(PDO::FETCH_ASSOC)  );
    exit();

	  }

	  else {
      //Mostrar lista de post
      $sql = $dbConn->prepare("SELECT * FROM categorias");
      $sql->execute();
      $sql->setFetchMode(PDO::FETCH_ASSOC);
      header("HTTP/1.1 200 OK");
      echo json_encode( $sql->fetchAll()  );
      exit();
	}
}

//INSERTAR
if ($_SERVER['REQUEST_METHOD'] == 'POST')
{
     $input = $_POST;
     $sql="INSERT INTO 
                  categorias(idCategoria, 
                         nombre) 
           VALUES (NULL, 
           :nombre)";
     $statement = $dbConn->prepare($sql);
     bindAllValues($statement, $input);
     $statement->execute();
     $postCodigo = $dbConn->lastInsertId();
     if($postCodigo)
     {
       $input['idCategoria'] = $postCodigo;
       header("HTTP/1.1 200 OK");
       echo json_encode($input);
       exit();
      }else{
        echo json_encode("ERROR");
      }
}
//Eliminar
if ($_SERVER['REQUEST_METHOD'] == 'DELETE')
{
	$codigo = $_GET['idCategoria'];
  $statement = $dbConn->prepare("DELETE FROM  categorias where idCategoria=:idCategoria");
  $statement->bindValue(':idCategoria', $codigo);
  $statement->execute();
	header("HTTP/1.1 200 OK");
	exit();
}
//Actualizar
if ($_SERVER['REQUEST_METHOD'] == 'PUT')
{
    $input = $_GET;
    $postCodigo = $input['idCategoria'];
    $fields = getParams($input);

    $sql = "
          UPDATE categorias
          SET $fields
          WHERE idCategoria='$postCodigo'
           ";

    $statement = $dbConn->prepare($sql);
    bindAllValues($statement, $input);

    $statement->execute();
    header("HTTP/1.1 200 OK");
    exit();
}
?>