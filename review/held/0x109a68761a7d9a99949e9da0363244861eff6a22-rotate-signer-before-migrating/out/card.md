[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sixth Society NFT sale: replace the operator key before it moves to real code

Contract: SixthSocietyNFTSaleWithSig 0x109a68761a7d9a99949e9da0363244861eff6a22
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x109a68761a7d9a99949e9da0363244861eff6a22#code)

Why this severity: Nothing breaks until the operator account moves to real code, and the admin can grant the role to another key first.

What happens: Buyers pay through buy only with an ECDSA signature from a holder of the operator role; the code never asks a signer with code. If the operator's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale used on record has no NFTs left at its holder.

What the team can do: Grant the operator role to another key with grantRole before the current operator's account moves to real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0x109a68761a7d9a99949e9da0363244861eff6a22#code) recovers the signature with ecrecover and accepts it only from a holder of the operator role.
- A [purchase](https://etherscan.io/tx/0x4f7bd76ed8034309b66ec23fd9b026b613e67f4814a46cd5ac0912faf7a99a9d) carries a signature of 0x39b0…7af2, an account without code that holds the operator role.
- The admin [0x329a…42bf](https://etherscan.io/address/0x329a8a9e8c4d69a288db0f831da9acd9518142bf), an account without code, can grant and revoke the operator role.
