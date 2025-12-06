// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/Target.sol";
import "../src/SimpleAbiExample.sol";

contract SimpleAbiExampleTest is Test {
    // Deployed contract addresses on local Anvil chain
    address constant TARGET_ADDRESS = 0x5FbDB2315678afecb367f032d93F642f64180aa3;
    address constant SIMPLE_ABI_EXAMPLE_ADDRESS = 0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512;
    
    Target public target;
    SimpleAbiExample public simpleAbiExample;
    
    function setUp() public {
        // Fork the local Anvil chain
        vm.createSelectFork("http://127.0.0.1:8545");
        
        // Connect to the deployed contracts
        target = Target(TARGET_ADDRESS);
        simpleAbiExample = SimpleAbiExample(SIMPLE_ABI_EXAMPLE_ADDRESS);
    }
    
    function test_SetAndGetValue() public {
        uint256 testValue = 42;
        
        // Set value through SimpleAbiExample
        simpleAbiExample.callSetValue(testValue);
        
        // Verify value was set correctly
        uint256 retrievedValue = simpleAbiExample.callGetValue();
        assertEq(retrievedValue, testValue, "Value should be set to 42");
        
        // Also verify directly on Target contract
        uint256 directValue = target.getStoredValue();
        assertEq(directValue, testValue, "Direct call to Target should return 42");
    }
    
    function test_SetMultipleValues() public {
        // Set first value
        simpleAbiExample.callSetValue(100);
        assertEq(simpleAbiExample.callGetValue(), 100, "First value should be 100");
        
        // Set second value
        simpleAbiExample.callSetValue(200);
        assertEq(simpleAbiExample.callGetValue(), 200, "Second value should be 200");
        
        // Set third value
        simpleAbiExample.callSetValue(999);
        assertEq(simpleAbiExample.callGetValue(), 999, "Third value should be 999");
    }
    
    function test_SetZeroValue() public {
        // Set value to 0
        simpleAbiExample.callSetValue(0);
        assertEq(simpleAbiExample.callGetValue(), 0, "Value should be 0");
    }
    
    function test_SetLargeValue() public {
        uint256 largeValue = type(uint256).max;
        simpleAbiExample.callSetValue(largeValue);
        assertEq(simpleAbiExample.callGetValue(), largeValue, "Large value should be set correctly");
    }
}

