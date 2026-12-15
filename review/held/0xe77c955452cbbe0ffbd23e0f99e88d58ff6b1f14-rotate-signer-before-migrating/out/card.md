[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Elven Settlement unstaking stops if its validator account takes real code

Contract: ElderSettlements 0xe77c955452cbbe0ffbd23e0f99e88d58ff6b1f14 · project ethernal-elves
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x29a5f717884754a309892ce7a2ca82cfdf2e2207#code)

Why this severity: Breaks only if the validator account moves to real code; the admin can then set a new validator key.

What happens: Players stake their Elven Settlement NFTs in this contract and get them back with unstake, which needs a signature from a stored validator key. It holds 253 staked NFTs. If the validator's account takes real code, unstaking fails until the admin sets a new validator.

What the team can do: Call setValidator with a new ECDSA key before the validator's account moves to real code.

Evidence:
- [_isSignedByValidator](https://etherscan.io/address/0x29a5f717884754a309892ce7a2ca82cfdf2e2207#code) recovers the signer with ecrecover and compares it with the stored validator.
- [setValidator](https://etherscan.io/address/0x29a5f717884754a309892ce7a2ca82cfdf2e2207#code) lets the admin replace the validator key.
