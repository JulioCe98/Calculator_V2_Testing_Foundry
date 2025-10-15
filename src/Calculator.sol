// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

contract Calculator {
    int public result;
    address admin;

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not allowed");
        _;
    }

    constructor(address admin_) {
        admin = admin_;
    }

    function add(int a_, int b_) public returns (int result_) {
        result = a_ + b_;
        result_ = result;
    }

    function substract(int a_, int b_) public returns (int result_) {
        result = a_ - b_;
        result_ = result;
    }

    function multiply(int a_, int b_) public returns (int result_) {
        result = a_ * b_;
        result_ = result;
    }

    function divide(int a_, int b_) public onlyAdmin returns (int result_) {
        result = a_ / b_;
        result_ = result;
    }
}
