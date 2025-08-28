// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Script.sol";

contract TokenSender is Script {
    // Amount to send to each address (0.0004 ETH)
    uint256 constant AMOUNT_PER_ADDRESS = 0.0004 ether;
    
    function run() external {
        // Get the private key from environment variable
        string memory privateKeyStr = vm.envString("PRIVATE_KEY");
        uint256 deployerPrivateKey = vm.parseUint(privateKeyStr);
        address sender = vm.addr(deployerPrivateKey);

        // Calculate total amount needed
      
        
        // Start broadcasting transactions
        vm.startBroadcast(deployerPrivateKey);
        
        // Read addresses from CSV file
        string[] memory addresses = readAddressesFromCSV("addresses.csv");

        uint256 totalAmount = AMOUNT_PER_ADDRESS * addresses.length;
        
        // ✅ CORRECT: Check the sender's balance
        uint256 balance = sender.balance;
        require(balance >= totalAmount, "Insufficient balance");
        
        // Send ETH to each address
        for (uint256 i = 0; i < addresses.length; i++) {
            address recipient = vm.parseAddress(addresses[i]);
            
            // Send ETH
            (bool success, ) = recipient.call{value: AMOUNT_PER_ADDRESS}("");
            require(success, "Transfer failed");
            
            console.log("Sent", AMOUNT_PER_ADDRESS, "ETH to", addresses[i]);
        }
        
        vm.stopBroadcast();
        
        console.log("Token sending completed!");
    }
    
    function readAddressesFromCSV(string memory filename) internal view returns (string[] memory) {
        string memory data = vm.readFile(filename);
        string[] memory lines = vm.split(data, "\n");
        
        // Skip header row and count valid addresses
        uint256 validCount = 0;
        for (uint256 i = 1; i < lines.length; i++) {
            if (bytes(lines[i]).length > 0) {
                validCount++;
            }
        }
        
        // Create array with valid addresses
        string[] memory addresses = new string[](validCount);
        uint256 index = 0;
        for (uint256 i = 1; i < lines.length; i++) {
            if (bytes(lines[i]).length > 0) {
                addresses[index] = lines[i];
                index++;
            }
        }
        
        return addresses;
    }
}
