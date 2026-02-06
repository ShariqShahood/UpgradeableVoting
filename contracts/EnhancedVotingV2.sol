// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./EnhancedVoting.sol";

contract EnhancedVotingV2 is EnhancedVoting {

    function version() external pure returns (string memory) {
        return "V2";
    }

    function resetVotes(uint256 index) external onlyOwner {
        proposals[index].votes = 0;
    }
}
