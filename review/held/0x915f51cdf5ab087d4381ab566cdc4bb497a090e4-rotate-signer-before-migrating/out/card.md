[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Origamasks signed minting stops if its signer moves to real code

Contract: Origamasks 0x915f51cdf5ab087d4381ab566cdc4bb497a090e4
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x915f51cdf5ab087d4381ab566cdc4bb497a090e4#code)

Why this severity: Nothing breaks unless the signing account takes real code, and the owner can replace the key first.

What happens: Origamasks sale mints need a signature from its stored signer key, which the owner can replace. If that signer's account takes real code, signed mints fail until the owner replaces it; an EIP-7702 delegation keeps working. The sale is closed at this block; the owner can reopen it.

What the team can do: Replace the signing key with setSignerAddress before that signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x915f51cdf5ab087d4381ab566cdc4bb497a090e4#code) recovers each mint signature with ECDSA and compares it to the stored signer.
- The [owner](https://etherscan.io/address/0x4fb7c9c32017c49cf598a6f9ade7038ef5f6d8dd) can replace the key with setSignerAddress and reopen the Closed sale with setSaleState.
- The [signer](https://etherscan.io/address/0x12367227acba32e16febb990a7a35e61c08664d5) has no code and has never sent a transaction; the contract has no ERC-1271 check.
