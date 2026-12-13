[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Brighter controller must rotate its signer before that account takes real code

Contract: unnamed 0x252433e21e0e0be906b556dc6c9ba83edbe02cd3 · project brighter
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x252433e21e0e0be906b556dc6c9ba83edbe02cd3#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can rotate the key.

What happens: The controller settles the wired Brighter vault's epoch on a bot call carrying a signature that must recover to the stored report signer. If the signer's account takes real code, no signature recovers to it and every settle reverts until the owner rotates it; an EIP-7702 delegation keeps working.

What the team can do: Rotate the report signer with setReportSigner before its account takes real code; an EIP-7702 delegation keeps verifying.

Evidence:
- [Settlement 0x2b40b7b1](https://etherscan.io/tx/0x2b40b7b1d1d092f9d9660ca239df3e5a1efb4f448f51506a5297d6e43bcbf540) called settle on the controller with a 65-byte signature and succeeded.
- [The controller](https://etherscan.io/address/0x252433e21e0e0be906b556dc6c9ba83edbe02cd3#code) stores the report signer; only the owner's setReportSigner can replace it, other callers are refused.
- [The wired vault](https://etherscan.io/address/0xdba6c9c3ca0ebf3cb29e792a7427355963e07756#code) holds 107,795.557489 USDb for its sUSDb holders and settles through this controller.
