[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Hero sellers lose sales if their account takes real code

Contract: VersaillesHeroesCtrl 0x09f637097c211fe86988ce2b35a0dff9ce9847f5
Found by: ecrecover-caller-census · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code)

Why this severity: The buyer sends buyHero, so a seller whose account takes real code cannot vouch; the NFT stays in its wallet.

Not fixed by the amended EIP-8151: no-vouch

What happens: Sellers sign listings that a buyer fills through buyHero. buy recovers the seller with ECDSA, requires the recovered address to equal the seller and differ from the buyer. The buyer sends, so a seller whose account takes real code cannot vouch and the sale fails; the NFT stays in its wallet.

What the team can do: Tell sellers to finish their sales before their account takes real code; the buyer sends buyHero.

Evidence:
- [buyHero](https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code) calls buy, which checks the seller's signature through checkSigner and rejects a seller who is the caller.
- [checkSigner](https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code) recovers the signer with ECDSA and requires it to equal the named seller.
- [buy](https://etherscan.io/address/0x09f637097c211fe86988ce2b35a0dff9ce9847f5#code) transfers the NFT from the seller to the buyer; the contract is not paused at the block.
