[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Physical-item sales stop if a shipping validator's account takes real code

Contract: Marketplace 0x62e1f5b76addff5d3b3f00c4b3bf83be5fa9a937
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xde921ede3d22069b35dcb24aae1c478bf74fb061#code)

Why this severity: Breaks only if a shipping validator moves to real code; the owner can replace it with setRole.

What happens: This marketplace sells physical items only with a shipping-cost signature, recovered with ECDSA, from an account in the shipping validator role. No account holds that role at the block, so these sales are closed until the owner adds one. A validator whose account takes real code stops counting.

What the team can do: Replace any shipping validator with setRole before that validator's account moves to real code.

Evidence:
- [validateShipping](https://etherscan.io/address/0x097ba5e553ee4dc49fbfc28af766082248d09430#code) recovers the signer with ECDSA and requires the validator role; the marketplace runs it by delegate call.
- [listRoleMembers](https://etherscan.io/address/0x43aef116d56e8dbb1c6b60e078d635936f01d61b#readProxyContract) returns no shipping validator at the block; the owner-only setRole adds one.
