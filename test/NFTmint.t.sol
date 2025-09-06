// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import {Test, console} from "forge-std/Test.sol";
import "../src/NFTmint.sol";

contract NFTTest is Test {
    NFTticketing nft;
    address user1 = address(0x1);
    address user2 = address(0x2);

    function setUp() public {
        // constructor args: (eventName, eventDate, ticketPrice, maxTickets)
        nft = new NFTticketing("My Event", "2025-09-10", 1 ether, 100);
    }

    function testMintIncreasesBalance() public {
        // fund user1 with ETH
        vm.deal(user1, 1 ether);

        // simulate call from user1 with correct ticket price
        vm.prank(user1);
        nft.mintTicket{value: 1 ether}();

        assertEq(nft.balanceOf(user1), 1);
        assertEq(nft.ownerOf(1), user1); // ticketId starts at 1
    }

    function testRevertIfIncorrectPrice() public {
        vm.deal(user1, 0.5 ether);

        vm.prank(user1);
        vm.expectRevert(bytes("Incorrect ticket price"));
        nft.mintTicket{value: 0.5 ether}();
    }

    function testRevertIfAllTicketsSold() public {
        // deploy with max 1 ticket
        nft = new NFTticketing("Mini Event", "2025-09-10", 1 ether, 1);

        vm.deal(user1, 1 ether);
        vm.prank(user1);
        nft.mintTicket{value: 1 ether}();

        vm.deal(user2, 1 ether);
        vm.prank(user2);
        vm.expectRevert(bytes("All tickets sold"));
        nft.mintTicket{value: 1 ether}();
    }

    // Simple fuzz test
    function testFuzzMint(address buyer) public {
        vm.assume(buyer != address(0)); // skip zero address
        vm.deal(buyer, 1 ether);

        vm.prank(buyer);
        nft.mintTicket{value: 1 ether}();

        assertEq(nft.ownerOf(1), buyer);
    }

    function testFuzzIncorrectPrice(address buyer, uint256 wrongPrice) public {
        vm.assume(buyer != address(0));
        vm.assume(wrongPrice != 1 ether); // anything except correct price

        vm.deal(buyer, wrongPrice);

        vm.prank(buyer);
        vm.expectRevert(bytes("Incorrect ticket price"));
        nft.mintTicket{value: wrongPrice}();
    }
}
