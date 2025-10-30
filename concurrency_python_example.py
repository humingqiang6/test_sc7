#!/usr/bin/env python3

import multiprocessing
import time
import random
import string
import os
from concurrent.futures import ProcessPoolExecutor, as_completed


def generate_random_filename(prefix="concurrent_output", extension=".txt"):
    """Generate a random filename with the given prefix and extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{prefix}_{random_string}{extension}"


def expensive_calculation(n):
    """Simulate an expensive calculation."""
    result = sum(n * i for i in range(10000))
    time.sleep(random.uniform(0.1, 0.5))  # Simulate variable processing time
    return result


def worker_task(task_id):
    """A worker function that performs a task in a separate process."""
    print(f"Worker {task_id} starting...")
    result = expensive_calculation(task_id)
    print(f"Worker {task_id} completed with result: {result}")
    return task_id, result


def run_concurrent_tasks():
    """Run multiple tasks concurrently using processes."""
    print("=== Running Concurrent Tasks Example ===")
    
    # Create a list of tasks
    tasks = list(range(1, 6))  # Tasks 1 to 5
    
    # Use ProcessPoolExecutor to run tasks concurrently
    with ProcessPoolExecutor(max_workers=4) as executor:
        # Submit all tasks
        future_to_task = {executor.submit(worker_task, task_id): task_id for task_id in tasks}
        
        results = []
        for future in as_completed(future_to_task):
            task_id = future_to_task[future]
            try:
                result = future.result()
                results.append(result)
            except Exception as exc:
                print(f'Task {task_id} generated an exception: {exc}')
    
    # Sort results by task ID
    results.sort(key=lambda x: x[0])
    
    # Generate a random filename
    random_filename = generate_random_filename("concurrent_tasks")
    
    # Save results to the file
    content = "Concurrent Process Results:\n"
    for task_id, result in results:
        content += f"Task {task_id}: {result}\n"
    
    with open(random_filename, 'w') as f:
        f.write(content)
    
    print(f"Results saved to {random_filename}")
    return results


def producer_consumer_example():
    """Demonstrate producer-consumer pattern with processes."""
    print("\n=== Running Producer-Consumer Example ===")
    
    # Create a queue for communication between processes
    queue = multiprocessing.Queue()
    
    def producer(queue, producer_id):
        """A function that produces data and puts it in the queue."""
        for i in range(3):
            item = f"Producer-{producer_id}-Item-{i}"
            time.sleep(random.uniform(0.1, 0.3))  # Simulate work
            queue.put(item)
            print(f"Producer {producer_id} produced: {item}")
        print(f"Producer {producer_id} finished")
    
    def consumer(queue, consumer_id, num_items):
        """A function that consumes data from the queue."""
        items_consumed = 0
        while items_consumed < num_items:
            try:
                item = queue.get(timeout=1)  # Wait for an item with timeout
                time.sleep(random.uniform(0.1, 0.2))  # Simulate processing time
                print(f"Consumer {consumer_id} consumed: {item}")
                items_consumed += 1
            except:
                # Queue is empty and timeout occurred
                break
        print(f"Consumer {consumer_id} finished")
    
    # Start producer processes
    producers = []
    for i in range(2):
        p = multiprocessing.Process(target=producer, args=(queue, i))
        p.start()
        producers.append(p)
    
    # Start consumer processes
    consumers = []
    for i in range(2):
        c = multiprocessing.Process(target=consumer, args=(queue, i, 3))
        c.start()
        consumers.append(c)
    
    # Wait for all processes to complete
    for p in producers:
        p.join()
    
    for c in consumers:
        c.join()
    
    # Generate a random filename
    random_filename = generate_random_filename("producer_consumer")
    
    # Save a summary to the file
    summary = f"Producer-Consumer example completed with {len(producers)} producers and {len(consumers)} consumers"
    with open(random_filename, 'w') as f:
        f.write(summary)
    
    print(f"Summary saved to {random_filename}")


def shared_memory_example():
    """Demonstrate processes sharing memory."""
    print("\n=== Running Shared Memory Example ===")
    
    # Shared memory value
    shared_value = multiprocessing.Value('i', 0)  # 'i' for integer
    lock = multiprocessing.Lock()
    
    def incrementer(shared_value, lock, worker_id):
        """A function that increments the shared value."""
        for _ in range(1000):
            with lock:  # Acquire lock to prevent race conditions
                current = shared_value.value
                time.sleep(0.0001)  # Simulate small delay
                shared_value.value = current + 1
        print(f"Worker {worker_id} finished incrementing")
    
    # Start multiple processes that will increment the shared value
    processes = []
    for i in range(4):
        p = multiprocessing.Process(target=incrementer, args=(shared_value, lock, i))
        p.start()
        processes.append(p)
    
    # Wait for all processes to complete
    for p in processes:
        p.join()
    
    print(f"Final shared value: {shared_value.value}")
    
    # Generate a random filename
    random_filename = generate_random_filename("shared_memory")
    
    # Save the final value to the file
    with open(random_filename, 'w') as f:
        f.write(f"Final shared value after all processes: {shared_value.value}\n")
        f.write(f"Expected value if no race condition: {4 * 1000}")
    
    print(f"Results saved to {random_filename}")


if __name__ == "__main__":
    print("Starting concurrency examples in Python...")
    
    # Run the concurrent tasks example
    results = run_concurrent_tasks()
    
    # Run the producer-consumer example
    producer_consumer_example()
    
    # Run the shared memory example
    shared_memory_example()
    
    print("\nAll examples completed!")
    
    # List all generated files
    print("\nGenerated files:")
    for file in os.listdir('.'):
        if file.startswith('concurrent_output_') or file.startswith('producer_consumer_') or file.startswith('shared_memory_'):
            print(f"  - {file}")