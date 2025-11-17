<?php
include("../Connection/Connection.php");
session_start();

use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

require '../phpMail/src/Exception.php';
require '../phpMail/src/PHPMailer.php';
require '../phpMail/src/SMTP.php';

// ----------------------------
// CHECK IF USER IS LOGGED IN
// ----------------------------
if (!isset($_SESSION['uid'])) {
    echo "User not logged in";
    exit;
}

$userId = $_SESSION['uid'];

// ----------------------------
// DAILY FLAG FILE (PER USER)
// ----------------------------
$today = date('Y-m-d');
$flagFile = "expense_alert_user_{$userId}_{$today}.txt";

if (file_exists($flagFile)) {
    echo "Today's expense alert already sent to you.";
    exit;
}

// ----------------------------
// GET USER DETAILS
// ----------------------------
$userQuery = "SELECT user_name, user_email, user_expenselimit 
              FROM tbl_user 
              WHERE user_id = '$userId'";

$userResult = $con->query($userQuery);

if ($userResult->num_rows == 0) {
    echo "User not found";
    exit;
}

$user = $userResult->fetch_assoc();

$userName = $user['user_name'];
$userEmail = $user['user_email'];
$expenseLimit = $user['user_expenselimit'];

// If expense limit is 0 or not set, no alert needed
if ($expenseLimit <= 0) {
    echo "No expense limit set.";
    exit;
}

// ----------------------------
// CALCULATE USER'S MONTHLY EXPENSE
// ----------------------------
$expenseQuery = "SELECT SUM(expense_price) AS total 
                 FROM tbl_expense 
                 WHERE user_id = '$userId' 
                   AND MONTH(expense_date) = MONTH(CURDATE()) 
                   AND YEAR(expense_date) = YEAR(CURDATE())";

$expenseResult = $con->query($expenseQuery);
$expenseRow = $expenseResult->fetch_assoc();

$totalExpense = $expenseRow['total'] ?? 0;

// ----------------------------
// CHECK IF USER EXCEEDED LIMIT
// ----------------------------
if ($totalExpense <= $expenseLimit) {
    echo "Your spending is within the limit.";
    exit;
}

// ----------------------------
// SEND MAIL TO LOGGED-IN USER
// ----------------------------
$mail = new PHPMailer(true);

try {
    $mail->isSMTP();
    $mail->Host = 'smtp.gmail.com';
    $mail->SMTPAuth = true;
    $mail->Username = 'infofinanza123@gmail.com';
    $mail->Password = 'ginu ynbj ngfa glyy';
    $mail->SMTPSecure = 'ssl';
    $mail->Port = 465;

    $mail->setFrom('infofinanza123@gmail.com', 'Finanza - Expense Alert');
    $mail->addAddress($userEmail);

    $mail->isHTML(true);
    $mail->Subject = "Expense Limit Exceeded";

    $mail->Body = "
        Hello $userName,<br><br>
        You have exceeded your monthly expense limit of <b>₹$expenseLimit</b>.<br>
        Your total expenses this month: <b>₹$totalExpense</b>.<br><br>
        Please review your spending and adjust accordingly.<br><br>
        Regards,<br>
        Finanza Team
    ";

    $mail->send();

    // Create daily flag file for this user
    file_put_contents($flagFile, "Alert sent on $today");

    echo "Expense alert email sent successfully!";

} catch (Exception $e) {
    echo "Failed to send email. Error: {$mail->ErrorInfo}";
}
?>