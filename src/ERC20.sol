// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title USDF Coin (USDFC) - Devnet Test Token
 * @dev ERC20 token with 18 decimals, mintable by the owner (deployer) for testing.
 */
contract USDFC is ERC20, Ownable {
    constructor() ERC20("USDF Coin", "USDFC") Ownable(msg.sender) {
        // Owner is set to deployer (msg.sender), no initial supply minted.
    }

    /**
     * @notice Mint new tokens to an address (owner only).
     * @param to The address receiving the minted tokens.
     * @param amount The number of tokens to mint (18 decimals).
     */
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }
}
