[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Whitelist minting stops if the signer moves its account to real code

Contract: RandyTheRugger 0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0#code)

Why this severity: Nothing breaks unless the whitelist signer's account takes real code, and the owner can replace the key first.

What happens: RandyTheRugger's randyMint requires an ECDSA signature recovering to the stored whitelist key. The key is set and minting is open; the owner can replace it with setWhitelistSigningAddress. If the key's account takes real code, randyMint reverts until a new key is set; a 7702 delegation still works.

What the team can do: Replace the whitelist signing key with setWhitelistSigningAddress before that key's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0#code) recovers each randyMint signature with ECDSA and requires the result to equal the stored whitelist key.
- [setWhitelistSigningAddress](https://etherscan.io/address/0x8a2300b05eb2cf9f06bc2582f7e867d33bdf12e0#code) replaces the key and only the [owner](https://etherscan.io/address/0x2621fea5c841f09f3d7f5e60ea35acd4a0f2f9a4) can call it; the owner is an account with no code.
- The stored key is [0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3](https://etherscan.io/address/0x57e288f3d3d4d91bd428b64f9b9917e60f2d2fc3), an account with no code; four tokens exist and none is paused.
