// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract VulnerableAccessControl {
    address public owner;
    uint256 public funds;
    bool public paused;

    constructor() {
        owner = msg.sender;
    }

    function deposit() public payable {
        funds += msg.value;
    }

    function withdrawAll() public {
        payable(msg.sender).transfer(address(this).balance);
        funds = 0;
    }

    function pause() public {
        paused = true;
    }

    function unpause() public {
        paused = false;
    }
}
