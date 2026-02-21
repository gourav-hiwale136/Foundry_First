// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Counter {

    uint256 public count = 25;
    address public owner;

    event Increment(address indexed user, uint256 newValue);
    event Decrement(address indexed user, uint256 newValue);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    function increment() public onlyOwner {
        count += 1;
        emit Increment(msg.sender, count);
    }

    function decrement() public onlyOwner {
        require(count > 0, "Cannot go below zero");
        count -= 1;
        emit Decrement(msg.sender, count);
    }
}
