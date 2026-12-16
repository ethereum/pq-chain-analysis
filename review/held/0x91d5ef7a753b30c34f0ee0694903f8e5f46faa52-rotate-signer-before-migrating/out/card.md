[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
KannaSale claim managers lose signed claims if their accounts take real code

Contract: KannaSale 0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code)

Why this severity: A claim manager loses the signed claim only if its account takes real code; it can still release tokens directly.

What happens: KannaSale pays locked KNN to a recipient on a claim manager's ECDSA signature. If the claim manager's account takes real code, its signature is refused; an EIP-7702 delegation keeps working. The holder can still release tokens with direct unlockSupply and claim calls. It holds 69.49 KNN, all locked.

What the team can do: Replace a claim manager moving to real code with removeClaimManager and addClaimManager, or tell it to call unlockSupply and claim.

Evidence:
- [claimLocked](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) recovers the signer with ECDSA and requires an account holding the claim manager role; no ERC-1271 path exists.
- [claim](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) and [unlockSupply](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) are role-gated direct calls that release the same locked tokens.
- The [contract](https://etherscan.io/address/0x91d5ef7a753b30c34f0ee0694903f8e5f46faa52#code) holds 69.49 KNN, all locked, and its sale has no available supply; its owner is a contract that can add or remove claim managers.
