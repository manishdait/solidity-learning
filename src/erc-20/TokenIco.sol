// SPDX-License-Identifier: MIT

pragma solidity ^0.8;

import {IERC20} from "./Token.sol";

event Sell(address indexed _buyer, uint256 _amount);

contract TokenSale {
    IERC20 token;

    address public owner;
    uint256 public tokenPrice;
    uint256 public tokenSold;
    bool public paused;

    constructor(IERC20 _token, uint256 _tokenPrice) {
        owner = msg.sender;
        token = _token;
        tokenPrice = _tokenPrice;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "not owner");
        _;
    }

    modifier requiredNotPaused() {
        require(!paused, "sale is ended");
        _;
    }

    function multiply(uint256 a, uint256 b) internal pure returns (uint256 c) {
        return a * b;
    }

    function buy(uint256 _numberOfTokens) external payable {
        require(_numberOfTokens > 0, "invalid token number");
        require(token.balanceOf(address(this)) >= _numberOfTokens, "insufficent tokens");
        require(msg.value == multiply(tokenPrice, _numberOfTokens), "invalid eth amount");

        require(token.transfer(msg.sender, _numberOfTokens));

        tokenSold += _numberOfTokens;
        emit Sell(msg.sender, _numberOfTokens);
    }

    function endSale() public onlyOwner requiredNotPaused returns (bool _success) {
        if (token.balanceOf(address(this)) > 0) {
            token.transfer(owner, token.balanceOf(address(this)));
        }

        uint256 balance = address(this).balance;
        (bool success,) = payable(owner).call{value: balance}("");

        paused = true;

        return success;
    }
}
