[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Public mints stop if its only signer's account takes real code

Contract: DfansPass 0x0534b77b1de94dba1737ed6097e529ce9f44bb9b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x44ae27fbab10fe76ab0347be524feb522ad50f91#code)

Why this severity: Nothing breaks unless the signer moves its account to real code; the owner can add a new signer first.

What happens: Ten passes are published and none minted; the public mint takes a voucher signed by a key in the signer set, which holds one key, the owner's account. If that account takes real code, its vouchers are refused and public mints revert; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addSigner before the owner's account, the only signer, moves to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x44ae27fbab10fe76ab0347be524feb522ad50f91#code) recovers each mint voucher with ECDSA and accepts it only from a key in the signer set.
- [addSigner](https://etherscan.io/address/0x44ae27fbab10fe76ab0347be524feb522ad50f91#code) adds a key and only the owner can call it; the owner is 0x8aa8f881fcd634f58f194bccc4697801f9b5eb23, an account with no code.
- [The pass](https://etherscan.io/address/0x0534b77b1de94dba1737ed6097e529ce9f44bb9b) has published ten tokens and minted none, is not paused, and holds no ETH.
