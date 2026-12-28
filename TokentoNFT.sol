// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./MyToken.sol";
import "./MyNFT.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract AliTokenShop is ReentrancyGuard {
    MyToken public paymentToken;
    MyNFT public nftContract;

    uint256 public nftPrice = 4 * 10 ** 18;
    uint256 public totalSold;

    constructor(address tokenAddress, address nftAddress) {
        paymentToken = MyToken(tokenAddress);
        nftContract = MyNFT(nftAddress);
    }

    function buyNftWithTokens() external nonReentrant {
        require(
            paymentToken.transferFrom(msg.sender, address(this), nftPrice),
            "Payment is failed"
        );

        nftContract.mintNFT(msg.sender);
        totalSold++;
    }
}