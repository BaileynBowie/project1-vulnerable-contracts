// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract VulnerableOverflow {
    mapping(address => uint256) public balances;
    uint256 public totalSupply;
    uint256 public constant MAX_BALANCE = type(uint256).max;

    function mint(address to, uint256 amount) public {
        unchecked {
            balances[to] += amount;
            totalSupply += amount;
        }
    }

    function transfer(address to, uint256 amount) public {
        unchecked {
            require(balances[msg.sender] >= amount, "Insufficient");
            balances[msg.sender] -= amount;
            balances[to] += amount;
        }
    }
}
