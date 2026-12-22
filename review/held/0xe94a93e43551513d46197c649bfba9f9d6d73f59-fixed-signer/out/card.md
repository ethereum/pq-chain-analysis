[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Token sale's fixed KYC keys stop buyer claims if one takes real code

Contract: RC_KYC 0xe94a93e43551513d46197c649bfba9f9d6d73f59
Found by: ecrecover-caller-census · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe94a93e43551513d46197c649bfba9f9d6d73f59#code)

Why this severity: Buyer claims need one of two KYC keys fixed at deployment; if a key takes real code, its claims revert.

Not fixed by the amended EIP-8151: third-party

What happens: Tokens need a KYC signature from one of two keys fixed at deployment. The sale ended in 2018, but its owner can reopen it. A key that takes real code stops the claims it signs, reopened or not. Buyers submit those signatures and lose; the contract never calls the key, so they cannot make it vouch.

What the team can do: Keep both KYC signer accounts free of real code: the sale's signers are fixed at deployment.

Evidence:
- The [verified source](https://etherscan.io/address/0xe94a93e43551513d46197c649bfba9f9d6d73f59#code) recovers each KYC signature with ecrecover and accepts only two keys set in the constructor.
- The sale's [owner](https://etherscan.io/address/0x644a7ba576a1132765625133d311419b72570053) can call setTime to move the end time, which reopens the ended sale.
