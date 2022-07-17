// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

/// @title TimeLockPattern
/// @notice Very small timelock used for experimenting with delayed actions.
contract TimeLockPattern {
    struct PendingCall {
        address target;
        bytes data;
        uint256 executeAfter;
    }

    PendingCall public pending;

    event Scheduled(address indexed target, uint256 executeAfter);
    event Executed(address indexed target, bytes data);

    function schedule(address target, bytes calldata data, uint256 delaySeconds) external {
        require(target != address(0), "zero target");
        pending = PendingCall({
            target: target,
            data: data,
            executeAfter: block.timestamp + delaySeconds
        });
        emit Scheduled(target, pending.executeAfter);
    }

    function execute() external {
        require(pending.target != address(0), "nothing scheduled");
        require(block.timestamp >= pending.executeAfter, "too early");

        PendingCall memory callData = pending;
        delete pending;

        (bool ok, ) = callData.target.call(callData.data);
        require(ok, "call failed");

        emit Executed(callData.target, callData.data);
    }
}
