<?php
session_start();

if (!isset($_SESSION['customer_id']) || $_SESSION['customer_id'] !== 'admin') {
    header("Location: login.php");
    exit;
}

$conn = pg_connect("host=localhost port=5432 dbname=pro user=postgres password=password");

if (!$conn) {
    die("Database connection failed: " . pg_last_error());
}

$output = "";
$error = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $query = $_POST['sql_command'];

    // Only allow SELECT, INSERT, UPDATE, DELETE to avoid dangerous commands
    if (preg_match("/^(SELECT|INSERT|UPDATE|DELETE)/i", trim($query))) {
        $result = @pg_query($conn, $query);

        if ($result) {
            if (pg_num_rows($result) > 0) {
                // Display results in table
                $output .= "<table border='1'><tr>";
                $fields = pg_num_fields($result);
                for ($i = 0; $i < $fields; $i++) {
                    $output .= "<th>" . pg_field_name($result, $i) . "</th>";
                }
                $output .= "</tr>";

                while ($row = pg_fetch_assoc($result)) {
                    $output .= "<tr>";
                    foreach ($row as $cell) {
                        $output .= "<td>" . htmlspecialchars($cell) . "</td>";
                    }
                    $output .= "</tr>";
                }

                $output .= "</table>";
            } else {
                $output = "Query executed successfully.";
            }
        } else {
            $error = pg_last_error($conn);
        }
    } else {
        $error = "Only SELECT, INSERT, UPDATE, DELETE commands are allowed.";
    }
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Panel</title>
    <style>
        textarea { width: 80%; height: 100px; }
        table { border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 8px; }
        .container { width: 80%; margin: auto; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Admin Panel - Execute SQL</h2>
        <form method="POST">
            <label for="sql_command">Enter SQL Command:</label><br>
            <textarea name="sql_command" required></textarea><br><br>
            <input type="submit" value="Execute">
        </form>

        <?php if ($output): ?>
            <h3>Output:</h3>
            <?php echo $output; ?>
        <?php endif; ?>

        <?php if ($error): ?>
            <p style="color: red;"><strong>Error:</strong> <?php echo $error; ?></p>
        <?php endif; ?>

        <br>
        <a href="logout.php">Logout</a>
    </div>
</body>
</html>
