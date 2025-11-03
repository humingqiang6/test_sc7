import psutil
import csv
import time
import os

# Generate a unique filename based on current timestamp
timestamp = str(int(time.time()))
filename = f"processes_{timestamp}.csv"

# Get list of processes
processes = []
for proc in psutil.process_iter(['pid', 'name', 'username', 'status']):
    try:
        processes.append(proc.info)
    except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
        # Handle processes that might have terminated or are inaccessible
        pass

# Write processes to CSV file
with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
    if processes:
        fieldnames = ['pid', 'name', 'username', 'status']
        writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
        
        writer.writeheader()
        for proc in processes:
            writer.writerow(proc)

print(f"Processes saved to {filename}")