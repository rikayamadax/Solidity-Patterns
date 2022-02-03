// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "./OwnablePattern.sol";
import "./PullPaymentPattern.sol";
import "./ReentrancyGuardPattern.sol";

/// @title OwnableWithPullPayment
/// @notice Small composition example wiring a few of the patterns together.
contract OwnableWithPullPayment is OwnablePattern, PullPaymentPattern, ReentrancyGuardPattern {
    /// @notice Owner funded pull payment that also uses the guard.
    function ownerFundAndRecord(address to) external payable onlyOwner nonReentrant {
        recordPayment{value: msg.value}(to);
    }
}
