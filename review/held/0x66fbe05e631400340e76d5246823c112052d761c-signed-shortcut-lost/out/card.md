[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MetaTransactionRelayer signed approve stops for accounts with real code

Contract: MetaTransactionRelayer 0x66fbe05e631400340e76d5246823c112052d761c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c#code)

Why this severity: Signers whose accounts take real code lose the signed relay; calling approve directly still works, nothing is locked.

What happens: It runs a signed approve request: it recovers the signer with ECDSA, requires the result to equal the named user, and calls approve on the named token as itself. A signer whose account takes real code loses the signed path; direct approve on the token remains, and an EIP-7702 delegation keeps it.

What the team can do: Tell signers that executeMetaApprove fails once their account takes real code; approve directly on the token still works.

Evidence:
- [executeMetaApprove](https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c#code) recovers the signer with ECDSA and requires the result to equal the user named in the request.
- The [token approve](https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c#code) is called by the relayer on the named token; the token's own approve takes no signature.
- The [contract](https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c) is not a proxy and has no upgrade function; its transaction count is 1, its deployment.
