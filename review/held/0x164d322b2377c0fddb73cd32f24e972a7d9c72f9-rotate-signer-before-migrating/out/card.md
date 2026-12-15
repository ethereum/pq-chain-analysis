[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Vega validators' multisig stops counting signers that move to real code

Contract: MultisigControl 0x164d322b2377c0fddb73cd32f24e972a7d9c72f9 · project vega-protocol
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x164d322b2377c0fddb73cd32f24e972a7d9c72f9#code)

Why this severity: Nothing breaks unless a signer moves its account to real code, and the signers can replace that key first.

What happens: Vega's MultisigControl lets its validators approve actions on other contracts when enough of them sign with ECDSA. It lists 13 signers and needs more than two thirds of them to sign. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Replace a validator's key with remove_signer and add_signer before that validator's account takes real code.

Evidence:
- [verify_signatures](https://etherscan.io/address/0x164d322b2377c0fddb73cd32f24e972a7d9c72f9#code) recovers each signature with ecrecover and counts it only if the address is a stored signer.
- [add_signer and remove_signer](https://etherscan.io/address/0x164d322b2377c0fddb73cd32f24e972a7d9c72f9#code) change the signer set when the current signers sign the change.
