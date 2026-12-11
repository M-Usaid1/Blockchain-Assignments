
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract UsaidNFT is ERC721URIStorage, Ownable {

    uint256 private nextTokenId;

    constructor()
        ERC721("Usaid Collection", "USAINFT")
        Ownable(msg.sender)
    {}

    // Only owner can mint NFTs with metadata
    function mint(
        address to,
        string memory metadataURI
    ) external onlyOwner returns (uint256) {

        uint256 tokenId = nextTokenId;
        nextTokenId++;

        _safeMint(to, tokenId);

        _setTokenURI(tokenId, metadataURI);

        return tokenId;
    }
}

