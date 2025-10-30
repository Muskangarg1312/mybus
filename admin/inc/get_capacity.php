<?php
include 'db_config.php';

if (isset($_POST['source']) && isset($_POST['destination'])) {
    $source = $_POST['source'];
    $destination = $_POST['destination'];

    // Fetch the bus capacity for selected source & destination
    $query = "SELECT capacity FROM buses WHERE source = ? AND destination = ? LIMIT 1";
    $stmt = mysqli_prepare($con, $query);
    mysqli_stmt_bind_param($stmt, "ss", $source, $destination);
    mysqli_stmt_execute($stmt);
    $result = mysqli_stmt_get_result($stmt);

    if ($row = mysqli_fetch_assoc($result)) {
        echo $row['capacity'];
    } else {
        echo 0; // No bus found
    }
}
?>
