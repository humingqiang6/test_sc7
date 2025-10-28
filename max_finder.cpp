#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string filename = "output_";
    for (int i = 0; i < 8; ++i) {
        filename += charset[dis(gen)];
    }
    filename += ".txt";
    
    return filename;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5, 6, 4};
    
    if (arr.empty()) {
        std::cout << "Array is empty!" << std::endl;
        return 1;
    }
    
    // Find maximum element
    int maxElement = *std::max_element(arr.begin(), arr.end());
    
    // Generate random filename
    std::string filename = generateRandomFilename();
    
    // Write the maximum element to the file
    std::ofstream outFile(filename);
    if (outFile.is_open()) {
        outFile << maxElement << std::endl;
        outFile.close();
        std::cout << "Maximum element " << maxElement << " written to file: " << filename << std::endl;
    } else {
        std::cout << "Error: Could not open file for writing!" << std::endl;
        return 1;
    }
    
    return 0;
}