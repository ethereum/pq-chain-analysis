[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Swap contract stops taking signed trades if its signer moves to real code

Contract: unnamed 0x77acf9c55106e20fa41f418e2453cdae7ba62f2f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x77acf9c55106e20fa41f418e2453cdae7ba62f2f#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.

What happens: This contract runs a trade only when it carries an ECDSA signature that recovers to its stored trusted signer, which is also its owner. If that signer's account takes real code, signed trades revert; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner.

What the team can do: Set a new trusted signer with setSigner before moving the current signer's account to real code.

Evidence:
- The [implementation's bytecode](https://etherscan.io/address/0x20674efc6039cd6fd5b3f0c225a66b3f6b61ce59#code) recovers the signer with ECDSA and reverts with "Invalid signature" unless it is the stored signer.
- The signer and the owner, who can call setSigner, are both [0x9ef4…0d6c](https://etherscan.io/address/0x9ef4df48a429c462e8959953c6a16cae95ae0d6c), an account without code.
