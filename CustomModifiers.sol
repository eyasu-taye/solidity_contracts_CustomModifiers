//Custom Modifiers

//Modifier with parameters and using post-check:

pragma solidity ^0.8.19;
contract CustomMod {
    uint public cap = 100;
    modifier belowCap(uint amount) {
        require(amount <= cap, "exceeds cap");
        _;
    }
    function deposit(uint amount) public belowCap(amount) {
        // deposit logic...
    }
}