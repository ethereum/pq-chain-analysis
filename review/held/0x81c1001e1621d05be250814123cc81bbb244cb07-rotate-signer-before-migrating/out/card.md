[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant NodeSet yield oracle needs a new signer if its key's account takes code

Contract: PoAConstellationOracle 0x81c1001e1621d05be250814123cc81bbb244cb07 · project nodeset
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9c778410221841a35e0eea0e82e27cce78ee3c27#code)

Why this severity: Breaks only if the oracle key's account takes real code; the admin Safe can grant the role to a new key first.

What happens: This oracle reports yield for NodeSet's Constellation ETH vault if its ECDSA signer holds the oracle role. It has taken no report since 13 May 2025. If that key's account takes real code, reports fail until the admin Safe grants the role to a new key; a 7702 delegation still works.

What the team can do: Grant the oracle role to a new key and revoke the old one before the oracle signer's account takes real code.

Evidence:
- [setTotalYieldAccrued](https://etherscan.io/address/0x9c778410221841a35e0eea0e82e27cce78ee3c27#code) recovers the report's signer with ECDSA and requires it to hold the directory's oracle role.
- A 3-of-5 [Safe](https://etherscan.io/address/0xa4539a9ece2a653afc7c8dd49d27dd079ed19d00) holds the directory's admin role, which administers the oracle role and can grant it to a new key.
- The [last report](https://etherscan.io/tx/0x007b1cf8579ccfa1387a2566a7995ee4c834498fdcf0bb26dd6f9adb7fef9fde) was signed by the key that holds the oracle role today, and set the yield to zero.
