<?php
// Form processing script

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate form data
    if (empty($name) || empty($email)) {
        $error = 'Name and email are required.';
    } else {
        // Save form data to a file or database
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Save to file (in real application, you might save to database)
        $logFile = 'form_submissions.json';
        $existingData = [];
        
        if (file_exists($logFile)) {
            $existingData = json_decode(file_get_contents($logFile), true) ?: [];
        }
        
        $existingData[] = $data;
        file_put_contents($logFile, json_encode($existingData, JSON_PRETTY_PRINT));
        
        $success = 'Form submitted successfully!';
    }
}

// Display form
echo '<!DOCTYPE html>';
echo '<html>';
echo '<head><title>Form Handler</title></head>';
echo '<body>';
echo '<h2>Contact Form</h2>';

if (isset($error)) {
    echo '<p style="color: red;">' . $error . '</p>';
}

if (isset($success)) {
    echo '<p style="color: green;">' . $success . '</p>';
}

echo '<form method="post" action="' . $_SERVER['PHP_SELF'] . '">';
echo '<label for="name">Name:</label><br>';
echo '<input type="text" id="name" name="name" required><br><br>';

echo '<label for="email">Email:</label><br>';
echo '<input type="email" id="email" name="email" required><br><br>';

echo '<label for="message">Message:</label><br>';
echo '<textarea id="message" name="message"></textarea><br><br>';

echo '<input type="submit" value="Submit">';
echo '</form>';
echo '</body>';
echo '</html>';
?>
