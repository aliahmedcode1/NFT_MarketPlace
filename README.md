# NFT Marketplace

Ye mera NFT Marketplace contract hai jo maine Solidity me banaya hai.
Is me seller apna NFT list karta hai, buyer ETH de kar kharidta hai,
aur seller baad me apna paisa nikalta hai.

## Kaise kaam karta hai

1. **Approve** - Seller pehle marketplace ko ijazat deta hai ke wo us ka NFT le sakay.
2. **listItem** - Seller qeemat batata hai, marketplace register me likh leta hai. NFT seller ke wallet me hi rehta hai.
3. **buyItem** - Buyer ETH bhejta hai, NFT buyer ko mil jata hai, paisa register me seller ke naam likh jata hai.
4. **withdrawProceeds** - Seller apna paisa khud nikalta hai. Pehle register zero hota hai, phir paisa milta hai.
5. **cancelListing** - Seller listing khatam kar sakta hai, NFT us ke wallet me hi rehta hai.
6. **updateListing** - Seller qeemat badal sakta hai.

## Ahem baatein

- List karne par NFT marketplace ke paas nahi jata, seller ke wallet me rehta hai.
- Paisa seller ko foran nahi milta, register me rehta hai. Seller khud nikalta hai. Isay pull payment kehte hain.
- Register pehle zero karte hain, phir paisa bhejte hain, taake paisa do dafa na nikal sakay.
- Modifier pehredaar ka kaam karta hai, jaise sirf seller hi apni listing cancel kar sakta hai.

## Tools

- Solidity
- Foundry
- OpenZeppelin (IERC721, ReentrancyGuard)
