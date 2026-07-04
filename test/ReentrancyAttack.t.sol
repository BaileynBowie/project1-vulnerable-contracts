// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/VulnerableBank.sol";
import "../src/ReentrancyAttack.sol";

contract ReentrancyTest is Test {
    VulnerableBank public bank;
    ReentrancyAttack public attacker;

    address victim1 = makeAddr("victim1");
    address victim2 = makeAddr("victim2");
    address attackerEOA = makeAddr("attacker");

    function setUp() public {
        bank = new VulnerableBank();
        attacker = new ReentrancyAttack(address(bank));

        vm.deal(victim1, 10 ether);
        vm.deal(victim2, 10 ether);
        vm.deal(attackerEOA, 1 ether);

        vm.prank(victim1);
        bank.deposit{value: 5 ether}();

        vm.prank(victim2);
        bank.deposit{value: 5 ether}();
    }

    function testReentrancyDrainsBank() public {
        uint256 bankBalanceBefore = bank.getBalance();
        assertEq(bankBalanceBefore, 10 ether);

        vm.prank(attackerEOA);
        attacker.attack{value: 1 ether}();

        uint256 bankBalanceAfter = bank.getBalance();
        assertEq(bankBalanceAfter, 0);
    }
}
