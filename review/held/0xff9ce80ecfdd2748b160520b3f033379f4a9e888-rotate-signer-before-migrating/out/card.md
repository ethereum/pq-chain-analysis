[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
New bond locks stop if the signer key's account moves to real code

Contract: LiquidityBondLockerV3 0xff9ce80ecfdd2748b160520b3f033379f4a9e888 · project energi-core
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code)

Why this severity: Nothing breaks unless the signer key's account takes real code; the owner Safe can replace the key first.

What happens: Users lock bond positions through an approval signed by the stored signer key. This contract accepted 10, none in the 1.88 million blocks before the finding's block. If that key's account takes real code, locking stops until the owner Safe sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Replace the signer key with setSigner before moving that key's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code) recovers each lock approval with ECDSA and requires it to match the stored signer.
- setSigner replaces the key; a [Safe that needs 3 owners](https://etherscan.io/address/0x60ce6f9071462af38ad20aa22d9934a528d97ec5) owns this contract.
- [The same code](https://etherscan.io/address/0x314b600280591d72d6070c5a5793b587fd7f5bfc#code) lets a user unlock a position by owning its bond NFT; no signature is checked.
