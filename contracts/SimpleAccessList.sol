// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

/// @title SimpleAccessList
/// @notice Basic allowlist pattern.
contract SimpleAccessList {
    mapping(address => bool) public isAllowed;

    event AccessGranted(address indexed account);
    event AccessRevoked(address indexed account);

    modifier onlyAllowed() {
        require(isAllowed[msg.sender], "not allowed");
        _;
    }

    function grant(address account) external {
        // tiny helper for quick experiments, no ownership baked in
        isAllowed[account] = true;
        emit AccessGranted(account);
    }

    function revoke(address account) external {
        isAllowed[account] = false;
        emit AccessRevoked(account);
    }

    function doSomething() external onlyAllowed {
        // placeholder so there is at least one gated call
    }
}
