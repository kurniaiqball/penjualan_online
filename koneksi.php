<?php

    $server = "localhost";
    $user = "root";
    $password = "";
    $database = "online_jual";

    $db = mysqli_connect($server, $user, $password, $database);

    if(!$db){
        die("gagal terhubung ke server:" . mysqli_connect_error());
    }
    ?>