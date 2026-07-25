// SPDX-License-Identifier: MIT

pragma solidity ^0.8;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract ZeppelinToken is ERC20 {
    constructor(uint256 intialCapacity) ERC20("ZappelinToken", "ZT") {}
}
