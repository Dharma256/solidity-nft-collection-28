// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Solidity_Nft_Collection_28
/// @notice A (2, 3) Burn smart contract for solidity-nft-collection-28
/// @author Generated for Dharma256
contract Solidity_Nft_Collection_28 {
    string public constant NAME = "Solidity_Nft_Collection_28";
    string public constant VERSION = "1.0.0";
    address public owner;

    event Initialized(address indexed owner);
    event BurnOccurred(address indexed user, uint256 value);

    constructor() {
        owner = msg.sender;
        emit Initialized(owner);
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    function Burn(uint256 value) external {
        emit BurnOccurred(msg.sender, value);
    }

    function withdraw() external onlyOwner {
        payable(owner).transfer(address(this).balance);
    }

    receive() external payable {}
}
