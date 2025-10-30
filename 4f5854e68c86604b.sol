// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ExampleContract {
    uint256 public myNumber;
    string public myString;
    address public owner;
    bool public isActive;

    constructor(uint256 _myNumber, string memory _myString, bool _isActive) {
        myNumber = _myNumber;
        myString = _myString;
        owner = msg.sender;
        isActive = _isActive;
    }
}