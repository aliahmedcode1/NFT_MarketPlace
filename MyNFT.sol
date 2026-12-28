// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC721URIStorage} from "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract AliNFT is ERC721URIStorage, Ownable {
    uint256 private s_tokenCounter;

    constructor() ERC721("Ali NFT", "ANFT") Ownable(msg.sender) {
        s_tokenCounter = 0;
    }

    function mintNft(string memory _tokenUri) public onlyOwner {
        _safeMint(msg.sender, s_tokenCounter);
        _setTokenURI(s_tokenCounter, _tokenUri);
        s_tokenCounter++;
    }

    function getTokenCounter() public view returns (uint256) {
        return s_tokenCounter;
    }
}