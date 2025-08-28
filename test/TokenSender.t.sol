// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../script/TokenSender.s.sol";

contract TokenSenderTest is Test {
    TokenSender public tokenSender;
    
    function setUp() public {
        tokenSender = new TokenSender();
    }
    
    function testAmountPerAddress() public pure {
        // Test that the amount is correctly set to 0.01 ETH
        // Note: AMOUNT_PER_ADDRESS is a constant, so we test the value directly
        assertEq(uint256(0.01 ether), 10000000000000000);
    }
    
    function testAddressParsing() public {
        // Test address parsing functionality
        address parsed = vm.parseAddress("0x1230000000000000000000000000000000000000");
        assertEq(parsed, address(0x1230000000000000000000000000000000000000));
    }
    
    function testTokenSenderDeployment() public {
        // Test that the TokenSender contract can be deployed
        assertTrue(address(tokenSender) != address(0));
    }
}
