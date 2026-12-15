[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Quest reward vault stops paying if its signers move to real code

Contract: Rewards 0x12fbf44662db95e8b9e40053766cef0c1c9cea14
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x12fbf44662db95e8b9e40053766cef0c1c9cea14#code)

Why this severity: Breaks only if signers move their accounts to real code; any signer can add a new key first.

What happens: Rewards deposits and withdrawals need an ECDSA signature that recovers to a whitelisted signer. Of the three signers set at deployment, two are plain accounts and one is a Safe, which has real code. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addWhitelistSigner and remove the old one before moving a signer's account to real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0x12fbf44662db95e8b9e40053766cef0c1c9cea14#code) recovers the signature with ECDSA and accepts it if the signer is whitelisted.
- [addWhitelistSigner and removeWhitelistSigner](https://etherscan.io/address/0x12fbf44662db95e8b9e40053766cef0c1c9cea14#code) let any signer, which holds the manager role, change the signer list.
