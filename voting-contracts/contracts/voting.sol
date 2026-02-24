// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {

    string[] public candidates;

    mapping(address => bool) public hasVoted;
    mapping(uint => uint) public votes;

    constructor(string[] memory _candidates) {
        candidates = _candidates;
    }

    function vote(uint candidateIndex) public {
        require(!hasVoted[msg.sender], "Already voted");
        require(candidateIndex < candidates.length, "Invalid candidate");

        hasVoted[msg.sender] = true;
        votes[candidateIndex]++;
    }

    function getVotes(uint index) public view returns (uint) {
        return votes[index];
    }

    function getCandidates() public view returns (string[] memory) {
        return candidates;
    }
}