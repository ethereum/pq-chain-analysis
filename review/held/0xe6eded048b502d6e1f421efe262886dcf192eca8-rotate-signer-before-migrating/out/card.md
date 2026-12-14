[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Stock router stops for users while its trusted signer account has real code

Contract: MasterRouterExtension 0xe6eded048b502d6e1f421efe262886dcf192eca8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x3a8a98d341589734b23d841e2683e0a196c09634#code)

Why this severity: Works until the trusted signer's account takes real code; the stored governor can then install a new key.

What happens: A user mints or redeems tokenized stocks through this router, spending their own funds. Each action needs a signature recovered with ECDSA against the stored trusted signer. A signer whose account takes real code stops verifying until the governor sets another; a delegation keeps working.

What the team can do: Replace the trusted signer with setTrustedSigner before that signer's account takes real code; a delegation needs no change.

Evidence:
- The [verified source](https://sourcify.dev/server/repo-ui/1/0x3a8a98d341589734b23d841e2683e0a196c09634) recovers each action's signature and requires the stored trusted signer.
- [setTrustedSigner](https://sourcify.dev/server/repo-ui/1/0x3a8a98d341589734b23d841e2683e0a196c09634) replaces the signer; only the stored governor can call it.
