# Project 1 — Vulnerable Smart Contracts

Smart contract security research project demonstrating three critical
vulnerability classes found in real-world DeFi protocols.

Built with Solidity and Foundry as part of a blockchain security portfolio.

## Vulnerabilities Demonstrated

| # | Vulnerability | Severity | Contract |
|---|---|---|---|
| 01 | Reentrancy | Critical | VulnerableBank.sol |
| 02 | Missing Access Control | Critical | VulnerableAccessControl.sol |
| 03 | Integer Overflow | High | VulnerableOverflow.sol |

## Structure

- src/ — Vulnerable contracts
- test/ — Exploit tests that prove each vulnerability
- reports/ — Professional bug reports for each finding

## How to Run

Install Foundry: https://book.getfoundry.sh/


All tests pass — each test proves a real exploit works against
the vulnerable contract.

## Background

Built by a cybersecurity professional (CySA+, Security+, ISC2 CC)
expanding into blockchain and smart contract security.
