[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Auth manager signers must be replaced before their accounts take real code

Contract: unnamed 0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b#code)

Why this severity: Breaks only if a listed signer's account takes real code; the governor can replace that signer first.

What happens: This auth manager accepts transferOrClaim and one other signed request only when the ECDSA signature recovers to a listed signer. Its one listed signer, 0x269bc057, has no code; if it takes real code it stops counting, while an EIP-7702 delegation keeps working. The governor can replace it.

What the team can do: Replace a listed signer with addSigner and deleteSigner before that signer's account takes real code.

Evidence:
- [Unverified bytecode](https://etherscan.io/address/0x1cd10f5b654613d48410014e946946794e865ecc#code) of the implementation: the ecrecover call, the signer-list lookup and the governor-only signer setters.
- [AddSigner](https://etherscan.io/tx/0x90b34438e8a7a3a10400615e2fa68d9f093a3a96e589e543f58013527d5707ac) lists 0x269bc057 as a signer; its entry is still set at the block.
