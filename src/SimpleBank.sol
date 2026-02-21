// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleBank {

    struct Account {
        string name;
        uint256 age;
        uint256 balance;
        bool isRegistered;
    }

    mapping(address => Account) private accounts;

    uint256 public totalBankBalance;
    address public owner;

    event Registered(address indexed user, string name, uint256 age);
    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyRegistered() {
        require(accounts[msg.sender].isRegistered, "Not registered");
        _;
    }

    function register(string memory _name, uint256 _age) public {
        require(!accounts[msg.sender].isRegistered, "Already registered");

        accounts[msg.sender] = Account(_name, _age, 0, true);

        emit Registered(msg.sender, _name, _age);
    }

    function deposit() public payable onlyRegistered {
        require(msg.value > 0, "Send some ETH");

        accounts[msg.sender].balance += msg.value;
        totalBankBalance += msg.value;

        emit Deposited(msg.sender, msg.value);
    }

    function withdraw(uint256 _amount) public onlyRegistered {
        require(accounts[msg.sender].balance >= _amount, "Insufficient balance");

        accounts[msg.sender].balance -= _amount;
        totalBankBalance -= _amount;

        (bool success, ) = payable(msg.sender).call{value: _amount}("");
        require(success, "Transfer failed");

        emit Withdrawn(msg.sender, _amount);
    }

    function getMyAccount()
        public
        view
        onlyRegistered
        returns (string memory, uint256, uint256)
    {
        Account memory user = accounts[msg.sender];
        return (user.name, user.age, user.balance);
    }

    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }
}