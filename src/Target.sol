// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract Target {
    uint256 private value;
    
    function getValue() external view returns (uint256) {
            return value;
    }
    
    function setValue(uint256 _value) external {
        value = _value;
    }
    
    function getStoredValue() external view returns (uint256) {
        return value;
    }
}

