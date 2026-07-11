// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting{
    address[] public Voters;
    address public owner;
    string[] public conditdates;
    mapping(string candidate => uint256 voteCount) public voteOfCondidats;
    mapping(address => bool) public hasVoted;


    constructor() {
        owner =msg.sender;
    }


    function addCondidate(string memory name) public onlyowner{
        conditdates.push(name);
    }
    

    function vote(string memory candidate) public{
        require(!hasVoted[msg.sender],"condidat arleady voted");
        voteOfCondidats[candidate] = voteOfCondidats[candidate] + 1;
        hasVoted[msg.sender] = true;
    }


    function getVotes(string memory candidate) public view returns (uint256) {
        return voteOfCondidats[candidate];
    }
    modifier onlyowner(){
        require(msg.sender == owner,"sender not the owner");
        _;
    }
}