# Bug Report 01 — Reentrancy Vulnerability

## Contract
VulnerableBank.sol

## Severity
Critical

## Vulnerability Type
Reentrancy (SWC-107)

## Description
The withdraw() function sends ETH to the caller before updating the caller's
balance. This allows a malicious contract to re-enter the withdraw() function
repeatedly before the balance is set to zero, draining all funds from the
contract.

## Vulnerable Code

(bool success, ) = msg.sender.call{value: amount}("");
require(success, "Transfer failed");

balances[msg.sender] = 0;  // Too late — attacker already re-entered
}

## Impact
An attacker can drain the entire contract balance. All depositors lose
their funds. In the 2016 DAO hack, this exact vulnerability resulted in
$60 million being stolen.

## Proof of Concept
See ReentrancyAttack.sol and test/ReentrancyAttack.t.sol.
The test proves a bank holding 10 ETH from two victims is fully drained
by an attacker who deposits only 1 ETH.

## Remediation
Apply the Checks-Effects-Interactions pattern — update state BEFORE
making external calls:

function withdraw() public {

uint256 amount = balances[msg.sender];

require(amount > 0, "Nothing to withdraw");

balances[msg.sender] = 0;  // Update state first
(bool success, ) = msg.sender.call{value: amount}("");
require(success, "Transfer failed");


Alternatively use OpenZeppelin's ReentrancyGuard modifier.

## References
- SWC-107: https://swcregistry.io/docs/SWC-107
- The DAO Hack 2016: https://rekt.news/dao-hack


