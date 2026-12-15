[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Ghost mint signers must be replaced before they move to real code

Contract: unnamed 0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0#code)

Why this severity: Works until a listed signer moves to real code; the owner can then add a new signer key.

What happens: Ghost mints a token to the caller only with an ECDSA signature from an address on its signer list. Minting is paused at this block; its owner can resume it. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addSigner and remove the old one before moving any signer's account to real code.

Evidence:
- [mint](https://etherscan.io/address/0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0#code) refuses a signature that does not recover a listed signer, and the code has no ERC-1271 path.
- Minting is [paused](https://etherscan.io/address/0x528e046acfb52bd3f9c400e7a5c79a8a2c2863d0#readProxyContract); the owner, an externally owned account, can unpause it and add or remove signers.
