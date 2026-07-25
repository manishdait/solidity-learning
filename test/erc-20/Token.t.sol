// SPDX-License-Identifier: MIT

pragma solidity ^0.8;

import {Test} from "forge-std/Test.sol";
import {Token} from "../../src/erc-20/Token.sol";

contract TokenTest is Test {
    Token public token;
    address public owner = address(0x1);
    address public user1 = address(0x2);
    address public user2 = address(0x3);

    function setUp() public {
        vm.startPrank(owner);
        token = new Token("Test Token", "TT", 100);
    }

    function test_Deployment() public view {
        assertEq(token.name(), "Test Token");
        assertEq(token.symbol(), "TT");
        assertEq(token.totalSupply(), 100 * 10 ** 18);
        assertEq(token.balanceOf(owner), 100 * 10 ** 18);
    }

    function test_Transfer() public {
        vm.startPrank(owner);
        token.transfer(user1, 10 * 10 ** 18);

        assertEq(token.balanceOf(owner), 90 * 10 ** 18);
        assertEq(token.balanceOf(user1), 10 * 10 ** 18);
    }

    function test_Transfer_InsufficentBalance() public {
        vm.startPrank(user1);
        vm.expectRevert("Not enough balance");

        token.transfer(user2, 10 * 10 ** 18);
    }

    function test_Tranfer_ZeroAddress() public {
        vm.startPrank(address(0x0));
        vm.expectRevert("ERC20: transfer from zero address");
        token.transfer(user1, 10 * 10 ** 18);

        vm.startPrank(owner);
        vm.expectRevert("ERC20: transfer to zero address");
        token.transfer(address(0x0), 10 * 10 ** 18);
    }

    function test_Approve() public {
        vm.startPrank(owner);
        token.approve(user1, 10 * 10 ** 18);

        assertEq(token.balanceOf(owner), 100 * 10 ** 18);
        assertEq(token.balanceOf(user1), 0);

        uint256 allowance = token.allowance(owner, user1);
        assertEq(allowance, 10 * 10 ** 18);
    }

    function test_Approve_ZeroAddress() public {
        vm.startPrank(address(0x0));
        vm.expectRevert("ERC20: approve from zero address");
        token.approve(user1, 10 * 10 ** 18);

        vm.startPrank(owner);
        vm.expectRevert("ERC20: approve to zero address");
        token.approve(address(0x0), 10 * 10 ** 18);
    }

    function test_TransferFrom() public {
        vm.startPrank(owner);
        token.approve(user1, 10 * 10 ** 18);

        assertEq(token.balanceOf(owner), 100 * 10 ** 18);
        assertEq(token.balanceOf(user1), 0);
        assertEq(token.balanceOf(user2), 0);

        uint256 allowance = token.allowance(owner, user1);
        assertEq(allowance, 10 * 10 ** 18);

        vm.stopPrank();
        vm.startPrank(user1);
        token.transferFrom(owner, user2, 5 * 10 ** 18);

        assertEq(token.balanceOf(owner), 95 * 10 ** 18);
        assertEq(token.balanceOf(user1), 0);
        assertEq(token.balanceOf(user2), 5 * 10 ** 18);

        allowance = token.allowance(owner, user1);
        assertEq(allowance, 5 * 10 ** 18);
    }

    function test_TransferFrom_InsufficentBalance() public {
        vm.startPrank(owner);
        token.approve(user1, 200 * 10 ** 18);

        assertEq(token.balanceOf(owner), 100 * 10 ** 18);
        assertEq(token.balanceOf(user1), 0);
        assertEq(token.balanceOf(user2), 0);

        uint256 allowance = token.allowance(owner, user1);
        assertEq(allowance, 200 * 10 ** 18);

        vm.stopPrank();
        vm.startPrank(user1);
        vm.expectRevert("Not enough balance");
        token.transferFrom(owner, user2, 150 * 10 ** 18);
    }

    function test_TransferFrom_InsufficentAllowance() public {
        vm.startPrank(user1);
        vm.expectRevert("Not enough allowance");

        token.transferFrom(owner, user2, 5 * 10 ** 18);
    }
}
