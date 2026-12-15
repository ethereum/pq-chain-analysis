[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Name registrar stops taking orders if its order signer moves to real code

Contract: IDRegistrar 0xec8554c3ff5b986a6f631c402d281e27a7a42b5c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8#code)

Why this severity: Breaks only if the order signer moves to real code; the admin can set a new signer first.

What happens: This registrar sells eth.xid names. At the block it registers them only with orders signed by one stored key, checked with ECDSA. If that key's account moves to real code, registration stops until the admin sets a new signer or reopens unsigned registration. An EIP-7702 delegation keeps working.

What the team can do: Set a new order signer with setOrderSigner before moving the current signer's account to real code.

Evidence:
- [registerWithOrder](https://etherscan.io/address/0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8#code) recovers the order signature with ECDSA and compares it with the stored order signer.
- [setOrderSigner](https://etherscan.io/address/0x090323ae9bd72e85bfbea346bd9c9f24bbee9af8#code) lets the [admin](https://etherscan.io/address/0xf8e03bd4436371e0e2f7c02e529b2172fe72b4ef) replace that key; unsigned registration is switched off.
