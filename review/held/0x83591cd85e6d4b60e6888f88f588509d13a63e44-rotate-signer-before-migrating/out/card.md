[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Daily Cargo proxy never set up; its signer must rotate before moving to code

Contract: FreeNFTDailyCargo 0x83591cd85e6d4b60e6888f88f588509d13a63e44
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x8af8ebfab011a67c70501f91521c0662125c3c63#code)

Why this severity: Breaks only if the signer account takes real code after setup; the owner can set a new signer first.

What happens: This Daily Cargo proxy is uninitialized: owner, name, symbol and signer are unset and it holds no tokens or ETH. Anyone can initialize it and set an owner and signer. Claims then need that signer's ECDSA signature; if the signer account takes real code, claims revert until the owner sets a new one.

What the team can do: Set up the proxy with a signer that can be replaced, and replace it before the signer account moves to real code.

Evidence:
- [initialize](https://etherscan.io/address/0x8af8ebfab011a67c70501f91521c0662125c3c63#code) is public and makes the caller owner; setSignerAddress in the same code is owner-only.
- [getDailyCargo](https://etherscan.io/address/0x8af8ebfab011a67c70501f91521c0662125c3c63#code) requires a signature that recovers with ECDSA to the stored signerAddress.
- [The proxy](https://etherscan.io/address/0x83591cd85e6d4b60e6888f88f588509d13a63e44#readProxyContract) reports owner() zero, empty name and symbol, and its signer slot is zero.
