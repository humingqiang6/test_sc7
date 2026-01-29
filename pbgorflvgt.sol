// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract payableContract {
    address public owner;
    uint256 public balance;

    constructor() {
        owner = msg.sender;
    }

    // Payable function to receive ETH
    function deposit() external payable {
        require(msg.value > 0, "Must send ETH");
        balance += msg.value;
    }

    // Function to withdraw ETH
    function withdraw(uint256 amount) external {
        require(msg.sender == owner, "Not owner");
        require(amount <= balance, "Insufficient balance");
        
        balance -= amount;
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Withdrawal failed");
    }

    // Get contract balance
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
