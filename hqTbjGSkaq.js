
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
