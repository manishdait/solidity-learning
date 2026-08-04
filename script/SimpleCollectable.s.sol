// SPDX-License-Identifier: SEE LICENSE IN LICENSE

pragma solidity ^0.8;

import {Script, console} from "forge-std/Script.sol";
import {SimpleCollectable} from "../src/nfts/SimpleCollectable.sol";

contract SimpleCollectableScript is Script {
    function setUp() public {}

    function run() public returns (address) {
        uint256 deployerPrivateKey = vm.envUint("HEDERA_PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);
        SimpleCollectable collectable = new SimpleCollectable();
        vm.stopBroadcast();

        console.log("Collectable Contract deployed to:", address(collectable));
        return address(collectable);
    }
}
