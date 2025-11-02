/**
 * A simple function that adds two numbers together
 * @param {number} a - First number
 * @param {number} b - Second number
 * @returns {number} The sum of a and b
 */
function addNumbers(a, b) {
    return a + b;
}

/**
 * A function that checks if a number is even
 * @param {number} num - The number to check
 * @returns {boolean} True if the number is even, false otherwise
 */
function isEven(num) {
    return num % 2 === 0;
}

module.exports = {
    addNumbers,
    isEven
};