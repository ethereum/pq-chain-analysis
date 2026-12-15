[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
YGME staking stops paying YGIO if its withdraw signer takes real code

Contract: YgmeStaking 0x1981f583d723bcbe7a0b41854afadf7fc287f11c
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1981f583d723bcbe7a0b41854afadf7fc287f11c#code)

Why this severity: Breaks only if the withdraw signer moves to real code; the owner can set a new signer first.

What happens: YgmeStaking pays YGIO tokens to a user only against an ECDSA voucher from one stored withdraw signer, and holds 90,659 YGIO. If that signer's account takes real code, withdrawals stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Set a new withdraw signer with setWithdrawSigner before moving the current signer's account to real code.

Evidence:
- [withdrawERC20](https://etherscan.io/address/0x1981f583d723bcbe7a0b41854afadf7fc287f11c#code) recovers the voucher's signer with ECDSA and requires it to equal the stored withdrawSigner.
- [setWithdrawSigner](https://etherscan.io/address/0x1981f583d723bcbe7a0b41854afadf7fc287f11c#code) lets the owner, an account without code, replace the signer.
