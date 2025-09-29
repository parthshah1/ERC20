// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {USDFC} from "../src/ERC20.sol";

contract USDFCTest is Test {
    USDFC public usdfc;
    address public owner;
    address public user;

    function setUp() public {
        owner = address(this);
        user = address(0x1);
        usdfc = new USDFC();
    }

    function test_InitialState() public view {
        assertEq(usdfc.name(), "USDF Coin");
        assertEq(usdfc.symbol(), "USDFC");
        assertEq(usdfc.decimals(), 18);
        assertEq(usdfc.totalSupply(), 0);
        assertEq(usdfc.owner(), owner);
    }

    function test_Mint() public {
        uint256 amount = 1000 * 10**18; // 1000 tokens
        
        usdfc.mint(user, amount);
        
        assertEq(usdfc.balanceOf(user), amount);
        assertEq(usdfc.totalSupply(), amount);
    }

    function test_MintOnlyOwner() public {
        uint256 amount = 1000 * 10**18;
        
        // Try to mint as non-owner (should fail)
        vm.prank(user);
        vm.expectRevert();
        usdfc.mint(user, amount);
    }

    function testFuzz_Mint(uint256 amount) public {
        // Avoid overflow issues
        vm.assume(amount <= type(uint256).max / 2);
        
        usdfc.mint(user, amount);
        assertEq(usdfc.balanceOf(user), amount);
        assertEq(usdfc.totalSupply(), amount);
    }
}
