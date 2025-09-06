// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract NFTticketing is ERC721URIStorage, Ownable {
    uint256 public ticketPrice;
    uint256 public maxTicket;
    uint256 public ticketSold;
    string public eventName;
    string public eventDate;

    mapping(uint256 => string) public ticketMetadata; // ticket ID -> metadata (JSON)
    mapping(uint256 => bool) public usedTickets;
    event TicketMinted(
        address indexed buyer,
        uint256 ticketId,
        string metadata
    );
    event EventDetailsUpdated(string name, string date);

    constructor(
        string memory _eventName,
        string memory _eventDate,
        uint256 _ticketPrice,
        uint256 _maxTickets
    ) ERC721("NFT Ticket", "NFTT") Ownable(msg.sender) {
        eventName = _eventName;
        eventDate = _eventDate;
        ticketPrice = _ticketPrice;
        maxTicket = _maxTickets;
        ticketSold = 0;
    }

    function mintTicket() external payable {
        require(msg.value == ticketPrice, "Incorrect ticket price");
        require(ticketSold < maxTicket, "All tickets sold");

        uint256 ticketId = ticketSold + 1;
        _safeMint(msg.sender, ticketId); // Mint the NFT to the user

        // Set the metadata URI (this could point to IPFS or a centralized service)
        string memory metadata = string(
            abi.encodePacked("ipfs://your_metadata_uri/", ticketId)
        );
        _setTokenURI(ticketId, metadata);

        ticketSold++;

        emit TicketMinted(msg.sender, ticketId, metadata);
    }

    function updateEventDetails(
        string memory _name,
        string memory _date
    ) external onlyOwner {
        eventName = _name;
        eventDate = _date;

        emit EventDetailsUpdated(_name, _date);
    }

    function withdraw() external onlyOwner {
        payable(owner()).transfer(address(this).balance);
    }

    function ticketsLeft() external view returns (uint256) {
        return maxTicket - ticketSold;
    }
}
