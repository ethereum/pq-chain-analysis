[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Prover set refuses prover keys whose accounts move to real code

Contract: unnamed 0xecec5421a81dec20e32494d0b47a8509dd7e90cf
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xecec5421a81dec20e32494d0b47a8509dd7e90cf#code)

Why this severity: Breaks only if a listed prover moves its account to real code; the admin can enable a new prover key first.

What happens: It answers ERC-1271 for ECDSA signatures from its prover list; a key whose account has real code stops counting; EIP-7702 delegations work. Its admin is a listed prover. Dormant: the Taiko inbox it resolves asks no ERC-1271; its owner can upgrade it, and the proxy owner can upgrade this contract.

What the team can do: Enable a new prover key with enableProver from the admin account, and disable the old one, before a prover's account moves to real code.

Evidence:
- The [implementation](https://etherscan.io/address/0x92151948e0e024a626bfb9219763e9906d32d3aa#code) recovers the signer with ECDSA and accepts a hash only from a key on its prover list.
- Only the [admin](https://etherscan.io/address/0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09), an account without code, can call enableProver; it is a listed prover and the owner who can upgrade.
- The inbox it resolves has no ERC-1271 selector; its [owner](https://etherscan.io/address/0x75ba76403b13b26ad1bec70d6ee937314eeacd0a), a contract, can upgrade the inbox.
