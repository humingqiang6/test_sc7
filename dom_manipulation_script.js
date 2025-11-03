// Script to manipulate DOM and save content to a file with random name
const fs = require('fs');
const path = require('path');

// Simulate DOM manipulation using JSDOM for Node.js environment
const { JSDOM } = require('jsdom');

// Create a virtual DOM
const dom = new JSDOM(`<!DOCTYPE html><html><body><p id="text-element">Original text content</p></body></html>`);
const document = dom.window.document;

console.log('Original text content:', document.getElementById('text-element').textContent);

// Manipulate the DOM to change the text
const element = document.getElementById('text-element');
element.textContent = 'Text has been changed by DOM manipulation!';
element.style.color = 'blue';
element.style.fontWeight = 'bold';

console.log('New text content:', element.textContent);

// Generate a random filename
function generateRandomFilename(extension = '.html') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let randomName = '';
    for (let i = 0; i < 10; i++) {
        randomName += characters.charAt(Math.floor(Math.random() * characters.length));
    }
    return randomName + extension;
}

// Create the output with the manipulated DOM
const outputHTML = `<!DOCTYPE html>
<html>
<head>
    <title>DOM Manipulation Result</title>
</head>
<body>
    ${document.body.innerHTML}
    <script>
        console.log("DOM manipulation completed at: " + new Date().toISOString());
    </script>
</body>
</html>`;

// Generate a random filename
const randomFilename = generateRandomFilename('.html');

// Save the manipulated content to a file with the random name
const filePath = path.join(__dirname, randomFilename);
fs.writeFileSync(filePath, outputHTML);

console.log(`DOM manipulation completed! Content saved to: ${filePath}`);

// Also create a JavaScript version of the DOM manipulation script
const jsScriptContent = `
// DOM Manipulation Script
function changeElementText(elementId, newText) {
    const element = document.getElementById(elementId);
    if (element) {
        element.textContent = newText;
        element.style.color = 'blue';
        element.style.fontWeight = 'bold';
        console.log('Text changed to: ' + newText);
        return true;
    } else {
        console.error('Element with ID "' + elementId + '" not found.');
        return false;
    }
}

// Example usage:
// changeElementText('text-element', 'New text content after manipulation');

// Function to generate random filename
function generateRandomFilename(prefix = 'file_', extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let randomPart = '';
    for (let i = 0; i < 10; i++) {
        randomPart += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return prefix + randomPart + extension;
}

// Example of generating a random filename
const randomFileName = generateRandomFilename('output_', '.html');
console.log('Generated random filename: ' + randomFileName);
`;

const jsScriptFilename = generateRandomFilename('.js');
const jsFilePath = path.join(__dirname, jsScriptFilename);
fs.writeFileSync(jsFilePath, jsScriptContent);

console.log(`JavaScript manipulation script saved to: ${jsFilePath}`);

// If running in a browser environment, you would use:
console.log('\\nFor browser usage, you would include this script and call:');
console.log('changeElementText("text-element", "Your new text here");');