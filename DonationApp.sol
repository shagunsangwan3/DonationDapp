// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DonationApp {

    // Event to log Donation
    event Donate(address indexed donor, uint256 amount);

    // Event to Log Withdrawals by the owners 
    event Withdrawn(uint256 amount);

    // The owner of the contract (typically the one who deploys it)
    address public owner;

    // Total Donation received 
    uint256 public totalDonations;

    // Mapping to keep track of individual donations 
    mapping(address => uint256) public donations;

    // Modifier to restrict functions to the owner 
    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can call this function");
        _;
    }

    // Constructor to set the owner of the Contract 
    constructor() {
        owner = msg.sender; // Fixed assignment
    }

    // Function to donate Ether
    function donate() external payable {
        require(msg.value > 0, "Donation amount should be greater than 0");

        // Increase the total donations and individual donation amounts 
        totalDonations += msg.value;
        donations[msg.sender] += msg.value;
        emit Donate(msg.sender, msg.value); // Fixed event name
    }

    // Function to allow the owner to withdraw donations
    function withdraw() external onlyOwner { // Renamed function from `withdrawn` to `withdraw`
        uint256 amount = address(this).balance;
        payable(owner).transfer(amount);
        emit Withdrawn(amount);
    }

    // Function to check the contract balance 
    function checkBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
