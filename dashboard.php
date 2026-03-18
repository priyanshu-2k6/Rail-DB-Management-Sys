<?php
session_start();

// Redirect if not logged in or if admin
if (!isset($_SESSION['customer_id']) || $_SESSION['customer_id'] === 'admin') {
    header("Location: index.php");
    exit;
}

$customer_id = (int)$_SESSION['customer_id'];

// Connect to PostgreSQL
$conn = pg_connect("host=localhost port=5432 dbname=pro user=postgres password=password");
if (!$conn) {
    die("Connection failed: " . pg_last_error());
}

// Fetch passenger details
$query = "SELECT * FROM passenger WHERE ID = $customer_id";
$result = pg_query($conn, $query);
$passenger = pg_fetch_assoc($result);

if (!$passenger) {
    die("Passenger not found.");
}

// Handle action tabs
$action = $_GET['action'] ?? '';
?>
<!DOCTYPE html>
<html>
<head>
    <title>Passenger Dashboard</title>
    <style>
        body { font-family: Arial; padding: 30px; background: #f9f9f9; }
        h2 { margin-bottom: 10px; }
        .section { margin-bottom: 30px; }
        .buttons a {
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            margin-right: 10px;
        }
        .buttons a:hover {
            background-color: #0056b3;
        }
        table {
            border-collapse: collapse;
            width: 95%;
            margin-top: 15px;
            background-color: white;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }
        th { background-color: #f3f3f3; }
        .info-table td { text-align: left; }
    </style>
</head>
<body>

<!-- User Welcome -->
<div class="section">
    <h2>Welcome, <?php echo htmlspecialchars($passenger['first_name'] . ' ' . $passenger['last_name']); ?>!</h2>
</div>

<!-- Passenger Details -->
<div class="section">
    <h3>Your Details</h3>
    <table class="info-table">
        <tr><td><strong>ID:</strong></td><td><?php echo $passenger['id']; ?></td></tr>
        <tr><td><strong>Full Name:</strong></td><td><?php echo $passenger['first_name'] . ' ' . $passenger['middle_name'] . ' ' . $passenger['last_name']; ?></td></tr>
        <tr><td><strong>Gender:</strong></td><td><?php echo $passenger['gender']; ?></td></tr>
        <tr><td><strong>Age:</strong></td><td><?php echo $passenger['age']; ?></td></tr>
        <tr><td><strong>Mobile No:</strong></td><td><?php echo $passenger['mobile_no']; ?></td></tr>
        <tr><td><strong>City:</strong></td><td><?php echo $passenger['city']; ?></td></tr>
        <tr><td><strong>State:</strong></td><td><?php echo $passenger['state']; ?></td></tr>
        <tr><td><strong>Pin Code:</strong></td><td><?php echo $passenger['pin_code']; ?></td></tr>
    </table>
</div>

<!-- Action Buttons -->
<div class="section buttons">
    <a href="dashboard.php?action=tickets">View Your Tickets</a>
    <a href="dashboard.php?action=payments">Payment History</a>
    <a href="dashboard.php?action=status">Ticket Status</a>
    <a href="logout.php" style="background-color: red;">Logout</a>
</div>

<!-- Tickets Section -->
<?php
if ($action === 'tickets') {
    echo "<h3>Your Booked Tickets</h3>";

    $query = "
        SELECT t.*, tr.Train_Name, tr.Destination, tr.Arrival_Time
        FROM ticket t
        JOIN train tr ON t.Train_No = tr.Train_No
        WHERE t.ID = $customer_id
    ";
    $result = pg_query($conn, $query);

    if (pg_num_rows($result) > 0) {
        echo "<table>";
        echo "<tr><th>Ticket ID</th><th>Train</th><th>Destination</th><th>Arrival</th><th>Price</th><th>PNR</th></tr>";
        while ($row = pg_fetch_assoc($result)) {
            echo "<tr>";
            echo "<td>{$row['ticket_id']}</td>";
            echo "<td>{$row['train_name']}</td>";
            echo "<td>{$row['destination']}</td>";
            echo "<td>{$row['arrival_time']}</td>";
            echo "<td>{$row['ticket_price']}</td>";
            echo "<td>{$row['pnr_no']}</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "<p>No tickets found.</p>";
    }
}

// Payment Section
if ($action === 'payments') {
    echo "<h3>Your Payment History</h3>";

    $query = "
        SELECT * FROM payment
        WHERE ID = $customer_id
        ORDER BY Pay_date DESC
    ";
    $result = pg_query($conn, $query);

    if (pg_num_rows($result) > 0) {
        echo "<table>";
        echo "<tr><th>Payment Date</th><th>Ticket ID</th><th>Amount</th><th>Method</th></tr>";
        while ($row = pg_fetch_assoc($result)) {
            echo "<tr>";
            echo "<td>{$row['pay_date']}</td>";
            echo "<td>{$row['ticket_id']}</td>";
            echo "<td>{$row['paid_amt']}</td>";
            echo "<td>{$row['pay_desc']}</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "<p>No payment records found.</p>";
    }
}

// Ticket Status Section
if ($action === 'status') {
    echo "<h3>Your Ticket Status</h3>";

    $query = "
        SELECT ts.*, t.PNR_No
        FROM ticket_status ts
        JOIN ticket t ON ts.Ticket_Id = t.Ticket_Id
        WHERE ts.ID = $customer_id
    ";
    $result = pg_query($conn, $query);

    if (pg_num_rows($result) > 0) {
        echo "<table>";
        echo "<tr><th>Ticket ID</th><th>PNR</th><th>Confirmed</th><th>RAC</th><th>Waiting</th></tr>";
        while ($row = pg_fetch_assoc($result)) {
            echo "<tr>";
            echo "<td>{$row['ticket_id']}</td>";
            echo "<td>{$row['pnr_no']}</td>";
            echo "<td>{$row['confirmed']}</td>";
            echo "<td>{$row['rac']}</td>";
            echo "<td>{$row['waiting']}</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "<p>No ticket status found.</p>";
    }
}

pg_close($conn);
?>

</body>
</html>
