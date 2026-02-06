// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VotingProxy {

    bytes32 private constant IMPLEMENTATION_SLOT =
        keccak256("voting.proxy.implementation");

    bytes32 private constant ADMIN_SLOT =
        keccak256("voting.proxy.admin");

    constructor(address impl, address admin_, bytes memory data) {
        _setAdmin(admin_);
        _setImplementation(impl);

        if (data.length > 0) {
            (bool ok, ) = impl.delegatecall(data);
            require(ok, "Init failed");
        }
    }

    modifier onlyAdmin() {
        require(msg.sender == _getAdmin(), "Not admin");
        _;
    }

    function _getAdmin() internal view returns (address a) {
        bytes32 slot = ADMIN_SLOT;
        assembly { a := sload(slot) }
    }

    function _setAdmin(address a) internal {
        bytes32 slot = ADMIN_SLOT;
        assembly { sstore(slot, a) }
    }

    function _getImplementation() internal view returns (address i) {
        bytes32 slot = IMPLEMENTATION_SLOT;
        assembly { i := sload(slot) }
    }

    function _setImplementation(address i) internal {
        bytes32 slot = IMPLEMENTATION_SLOT;
        assembly { sstore(slot, i) }
    }

    function upgradeTo(address newImpl) external onlyAdmin {
        _setImplementation(newImpl);
    }

    fallback() external payable {
        address impl = _getImplementation();
        assembly {
            calldatacopy(0, 0, calldatasize())
            let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
            returndatacopy(0, 0, returndatasize())
            switch result
            case 0 { revert(0, returndatasize()) }
            default { return(0, returndatasize()) }
        }
    }

    receive() external payable {}
}
