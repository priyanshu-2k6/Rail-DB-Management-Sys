<?php
// Enable error reporting
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

session_start();
$error = "";

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $customer_id = $_POST['customer_id'];
    $name = $_POST['name'];

    // Connect to PostgreSQL
    $conn = pg_connect("host=localhost port=5432 dbname=pro user=postgres password=password");

    if (!$conn) {
        die("Connection failed: " . pg_last_error());
    }

    // Sanitize input
    $customer_id = pg_escape_string($conn, $customer_id);
    $name = pg_escape_string($conn, $name);

    // Check if admin
    if ($customer_id === 'admin' && strtolower($name) === 'admin') {
        $_SESSION['customer_id'] = 'admin';
        header("Location: admin.php");
        exit;
    }

    // Check for passenger in the database
    $query = "SELECT * FROM passenger WHERE ID = '$customer_id' AND First_Name = '$name'";
    $result = pg_query($conn, $query);

    if (pg_num_rows($result) == 1) {
        $_SESSION['customer_id'] = $customer_id;
        header("Location: dashboard.php");
        exit;
    } else {
        $error = "Invalid Passenger ID or Name.";
    }

    pg_close($conn);
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Passenger Login</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 40px;
            background-color: #f2f2f2;
        }
        .login-box {
            width: 300px;
            margin: auto;
            padding: 25px;
            background-color: white;
            box-shadow: 0 0 10px #ccc;
        }
        input[type="text"], input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
        }
        .error {
            color: red;
        }
    </style>
</head>
<body>

<div class="login-box">
    <h2>Login</h2>
    <form method="POST" action="">
        <label for="customer_id">Passenger ID:</label>
        <input type="text" name="customer_id" required>

        <label for="name">First Name:</label>
        <input type="text" name="name" required>

        <input type="submit" value="Login">
    </form>

    <?php if ($error): ?>
        <p class="error"><?php echo htmlspecialchars($error); ?></p>
    <?php endif; ?>
</div>

</body>
</html>
