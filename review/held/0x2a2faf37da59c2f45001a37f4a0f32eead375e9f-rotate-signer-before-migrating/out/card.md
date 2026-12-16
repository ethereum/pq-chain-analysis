[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant MappingToken signers must rotate keys before moving to real code

Contract: MappingToken 0x2a2faf37da59c2f45001a37f4a0f32eead375e9f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code)

Why this severity: Dormant now; once live, a signer whose account takes real code stops counting, and its key can be replaced first.

What happens: Dormant MappingToken implementation: uninitialized, no ETH, receive reverts. Anyone can initialize it; the factory's governor can point its implementation back here. When live, receive takes ECDSA signatures; a signer with real code stops counting (an EIP-7702 delegation works), so rotate first.

What the team can do: Ask each signer for a new key and have the factory's authority grant it quota before that signer's account takes real code.

Evidence:
- [receive](https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code) recovers each signer with ECDSA and requires the recovered address to equal the named signer.
- [The initializer](https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code) is still open at the block: its guard passes and any caller can set the factory, cap, name and domain separator.
- [The factory](https://etherscan.io/address/0x2a2faf37da59c2f45001a37f4a0f32eead375e9f#code) now returns another MappingToken implementation, and its live governor can set the implementation back to this address.
