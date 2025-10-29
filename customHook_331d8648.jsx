import { useState, useCallback } from 'react';

/**
 * A custom hook that provides counter functionality with increment, decrement, and reset operations
 * @param {number} initialValue - The initial value for the counter (default is 0)
 * @returns {object} An object containing the count value and control functions
 */
function useCustomCounter(initialValue = 0) {
  const [count, setCount] = useState(initialValue);

  const increment = useCallback(() => {
    setCount(prevCount => prevCount + 1);
  }, []);

  const decrement = useCallback(() => {
    setCount(prevCount => prevCount - 1);
  }, []);

  const reset = useCallback(() => {
    setCount(initialValue);
  }, [initialValue]);

  const setValue = useCallback((value) => {
    setCount(value);
  }, []);

  return {
    count,
    increment,
    decrement,
    reset,
    setValue
  };
}

export default useCustomCounter;