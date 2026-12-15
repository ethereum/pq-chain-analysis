[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant FundRequestContract stops paying claims if its signer takes real code

Contract: FundRequestContract 0x16db68d8143baa1609393ef2934a5bdd7369eae0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x16db68d8143baa1609393ef2934a5bdd7369eae0#code)

Why this severity: Claims stop if the signer moves to real code; the owner can set a new signer first. No signer is set today.

What happens: FundRequestContract pays a funded request's tokens to a solver when one stored claim signer signs the claim with ECDSA. It is dormant: no signer is set, it holds no FND or ETH, and its repositories do not list it as a caller. A signer whose account later takes real code stops counting.

What the team can do: Replace the claim signer with setClaimSignerAddress before its account moves to real code, if claims are restarted.

Evidence:
- [validClaim](https://etherscan.io/address/0x16db68d8143baa1609393ef2934a5bdd7369eae0#code) recovers the claim signature with ecrecover and compares it with the stored claimSignerAddress.
- [setClaimSignerAddress](https://etherscan.io/address/0x16db68d8143baa1609393ef2934a5bdd7369eae0#code) lets the owner, an account without real code that has sent 530 transactions, replace the signer.
