[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signed name actions stop for signers whose accounts take real code

Contract: SignatureController 0x82ef94294c95ad0930055f31e53a34509227c5f7
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x82ef94294c95ad0930055f31e53a34509227c5f7#code)

Why this severity: No funds lock: an owner whose account takes real code loses the relayed path but can still call the Registry directly.

What happens: This contract relays .crypto name actions with an ECDSA signature from the token's owner or approved operator. If the signer's account takes real code, recovery returns no address and the call reverts; an EIP-7702 delegation still works. The owner or operator can still act directly on the Registry.

What the team can do: Tell token owners whose accounts take real code to call the Registry directly for transfers, burns, mints and resolver changes.

Evidence:
- The [verified source](https://etherscan.io/address/0x82ef94294c95ad0930055f31e53a34509227c5f7#code) recovers the signer with ECDSA and requires the Registry to list it as the token's owner or an approved address or operator.
- The same [Registry](https://etherscan.io/address/0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe#code) lets the owner or operator transfer, burn, mint or resolve a name by calling it directly.
- The [.crypto Registry](https://etherscan.io/address/0xd1e5b0ff1287aa9f9a268759062e4ab08b9dacbe#code) accepts this contract as a controller, so the relay can act on names.
