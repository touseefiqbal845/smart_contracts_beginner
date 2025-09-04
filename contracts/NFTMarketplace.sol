// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract NFTMarketplace {
    struct Listing {
        address seller;
        uint price;
        uint royalty; // in percentage, e.g., 5 = 5%
        address creator; // original creator for royalty
    }

    // NFT contract address => tokenId => Listing
    mapping(address => mapping(uint => Listing)) public listings;

    // List NFT for sale
    function listNFT(address nftContract, uint tokenId, uint price, uint royalty) external {
        IERC721 nft = IERC721(nftContract);
        require(nft.ownerOf(tokenId) == msg.sender, "Not owner");
        require(nft.getApproved(tokenId) == address(this), "Marketplace not approved");

        listings[nftContract][tokenId] = Listing({
            seller: msg.sender,
            price: price,
            royalty: royalty,
            creator: msg.sender
        });
    }

    // Buy NFT
    function buyNFT(address nftContract, uint tokenId, IERC20 paymentToken) external {
        Listing memory item = listings[nftContract][tokenId];
        require(item.price > 0, "Not for sale");

        uint royaltyAmount = (item.price * item.royalty) / 100;
        uint sellerAmount = item.price - royaltyAmount;

        // Transfer payment
        paymentToken.transferFrom(msg.sender, item.creator, royaltyAmount);
        paymentToken.transferFrom(msg.sender, item.seller, sellerAmount);

        // Transfer NFT
        IERC721(nftContract).transferFrom(item.seller, msg.sender, tokenId);

        // Remove listing
        delete listings[nftContract][tokenId];
    }
}
