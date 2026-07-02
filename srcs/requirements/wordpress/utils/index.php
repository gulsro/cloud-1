<!DOCTYPE html>
<html>
<head>
    <title>Simple PHP and MariaDB Example YOOOO</title>
</head>
<body>

<h1>Simple PHP and MariaDB Example</h1>

<?php
// Database connection parameters
$servername = "mariadb"; // Change this if your database is hosted elsewhere
$username = "gozturk"; // Your database username
$password = "lemonade"; // Your database password
$database = "wordpress"; // Your database name

// Create connection
$conn = new mysqli($servername, $username, $password, $database);

// Check connection
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Query to retrieve data from a table named 'users'
$sql = "SELECT id, name, email FROM users";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    // Output data of each row
    echo "<table border='1'>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
            </tr>";
    while($row = $result->fetch_assoc()) {
        echo "<tr>
                <td>".$row["id"]."</td>
                <td>".$row["name"]."</td>
                <td>".$row["email"]."</td>
              </tr>";
    }
    echo "</table>";
} else {
    echo "0 results";
}

// Close connection
$conn->close();
?>

</body>
</html>

