// SPDX-License-Identifier: GPL-3.0

pragma solidity ^0.8.0;

//Abstract contracts in Solidity are base contracts that cannot be deployed directly because they contain at least one function lacking implementation.
//to create templates for child contracts, enforce function implementation, share common logic, and improve code readability
//Interfaces just build rules - but abstract build rules + logic 

abstract contract Vehicle{
    function start() public virtual returns(string memory);

    function fuelType() public pure returns(string memory){
        return "Fuel or Diesel";
    }
}

contract Car is Vehicle{
    function start() public pure override returns(string memory){
        return "Car Started";
    }
}