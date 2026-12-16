[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bridge rejects a validator's signatures once its account takes real code

Contract: BridgeEndpoint 0x84254da34abe4678017a5bf78506b48490ce4547
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x84254da34abe4678017a5bf78506b48490ce4547#code)

Why this severity: The path is dormant: the registry owner has not approved this endpoint; it can approve it and replace validator keys.

What happens: BridgeEndpoint needs 4 registry validators' ECDSA signatures for a relayer order; a validator whose account takes real code stops counting, a 7702 delegation still works. The path is dormant: the registry's multisig owner has not approved the endpoint; it can approve it and replace validator keys.

What the team can do: Replace a validator's key with revokeValidators and grantValidators before it moves to real code; the owner must also approve the endpoint.

Evidence:
- The [verified source](https://etherscan.io/address/0x84254da34abe4678017a5bf78506b48490ce4547#code) recovers each proof with ECDSA and requires a validator-role signer for at least four proofs.
- The [registry](https://etherscan.io/address/0x13b72a19e221275d3d18ed4d9235f8f859626673#code) holds 10 validators, requires 4; its 3-of-6 owner can replace them but has not approved this endpoint.
