[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Presale stops accepting signatures if its signer moves to real code

Contract: HyperMintERC721 0x28b19a2885b68613d89c4e38eaf5cf3849978d70
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x28b19a2885b68613d89c4e38eaf5cf3849978d70#code)

Why this severity: Nothing breaks unless the presale signer moves its account to real code, and the owner can replace it first.

What happens: Presale buys need an ECDSA signature from the stored presale signer. Buying is off and the supply is fully minted at this block, but the owner can reopen the sale. If the signer's account takes real code its signatures stop counting until the owner replaces it; an EIP-7702 delegation still works.

What the team can do: Replace the presale signer with setCustomerAddresses before that signer's account takes real code.

Evidence:
- [Source](https://etherscan.io/address/0x28b19a2885b68613d89c4e38eaf5cf3849978d70#code) recovers the signer with ECDSA and compares it with the stored presale address; no ERC-1271 call exists.
- [Source](https://etherscan.io/address/0x28b19a2885b68613d89c4e38eaf5cf3849978d70#code) shows setCustomerAddresses, callable only by the owner, which overwrites the stored presale signer.
- The stored presale signer [0x8ea9…b6a9](https://etherscan.io/address/0x8ea95bdc5cdddc0b7ebad841f0c1f2ca6168b6a9) has no code at block 26,438,999, and the owner is a live account.
