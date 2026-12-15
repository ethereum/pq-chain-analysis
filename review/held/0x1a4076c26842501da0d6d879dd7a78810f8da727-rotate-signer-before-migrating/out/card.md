[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Time Out Origin's fixed coupon signer must not take real code

Contract: Timeout 0x1a4076c26842501da0d6d879dd7a78810f8da727
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1a4076c26842501da0d6d879dd7a78810f8da727#code)

Why this severity: Works until the fixed signer takes real code; signed mints and claims then fail and nothing can replace it.

What happens: Time Out Origin checks mint and claim coupons against one ECDSA signer fixed at deployment. Its sale has not started and no token exists; the owner can open the signed phases. If the signer's account takes real code, coupons fail. An EIP-7702 delegation keeps working.

What the team can do: Keep the signer's account free of real code, or deploy a new contract with a replaceable signer before opening sales.

Evidence:
- [The coupon check](https://etherscan.io/address/0x1a4076c26842501da0d6d879dd7a78810f8da727#code) recovers the signer with ecrecover and compares it with a signer written at deployment.
- The signer, [0x99a7…6d89](https://etherscan.io/address/0x99a7130dc775db71e5252de59f0f156df1b96d89), is also the owner and is an account without code.
