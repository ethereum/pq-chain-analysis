[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Multisig's only signer stops counting in signed calls if it takes real code

Contract: MultiSig 0x18a02bdb660bff84253b09397939e04125cf2526
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x18a02bdb660bff84253b09397939e04125cf2526#code)

Why this severity: Breaks only if the signer takes real code; the signer can also add a fresh key with setSigner by a direct call.

What happens: This multisig recovers each signature given to execute with ECDSA and accepts only listed signers. It has one signer, who signs alone. If that signer's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. No call has run through execute yet.

What the team can do: Add a fresh no-code signer key with setSigner before the current signer's account takes real code, which can then never be removed.

Evidence:
- [execute](https://etherscan.io/address/0x18a02bdb660bff84253b09397939e04125cf2526#code) recovers each signature given with ecrecover and requires each to be a listed signer.
- [setSigner](https://etherscan.io/address/0x18a02bdb660bff84253b09397939e04125cf2526#code) lets the signer add or remove keys by a direct call, but only accounts with no code.
