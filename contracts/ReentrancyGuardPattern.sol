// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

/// @title ReentrancyGuardPattern
/// @notice Minimal reentrancy guard used to wrap sensitive functions.
abstract contract ReentrancyGuardPattern {
    uint256 private _status;

    error ReentrancyGuardActive();

    modifier nonReentrant() {
        if (_status == 1) revert ReentrancyGuardActive();
        _status = 1;
        _;
        _status = 0;
    }
}
