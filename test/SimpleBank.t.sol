// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/SimpleBank.sol";

contract SimpleBankTest is Test {

    SimpleBank bank;

    address user = address(1);

    function setUp() public {
        bank = new SimpleBank();
        vm.deal(user, 10 ether);
    }

    function testRegister() public {
        vm.prank(user);
        bank.register("Gaurav", 25);

        (string memory name, uint age, uint balance) = bank.getMyAccount();

        assertEq(name, "Gaurav");
        assertEq(age, 25);
        assertEq(balance, 0);
    }

    function testDeposit() public {
        vm.startPrank(user);
        bank.register("Gaurav", 25);

        bank.deposit{value: 1 ether}();

        (, , uint balance) = bank.getMyAccount();

        assertEq(balance, 1 ether);
        vm.stopPrank();
    }

    function testWithdraw() public {
        vm.startPrank(user);
        bank.register("Gaurav", 25);

        bank.deposit{value: 2 ether}();
        bank.withdraw(1 ether);

        (, , uint balance) = bank.getMyAccount();

        assertEq(balance, 1 ether);
        vm.stopPrank();
    }
}