// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract MiniDAO {
    struct Proposal {
        string description;
        uint yesVotes;
        uint noVotes;
        bool executed;
        mapping(address => bool) voters;
    }

    IERC20 public governanceToken; // ERC20 used for voting power
    Proposal[] public proposals;

    constructor(address _token) {
        governanceToken = IERC20(_token);
    }

    // Create a new proposal
    function createProposal(string memory description) external {
        proposals.push();
        Proposal storage p = proposals[proposals.length - 1];
        p.description = description;
    }

    // Vote on a proposal
    function vote(uint proposalId, bool support) external {
        Proposal storage p = proposals[proposalId];
        require(!p.voters[msg.sender], "Already voted");
        uint voterPower = governanceToken.balanceOf(msg.sender);
        require(voterPower > 0, "No voting power");

        if (support) {
            p.yesVotes += voterPower;
        } else {
            p.noVotes += voterPower;
        }

        p.voters[msg.sender] = true;
    }

    // Execute proposal (simple example: just mark as executed)
    function executeProposal(uint proposalId) external {
        Proposal storage p = proposals[proposalId];
        require(!p.executed, "Already executed");
        require(p.yesVotes > p.noVotes, "Proposal not passed");

        p.executed = true;
    }

    // Get proposal info
    function getProposal(uint proposalId) external view returns (string memory, uint, uint, bool) {
        Proposal storage p = proposals[proposalId];
        return (p.description, p.yesVotes, p.noVotes, p.executed);
    }

    function totalProposals() external view returns (uint) {
        return proposals.length;
    }
}
