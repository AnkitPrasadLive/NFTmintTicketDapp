// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {NFTticketing} from "../src/NFTmint.sol";

contract NFTScript is Script {
    NFTticketing public nft;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        nft = new NFTticketing("My Event", "2025-09-10", 1 ether, 100);

        vm.stopBroadcast();
    }
}
