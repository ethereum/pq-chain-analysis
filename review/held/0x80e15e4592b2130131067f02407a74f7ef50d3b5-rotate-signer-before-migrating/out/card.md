[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MSOCover's price signer must be replaced before its account takes real code

Contract: MSOCover 0x80e15e4592b2130131067f02407a74f7ef50d3b5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x80e15e4592b2130131067f02407a74f7ef50d3b5#code)

Why this severity: Purchases work until the price signer's account moves to real code; the owner can replace that key first.

What happens: MSOCover sells cover for ETH or tokens; each purchase needs a quote signed with ECDSA by a stored signer key. If that signer's account moves to real code, purchases fail; an EIP-7702 delegation keeps working. The owner can replace the key. The contract is not paused and has recorded one purchase.

What the team can do: Replace the price signer with setSigner before that signer's account moves to real code.

Evidence:
- [permit](https://etherscan.io/address/0x80e15e4592b2130131067f02407a74f7ef50d3b5#code) recovers the quote's signer with ecrecover and requires it to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x80e15e4592b2130131067f02407a74f7ef50d3b5#code) lets the owner store a new signer address.
