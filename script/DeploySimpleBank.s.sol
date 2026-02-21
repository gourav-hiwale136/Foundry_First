// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/SimpleBank.sol";

contract DeploySimpleBank is Script {

    function run() external {
        vm.startBroadcast();

        SimpleBank bank = new SimpleBank();

        vm.stopBroadcast();
    }
}