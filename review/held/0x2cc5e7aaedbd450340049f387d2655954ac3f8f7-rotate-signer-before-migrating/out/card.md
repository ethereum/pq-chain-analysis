[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Settlement router refuses listed signers whose accounts take real code

Contract: KyoSettlementRouter 0x2cc5e7aaedbd450340049f387d2655954ac3f8f7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2cc5e7aaedbd450340049f387d2655954ac3f8f7#code)

Why this severity: Breaks only if a trusted key's account takes real code; the owner can replace that key first.

What happens: This router answers signature checks made in its name: it accepts an ECDSA signature from its owner or from an identity signer it lists. A listed signer whose account takes real code stops counting; only the owner is also asked through its own code. It is paused, which does not stop this check.

What the team can do: Replace an identity signer with setIdentitySigner before its account takes real code; an owner moving to code must answer isValidSignature.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x2cc5e7aaedbd450340049f387d2655954ac3f8f7#code) recovers an ECDSA signature and accepts the owner or a listed identity signer.
- The [owner](https://etherscan.io/address/0x7b99bed47a9faba58a431d5456d5edfde012d3a3), an account without code, can list or remove identity signers and hand over ownership.
