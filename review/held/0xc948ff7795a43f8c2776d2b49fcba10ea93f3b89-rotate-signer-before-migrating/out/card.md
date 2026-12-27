[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Metals mint issuers must add a new key before moving to real code

Contract: MetalsControllerPrivate 0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89#code)

Why this severity: Works until an issuer key moves to real code; the owner can then authorise another issuer key.

What happens: This controller validates mints of private precious-metal assets only when an authorised issuer signs the packet with ECDSA. An issuer whose account moves to real code stops being recognised; an EIP-7702 delegation keeps working. The owner, itself an authorised issuer, can add or remove issuers.

What the team can do: Authorise a new issuer key with setIssuer before moving the owner's issuer account to real code.

Evidence:
- [validateMint](https://etherscan.io/address/0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89#code) recovers the signer with ECDSA and requires authorizedIssuers[signer]; setIssuer lets the owner change that list.
