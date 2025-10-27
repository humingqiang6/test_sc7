const { addNumbers } = require('./exampleFunction');
const { expect } = require('chai');

// For Mocha testing framework
// describe and it are globals in Mocha

describe('addNumbers function', () => {
    describe('should correctly add two numbers', () => {
        it('should return 5 when adding 2 and 3', () => {
            const result = addNumbers(2, 3);
            expect(result).to.equal(5);
        });

        it('should return 0 when adding 0 and 0', () => {
            const result = addNumbers(0, 0);
            expect(result).to.equal(0);
        });

        it('should return -1 when adding -3 and 2', () => {
            const result = addNumbers(-3, 2);
            expect(result).to.equal(-1);
        });

        it('should return 3.5 when adding 1.5 and 2', () => {
            const result = addNumbers(1.5, 2);
            expect(result).to.equal(3.5);
        });
    });

    describe('should handle edge cases', () => {
        it('should return a large number when adding large numbers', () => {
            const result = addNumbers(Number.MAX_SAFE_INTEGER, 0);
            expect(result).to.equal(Number.MAX_SAFE_INTEGER);
        });

        it('should throw an error when first parameter is not a number', () => {
            expect(() => addNumbers('not a number', 5)).to.throw('Both parameters must be numbers');
        });

        it('should throw an error when second parameter is not a number', () => {
            expect(() => addNumbers(5, null)).to.throw('Both parameters must be numbers');
        });

        it('should throw an error when both parameters are not numbers', () => {
            expect(() => addNumbers('hello', 'world')).to.throw('Both parameters must be numbers');
        });
    });
});