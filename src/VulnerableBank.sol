// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract VulnerableBank {
	mapping(address => uint256) public balances;

	function deposit() public payable {
		balances[msg.sender] += msg.value;
	}

	function withdraw() public {
		uint256 amount =  balances[msg.sender];
		require(amount > 0, "Nothing to withdrwa"); 

		(bool success, ) = msg.sender.call{value: amount}("");
		require(success, "Transfer failed");

		balances[msg.sender] = 0;

	}

	function getBalance() public view returns (uint256) {
		return address(this).balance;
	}
}
