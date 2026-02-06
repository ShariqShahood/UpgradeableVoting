// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IProxy {
    function upgradeTo(address newImplementation) external;
}

contract UpgradeTimelock {

    address public admin;
    uint256 public delay;

    address public pendingImplementation;
    uint256 public executeAfter;

    mapping(address => bool) public guardians;

    event GuardianAdded(address guardian);
    event UpgradeScheduled(address newImplementation, uint256 executeAfter);
    event UpgradeCancelled();
    event UpgradeExecuted(address newImplementation);

    constructor(uint256 _delay) {
        require(_delay > 0, "Delay must be > 0");
        admin = msg.sender;
        delay = _delay;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    modifier onlyGuardian() {
        require(guardians[msg.sender], "Not guardian");
        _;
    }

    function addGuardian(address g) external onlyAdmin {
        guardians[g] = true;
        emit GuardianAdded(g);
    }

    function scheduleUpgrade(address newImpl) external onlyAdmin {
        require(newImpl != address(0), "Invalid implementation");
        require(pendingImplementation == address(0), "Already scheduled");

        pendingImplementation = newImpl;
        executeAfter = block.timestamp + delay;

        emit UpgradeScheduled(newImpl, executeAfter);
    }

    function cancelUpgrade() external onlyGuardian {
        require(pendingImplementation != address(0), "No upgrade scheduled");

        pendingImplementation = address(0);
        executeAfter = 0;

        emit UpgradeCancelled();
    }

    function executeUpgrade(address proxy) external onlyAdmin {
        require(pendingImplementation != address(0), "No upgrade");
        require(block.timestamp >= executeAfter, "Timelock active");

        IProxy(proxy).upgradeTo(pendingImplementation);

        emit UpgradeExecuted(pendingImplementation);

        pendingImplementation = address(0);
        executeAfter = 0;
    }
}
