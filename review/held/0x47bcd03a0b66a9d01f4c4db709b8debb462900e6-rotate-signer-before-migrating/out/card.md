[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Fluffy signature checker's operator must rotate before moving to real code

Contract: unnamed 0x47bcd03a0b66a9d01f4c4db709b8debb462900e6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x47bcd03a0b66a9d01f4c4db709b8debb462900e6#code)

Why this severity: Works until the operator's account takes real code; the owner can replace the operator first.

What happens: This contract checks signatures for contracts the FLUFFY TOKEN lists: a call passes only if each stored operator signs, matched by ECDSA recovery. One operator is stored. If its account moves to real code, its signatures stop matching; an EIP-7702 delegation keeps working.

What the team can do: Replace the operator with setoperators before the operator's account moves to real code.

Evidence:
- [The code](https://etherscan.io/address/0x1fb0c4deac032df07021ddcdc0f09740ce53047d#code) recovers each signature with ecrecover and requires it to equal the operator stored at the same position.
- [The proxy](https://etherscan.io/address/0x47bcd03a0b66a9d01f4c4db709b8debb462900e6) stores one operator, an account with no code; its owner can replace it with setoperators.
