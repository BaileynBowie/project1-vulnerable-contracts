# Bug Report 02 — Missing Access Control

## Contract
VulnerableAccessControl.sol

## Severity
Critical

## Vulnerability Type
Missing Access Control (SWC-105)

## Description
The withdrawAll(), pause(), and unpause() functions have no access control.
Any wallet address can call them freely, not just the contract owner.
This is equivalent to a broken authorization vulnerability in traditional
web applications.

## Vulnerable Code
function withdrawAll() public {
    payable(msg.sender).transfer(address(this).balance);
    funds = 0;
}

function pause() public {
    paused = true;
}

## Impact
- Any attacker can drain all funds from the contract
- Any attacker can pause the contract causing denial of service
- Any attacker can unpause the contract overriding the owner's decision

## Proof of Concept
See test/VulnerableAccessControl.t.sol
testAnyoneCanWithdraw proves an attacker drains 10 ETH they did not deposit.
testAnyoneCanPause proves an attacker can freeze the contract.

## Remediation
Add owner checks to all privileged functions:

function withdrawAll() public {
    require(msg.sender == owner, "Not authorized");
    payable(msg.sender).transfer(address(this).balance);
    funds = 0;
}

Or use OpenZeppelin's Ownable contract which handles this pattern securely.

## References
- SWC-105: https://swcregistry.io/docs/SWC-105
- OWASP A01 Broken Access Control: https://owasp.org/Top10/A01_2021
