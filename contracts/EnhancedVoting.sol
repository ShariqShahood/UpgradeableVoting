// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract EnhancedVoting is Initializable, OwnableUpgradeable {

    struct Proposal {
        string name;
        uint256 votes;
    }

    Proposal[] public proposals;
    mapping(address => bool) public hasVoted;

    constructor() {
        _disableInitializers();
    }

    function initialize(address owner_) public initializer {
        __Ownable_init(owner_);
    }

    function addProposal(string memory name) external onlyOwner {
        proposals.push(Proposal(name, 0));
    }

    function vote(uint256 index) external {
        require(!hasVoted[msg.sender], "Already voted");
        require(index < proposals.length, "Invalid index");

        hasVoted[msg.sender] = true;
        proposals[index].votes++;
    }

    function proposalsCount() external view returns (uint256) {
        return proposals.length;
    }

    uint256[50] private __gap; // future upgrade safety
}
