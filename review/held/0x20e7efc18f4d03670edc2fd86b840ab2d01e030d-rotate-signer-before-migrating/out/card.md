[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FX bridge validators must replace keys before their accounts take real code

Contract: FxBridgeLogic 0x20e7efc18f4d03670edc2fd86b840ab2d01e030d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code)

Why this severity: Nothing breaks unless a validator's account takes real code; the current set can replace that key first.

What happens: This bridge sends batches and changes its validator set only when validators holding enough power sign with ECDSA. Today it lists no bridge token and cannot mint FX, so no batch pays out; its owner can add a token. A validator whose account takes real code stops counting.

What the team can do: Have validators sign updateValset with a set that replaces a key before that key's account takes real code.

Evidence:
- [verifySig](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) accepts a validator only if ECDSA recovers that validator's address.
- [updateValset](https://etherscan.io/address/0xe3b188a37cfab3980aeebfa0115eeb7f9773c419#code) stores a new validator set once enough of the current set signs it.
