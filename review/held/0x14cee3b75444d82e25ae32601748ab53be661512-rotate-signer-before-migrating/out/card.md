[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Aspecta achievement NFT stops minting if its owner moves to real code

Contract: AspectaBuildersAchievement 0x14cee3b75444d82e25ae32601748ab53be661512 · project aspecta
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x14cee3b75444d82e25ae32601748ab53be661512#code)

Why this severity: Nothing breaks unless the owner's account takes real code, and the owner can hand ownership to a new key.

What happens: This NFT contract mints an achievement to anyone who presents a claim signed with ECDSA by the contract's owner. If the owner's account takes real code, new claims are refused until ownership moves to another key; an EIP-7702 delegation keeps working.

What the team can do: Transfer ownership to a new signing key with transferOwnership before moving the owner's account to real code.

Evidence:
- [_verifyClaiming](https://etherscan.io/address/0x14cee3b75444d82e25ae32601748ab53be661512#code) recovers the claim's signer with ECDSA and refuses any claim not signed by owner().
- [transferOwnership](https://etherscan.io/address/0x14cee3b75444d82e25ae32601748ab53be661512#code) lets the owner name a new owner, whose key then signs claims.
