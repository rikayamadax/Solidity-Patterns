// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

/// @title PullPaymentPattern
/// @notice Simple pull payment escrow where payees withdraw later.
contract PullPaymentPattern {
    mapping(address => uint256) public balances;

    event PaymentRecorded(address indexed from, address indexed to, uint256 amount);
    event PaymentWithdrawn(address indexed to, uint256 amount);

    function recordPayment(address to) external payable {
        require(msg.value > 0, "no value");
        balances[to] += msg.value;
        emit PaymentRecorded(msg.sender, to, msg.value);
    }

    function withdraw() external {
        uint256 amount = balances[msg.sender];
        require(amount != 0, "nothing to withdraw");

        // effects
        balances[msg.sender] = 0;

        // interaction
        (bool ok, ) = msg.sender.call{value: amount}("");
        require(ok, "withdraw failed");

        emit PaymentWithdrawn(msg.sender, amount);
    }
}
