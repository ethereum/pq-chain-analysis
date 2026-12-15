[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ticket payments stop if the verifier account takes real code

Contract: TicketPayment 0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40#code)

Why this severity: Breaks only if the verifier account moves to real code; no function can replace its key, so a new deployment is the fix.

What happens: This contract takes a ticket payment only with an ECDSA signature from one verifier key, set when it was deployed. No function replaces that key, so if the verifier account takes real code, every payment reverts until a new contract is deployed. An EIP-7702 delegation keeps working.

What the team can do: Deploy a new contract with another verifier key before the current verifier account takes real code.

Evidence:
- [payment](https://etherscan.io/address/0xe8f7348d9ba67d21c0d67b4b77c5be97dccc2c40#code) requires the recovered signer to equal the verifier address.
- The [verifier address](https://etherscan.io/address/0x74a3f8bfeca8b2410f77a34a1a634e934b0b716c) is written only in the constructor; the owner can change the treasury and tokens, not the verifier.
