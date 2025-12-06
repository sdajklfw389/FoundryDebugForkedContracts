// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

interface ITarget {
    function getValue() external view returns (uint256);
    function setValue(uint256 _value) external;
}

contract SimpleAbiExample {
    ITarget target;
    
    constructor(address _target) public {
        target = ITarget(_target);
    }
    
    // This function will show ABI encoding in bytecode
    function callGetValue() public view returns (uint256) {
        return target.getValue();
    }
    
    // This function will show ABI encoding for state-changing calls
    function callSetValue(uint256 _value) public {
        target.setValue(_value);
    }
}

