// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract PaymentContract {
    address payable public owner;
    uint256 public totalBalance;

    event PaymentReceived(address indexed sender, uint256 amount);
    event Withdrawal(address indexed to, uint256 amount);

    constructor() {
        owner = payable(msg.sender);
    }

    // Payable function to receive Ether
    function deposit() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        
        totalBalance += msg.value;
        
        emit PaymentReceived(msg.sender, msg.value);
    }

    // Fallback function to receive Ether
    receive() external payable {
        deposit();
    }

    // Function to withdraw funds
    function withdraw(uint256 amount) public {
        require(msg.sender == owner, "Only owner can withdraw");
        require(amount <= totalBalance, "Insufficient balance");
        
        totalBalance -= amount;
        owner.transfer(amount);
        
        emit Withdrawal(owner, amount);
    }

    // Function to get contract balance
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }

    // Function to get total recorded balance
    function getTotalBalance() public view returns (uint256) {
        return totalBalance;
    }
}