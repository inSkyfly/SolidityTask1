// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.21;

/**
 *  创建一个名为Voting的合约，包含以下功能：
            一个mapping来存储候选人的得票数
            一个vote函数，允许用户投票给某个候选人
            一个getVotes函数，返回某个候选人的得票数
            一个resetVotes函数，重置所有候选人的得票数
 *  
 * 
 */

contract Voting {
    mapping(address => uint256) public candidateVotes;
    address[] public candidates;
    address public owner;

    //记录是否已经投过票了，防止重复投票
    mapping(address => bool) public hasVoted;

    event Voted(
        address indexed voter,
        address indexed candidate,
        uint256 newVoteCount
    );

    event VotesReset(address indexed resetBy);

    constructor() {
        owner = msg.sender;
    }

    //投票给选举人
    function vote(address candidate) public validAddress(candidate) {
        require(!hasVoted[candidate], "you have alread voted");

        if (candidateVotes[candidate] == 0) {
            candidates.push(candidate);
        }

        candidateVotes[candidate] += 1;
        hasVoted[candidate] = true;

        emit Voted(msg.sender, candidate, candidateVotes[candidate]);
    }

    //获取某个选举人到得票数
    function getVotes(
        address candidate
    ) public view validAddress(candidate) returns (uint256) {
        return candidateVotes[candidate];
    }

    //重置所有候选人的得票数
    function resetVotes() public onlyOwner {
        for (uint256 i = 0; i < candidates.length; i++) {
            address candidate = candidates[i];
            candidateVotes[candidate] = 0;
        }

        emit VotesReset(msg.sender);
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "only owner can call this function");
        _;
    }

    modifier validAddress(address candidate) {
        require(candidate != address(0), "Invalid candidate address");
        _;
    }

    //获取候选人数量
    function getCandidateCount() public view returns(uint256){
        return candidates.length;
    }

    
}
