// SPDX-License-Identifier: SEE LICENSE IN LICENSE

pragma solidity ^0.8;

import {ERC721URIStorage, ERC721} from "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract SimpleCollectable is ERC721URIStorage {
    uint256 public tokenCount;

    constructor() ERC721("Dogie", "DOG") {
        tokenCount = 0;
    }

    function createCollectable(string memory tokenURI) public returns (uint256) {
        uint256 newItemId = tokenCount;
        _safeMint(msg.sender, newItemId);
        _setTokenURI(newItemId, tokenURI);
        tokenCount = tokenCount + 1;
        return newItemId;
    }
}
