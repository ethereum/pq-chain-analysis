[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bridge proxy never set up; validators moving to real code could not sign

Contract: EternalStorageProxy 0xbedbf2d05237af8595039760d14fec731c78ac62
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x1fe164132a01281d2261e77f5f603c04b78f5359#code)

Why this severity: Breaks only if a validator moves its account to real code; the bridge has no validators set yet.

What happens: This bridge proxy's validators submit withdrawal signatures that must recover with ECDSA to the sender's own address. It has never been set up: no validator contract is set and it holds no ETH. A validator whose account takes real code could not submit; an EIP-7702 delegation keeps working.

What the team can do: Set up the bridge with validators that can be replaced, before relying on it.

Evidence:
- [submitSignature](https://etherscan.io/address/0x1fe164132a01281d2261e77f5f603c04b78f5359#code) requires the signature to recover with ECDSA to the validator that sends it.
- [The proxy](https://etherscan.io/address/0xbedbf2d05237af8595039760d14fec731c78ac62#readProxyContract) reports isInitialized false and no validator contract.
- [Its one upgrade](https://etherscan.io/tx/0xfdd5fb104582e0d11e2abedcbbbe8aaa34d0420e1da482b0067154ecff74f172), in October 2020, pointed it at the bridge code.
