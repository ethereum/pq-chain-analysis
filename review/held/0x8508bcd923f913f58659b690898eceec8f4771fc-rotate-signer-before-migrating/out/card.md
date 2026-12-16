[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Shipping quote signer needs a new key before its account takes real code

Contract: OmniShippingWrapper 0x8508bcd923f913f58659b690898eceec8f4771fc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8508bcd923f913f58659b690898eceec8f4771fc#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can replace the signer first.

What happens: Shipping quotes and redeems require an ECDSA signature recovering to the stored signer. If that signer's account takes real code, recovery fails and those calls revert until the owner replaces it. At the block the signer and fee receiver are set; the signer has no code and sent no transactions.

What the team can do: Have the owner call setSigner with a new key before the signer's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x8508bcd923f913f58659b690898eceec8f4771fc#code) checks each signed quote by recovering the signer with ECDSA and comparing it with the stored signer.
- [setSigner](https://etherscan.io/address/0x8508bcd923f913f58659b690898eceec8f4771fc#code) is restricted to the owner, who can replace the stored signer.
