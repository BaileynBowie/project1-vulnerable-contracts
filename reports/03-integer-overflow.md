# Bug Report 03 — Integer Overflow

## Contract
VulnerableOverflow.sol

## Severity
High

## Vulnerability Type
Integer Overflow (SWC-101)

## Description
The mint() and transfer() functions use unchecked arithmetic blocks which
disable Solidity 0.8.0's built-in overflow protection. This allows integer
values to wrap around silently. An attacker can mint uint256 max value and
add 1 more to wrap their balance back to 0, or manipulate balances in
unexpected ways.

## Vulnerable Code
unchecked {
    balances[to] += amount;
    totalSupply += amount;
}

## Impact
Balances can wrap around to unexpected values. An attacker could manipulate
their token balance to appear to have more or fewer tokens than they actually
own. This was a critical vulnerability in contracts before Solidity 0.8.0
which had no automatic overflow protection.

## Proof of Concept
See test/VulnerableOverflow.t.sol
testOverflowWrapsBalance proves that minting uint256 max then adding 1
wraps the balance back to 0.

## Remediation
Remove unchecked blocks unless absolutely necessary for gas optimization.
Solidity 0.8.0+ protects against overflow by default. If unchecked is
needed, manually validate inputs before arithmetic operations.

## References
- SWC-101: https://swcregistry.io/docs/SWC-101
