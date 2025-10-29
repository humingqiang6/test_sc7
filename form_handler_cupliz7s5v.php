<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define the target file for saving form data
$data_file = 'form_data.txt';

// Function to sanitize input data
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted via POST
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Initialize an array to store form data
    $form_data = array();
    
    // Process each form field
    if (isset($_POST['name'])) {
        $form_data['name'] = sanitize_input($_POST['name']);
    }
    
    if (isset($_POST['email'])) {
        $form_data['email'] = sanitize_input($_POST['email']);
    }
    
    if (isset($_POST['message'])) {
        $form_data['message'] = sanitize_input($_POST['message']);
    }
    
    // Add timestamp
    $form_data['timestamp'] = date('Y-m-d H:i:s');
    
    // Convert data to string format for saving
    $entry = "Name: " . $form_data['name'] . "\n";
    $entry .= "Email: " . $form_data['email'] . "\n";
    $entry .= "Message: " . $form_data['message'] . "\n";
    $entry .= "Timestamp: " . $form_data['timestamp'] . "\n";
    $entry .= "--------------------------\n";
    
    // Save the form data to a file
    if (file_put_contents($data_file, $entry, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Thank you for your submission. Your data has been saved.</p>";
        echo "<p><a href=''>Submit another form</a></p>";
    } else {
        echo "<h2>Error!</h2>";
        echo "<p>There was an error saving your data.</p>";
    }
    
} else {
    // Display the form if not submitted
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            textarea { height: 100px; }
            button { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" required></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>