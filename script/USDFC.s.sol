// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {USDFC} from "../src/ERC20.sol";

contract USDFCScript is Script {
    USDFC public usdfc;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        usdfc = new USDFC();
        console.log("USDFC deployed at:", address(usdfc));

        vm.stopBroadcast();
    }
}
