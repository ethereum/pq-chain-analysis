[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
MERewards signer must be replaced before its account moves to real code

Contract: MERewards 0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972#code)

Why this severity: Claims stop once the signer's account takes real code; the owner can replace the signer first.

What happens: MERewards pays a reward token to holders of vouchers signed by one stored signer key, recovered with ECDSA. If the signer's account takes real code, claims fail; an EIP-7702 delegation keeps working. No reward token is set at this block; the owner can set one.

What the team can do: Replace the signer with setSigner before the signer's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0xe96b033fc6043c4ec13ad1a35a36ceb5729b4972#code) requires the recovered voucher signer to equal the stored signer; setSigner lets the owner replace it.
