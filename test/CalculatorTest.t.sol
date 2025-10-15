// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import "forge-std/Test.sol";
import "../src/Calculator.sol";

contract CalculatorTest is Test {
    Calculator calculator;
    address admin = vm.addr(1);
    address randomUser = vm.addr(2);

    function setUp() public {
        calculator = new Calculator(admin);
    }

    //Unit Testing

    function testAdd() public {
        int a = 3;
        int b = 2;
        int expectedResult = a + b;
        int result = calculator.add(a, b);
        assert(result == expectedResult);
        assert(calculator.result() == expectedResult);
    }

    function testSubstract() public {
        int a = 3;
        int b = 2;
        int expectedResult = a - b;
        int result = calculator.substract(a, b);
        assert(result == expectedResult);
        assert(calculator.result() == expectedResult);
    }

    function testMultiply() public {
        int a = 3;
        int b = 2;
        int expectedResult = a * b;
        int result = calculator.multiply(a, b);
        assert(result == expectedResult);
        assert(calculator.result() == expectedResult);
    }

    function testCantMultiply() public {
        int a = 2;
        int b = 57896044618658097711785492504343953926634992332820282019728792003956564819967;
        vm.expectRevert();
        calculator.multiply(a, b);
    }

    function testAdminCanCallDivision() public {
        vm.startPrank(admin);
        int a = 10;
        int b = 5;
        calculator.divide(a, b);
        vm.stopPrank();
    }

    function testNotAdminDivision() public {
        vm.startPrank(randomUser);
        int a = 10;
        int b = 5;
        vm.expectRevert();
        calculator.divide(a, b);
        vm.stopPrank();
    }

    function testDivision() public {
        vm.startPrank(admin);
        int a = 10;
        int b = 5;
        int expectedResult = a / b;
        int result = calculator.divide(a, b);
        assert(expectedResult == result);
        vm.stopPrank();
    }

    function testWrongDivision() public {
        vm.startPrank(admin);
        int a = 10;
        int b = 0;
        vm.expectRevert();
        calculator.divide(a, b);
        vm.stopPrank();
    }

    //Fuzzing testing

    function testFuzzingAdd(int a_, int b_) public {
        bool couldRevert;
        if (b_ >= 0) {
            // posible overflow + : a_ + b_ > max
            couldRevert = (a_ > (type(int).max - b_));
        } else {
            // b_ < 0 => posible underflow: a_ + b_ < min
            couldRevert = (a_ < (type(int).min - b_));
        }

        if (couldRevert) {
            vm.expectRevert();
            calculator.add(a_, b_);
        } else {
            int result = calculator.add(a_, b_);
            assert(result == a_ + b_);
            assert(calculator.result() == a_ + b_);
        }
    }

    function testFuzzingSubstract(int a_, int b_) public {
        bool couldRevert;

        if (b_ >= 0) {
            // posible underflow: a_ - b_ < min
            couldRevert = (a_ < type(int).min + b_);
        } else {
            // posible overflow: a_ - b_ > max
            couldRevert = (a_ > type(int).max + b_);
        }

        if (couldRevert) {
            vm.expectRevert();
            calculator.substract(a_, b_);
        } else {
            int result = calculator.substract(a_, b_);
            assert(result == a_ - b_);
            assert(calculator.result() == a_ - b_);
        }
    }

    function testFuzzingMultiply(int a_, int b_) public {
        //Avoid typical cases: (-1) * type(int256).min
        vm.assume(!(a_ == -1 && b_ == type(int).min));
        vm.assume(!(b_ == -1 && a_ == type(int).min));

        //Restrict the range
        vm.assume(a_ < 1e18 && a_ > -1e18);
        vm.assume(b_ < 1e18 && b_ > -1e18);

        int result = calculator.multiply(a_, b_);
        assert(result == a_ * b_);
        assert(calculator.result() == a_ * b_);
    }

    function testFuzzingDivideWithAdmin(int a_, int b_) public {
        vm.assume(!(a_ == type(int256).min && b_ == -1));

        //Restrict the range
        vm.assume(a_ > -1e30 && a_ < 1e30);
        vm.assume(b_ > -1e30 && b_ < 1e30);

        vm.startPrank(admin);

        if (b_ == 0) {
            vm.expectRevert();
            calculator.divide(a_, b_);
        } else {
            int result = calculator.divide(a_, b_);
            assert(result == a_ / b_);
            assert(calculator.result() == a_ / b_);
        }

        vm.stopPrank();
    }

    function testFuzzingDivideWithoutAdmin(int a_, int b_) public {
        vm.assume(!(a_ == type(int256).min && b_ == -1));

        //Restrict the range
        vm.assume(a_ > -1e30 && a_ < 1e30);
        vm.assume(b_ > -1e30 && b_ < 1e30);

        vm.expectRevert();
        calculator.divide(a_, b_);
    }
}
