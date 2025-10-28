<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Prepare data to save
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Convert to JSON
        $jsonString = json_encode($formData, JSON_PRETTY_PRINT);
        
        // Save to file
        $filename = "form_data_" . date('Y-m-d') . ".json";
        file_put_contents($filename, $jsonString . "\n", FILE_APPEND | LOCK_EX);
        
        // Success response
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Submitted</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .success { color: green; padding: 10px; border: 1px solid green; background-color: #e8f5e8; }
            </style>
        </head>
        <body>
            <div class='success'>
                <h2>Form Submitted Successfully!</h2>
                <p>Thank you for your submission, {$name}.</p>
                <p>We have received your message and will contact you at {$email}.</p>
                <a href='".$_SERVER['PHP_SELF']."'>Submit another form</a>
            </div>
        </body>
        </html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
        <html lang='en'>
        <head>
            <meta charset='UTF-8'>
            <meta name='viewport' content='width=device-width, initial-scale=1.0'>
            <title>Form Errors</title>
            <style>
                body { font-family: Arial, sans-serif; margin: 50px; }
                .error { color: red; padding: 10px; border: 1px solid red; background-color: #ffe8e8; }
            </style>
        </head>
        <body>";
        
        echo "<div class='error'><h2>Please fix the following errors:</h2><ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo "<a href='".$_SERVER['PHP_SELF']."'>Go back to form</a></div></body></html>";
    }
} else {
    // Display the form
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <meta name='viewport' content='width=device-width, initial-scale=1.0'>
        <title>Contact Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 50px; max-width: 600px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; box-sizing: border-box; }
            input[type='submit'] { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; cursor: pointer; }
            input[type='submit']:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method='post' action='".$_SERVER['PHP_SELF']."'>
            <div class='form-group'>
                <label for='name'>Name:</label>
                <input type='text' id='name' name='name' required>
            </div>
            
            <div class='form-group'>
                <label for='email'>Email:</label>
                <input type='email' id='email' name='email' required>
            </div>
            
            <div class='form-group'>
                <label for='message'>Message:</label>
                <textarea id='message' name='message' rows='5' required></textarea>
            </div>
            
            <input type='submit' value='Submit'>
        </form>
    </body>
    </html>";
}
?>