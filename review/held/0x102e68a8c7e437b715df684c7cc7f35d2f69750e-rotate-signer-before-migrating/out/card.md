[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trusted signer account already holds real code; approvals stop under the change

Contract: PToken 0x102e68a8c7e437b715df684c7cc7f35d2f69750e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505#code)

Why this severity: The signer's account already holds real code; approvals stop under the change; a delegation would still recover.

What happens: Relayed calls are accepted only when their signature recovers to the stored trusted signer. Under the change a signature from an account with real code recovers to nothing, and this signer already has code. The owner can install a fresh signer key; the token has holders.

What the team can do: Install a signer key whose account keeps no real code, with setTrustedSigner, before relying on relayed calls under the change.

Evidence:
- [acceptRelayedCall](https://etherscan.io/address/0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505#code) recovers the approval signature and accepts only a recovery to the stored trusted signer.
- [setTrustedSigner](https://etherscan.io/address/0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505#code) is owner-only and writes the stored trusted signer.
- The [stored trusted signer's account](https://etherscan.io/address/0xb5977b683c64fce80a1f5b587964b6f77ee6cfdb) held 171 bytes of real code at the block.
