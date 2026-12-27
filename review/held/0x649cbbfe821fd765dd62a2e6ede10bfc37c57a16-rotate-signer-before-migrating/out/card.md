[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Mutation sale controller refuses buyers if its signer moves to real code

Contract: MutationController 0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16#code)

Why this severity: Breaks only if the signer moves to real code; the owner can replace the key first. Sales here now revert.

What happens: Buyers mint a Mutation here only with a signature from one stored signer key, recovered with ECDSA. The token now takes mints from another controller, so sales here revert unless its admin points back here. A signer moved to real code is refused; an EIP-7702 delegation still works.

What the team can do: Replace the signer with updateAuthorizedSigner before moving the signer's account to real code.

Evidence:
- [verifySignature](https://etherscan.io/address/0x649cbbfe821fd765dd62a2e6ede10bfc37c57a16#code) requires the recovered address to equal authorizedSigner, which the owner replaces with updateAuthorizedSigner.
- The [Mutation token](https://etherscan.io/address/0x77661cf15fbc9635a12bd038ecec705274eae2f9#readContract) names another address as its controller and refuses mints from this one.
