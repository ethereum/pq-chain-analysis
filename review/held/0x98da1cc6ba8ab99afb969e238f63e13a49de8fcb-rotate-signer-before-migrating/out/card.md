[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Payments and refunds stop if the permit signer moves to real code

Contract: unnamed 0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb#code)

Why this severity: The permit functions stop working only if the signer's account takes real code; the admin can replace the signer first.

What happens: Payments, refunds and permit checks require an ECDSA signature from the signer key stored in the contract. If the signer's account takes real code, its signatures stop recovering and these calls revert until the admin replaces the signer with setAuthorizer. An EIP-7702 delegation keeps working.

What the team can do: Replace the signer with setAuthorizer before the signer's account takes real code.

Evidence:
- The [proxy](https://etherscan.io/address/0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb#code) delegates to unverified [implementation](https://etherscan.io/address/0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944#code) 0x8447e6a36acb3e2bdebc5bfc88c11d2fb4bc1944, whose bytecode calls ecrecover and compares the result with storage slot 0x68.
- The [stored signer](https://etherscan.io/address/0x8b26edb4048fcc1b15e9fef3ee7e9757b98c985a) has no code; the [admin](https://etherscan.io/address/0x9487e4d57c777769df4495aa9795ee7c6b54f9d2) can replace the signer with setAuthorizer.
- Two payments are recorded in the [contract's storage](https://etherscan.io/address/0x98da1cc6ba8ab99afb969e238f63e13a49de8fcb#code) (records 1 and 2).
