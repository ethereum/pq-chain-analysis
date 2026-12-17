[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token claims fail once the claim signer's account takes real code

Contract: unnamed 0xea57493a08100a749dc97bb49aedf01265a02e14
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 12 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xea57493a08100a749dc97bb49aedf01265a02e14#code)

Why this severity: Claims trust a stored signer key; it stops working when that account takes real code, and the owner can replace it.

What happens: Users claim tokens with a signature from a signer in a stored list the owner can write. The claim recovers the signer with ECDSA and requires it to be in that enabled list. If a signer's account takes real code, the recovery finds nothing and claims fail until the owner enables another key.

What the team can do: Replace the enabled signer key with the owner-only setter before that signer's account takes real code.

Evidence:
- A [claim](https://etherscan.io/tx/0xfb3673ed998da4737d1e193e5c8525fca2b75ccaf167c0962fde91c8f8d14cbd) to this contract succeeded and paid the caller 600,000 tokens from an approved treasury.
- Replaying that claim with real code at the signer's account reverts under the change ([code](https://etherscan.io/address/0xea57493a08100a749dc97bb49aedf01265a02e14#code)).
- The signer that claim used is enabled in stored state only the owner writes; an arbitrary address is not ([code](https://etherscan.io/address/0xea57493a08100a749dc97bb49aedf01265a02e14#code)).
