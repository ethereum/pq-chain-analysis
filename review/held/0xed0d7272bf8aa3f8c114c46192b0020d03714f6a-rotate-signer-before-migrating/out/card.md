[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SandStorm minting stops if its owner's account takes real code

Contract: SandStorm 0xed0d7272bf8aa3f8c114c46192b0020d03714f6a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xed0d7272bf8aa3f8c114c46192b0020d03714f6a#code)

Why this severity: Minting works until the owner's account takes real code; the owner can hand ownership to another key first.

What happens: SandStorm is an ERC-1155 collection where anyone mints a new token with a signature from the contract's owner, checked with ECDSA. If the owner's account takes real code, every mint fails; an EIP-7702 delegation keeps working. 66 tokens have been minted.

What the team can do: Transfer ownership with transferOwnership to a key that keeps signing before moving the owner's account to real code.

Evidence:
- [verifySign](https://etherscan.io/address/0xed0d7272bf8aa3f8c114c46192b0020d03714f6a#code) requires the ECDSA-recovered address to equal the stored owner; mint calls it with no other path.
- The [owner](https://etherscan.io/address/0x25a40857ceddf982d419a3b15615206d8ebb3bbc) is an account without code and can pass ownership to another address with transferOwnership.
