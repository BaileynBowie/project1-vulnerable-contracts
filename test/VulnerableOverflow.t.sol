// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/VulnerableOverflow.sol";

contract OverflowTest is Test {
    VulnerableOverflow public target;
    address attacker = makeAddr("attacker");
    address victim = makeAddr("victim");

    function setUp() public {
        target = new VulnerableOverflow();
        target.mint(victim, 1000);
    }

    function testOverflowWrapsBalance() public {
        uint256 maxUint = type(uint256).max;
        target.mint(attacker, maxUint);
        target.mint(attacker, 1);
        assertEq(target.balances(attacker), 0);
    }
}
