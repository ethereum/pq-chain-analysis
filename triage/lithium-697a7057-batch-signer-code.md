---
id: lithium-697a7057-batch-signer-code
format: 2
title: "Lithium channel batches revert when one party's account takes real code"
status: candidate
severity: INFORMATIONAL
justification: "One party's account taking real code reverts every channel batch; the other party or a watchtower pays."
category: migration-notice
pattern: PQ-16
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  name: "Lithium"
  project: hydranet
  label:
  code: verified
  code_url: https://etherscan.io/address/0x697a7057a0c6d1043ec9abbfabddc62146d15223#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Settle open channels before either party moves its account to real code; add an ERC-1271 path."
evidence_level: source
primitive: ecrecover
checks:
- id: team-line
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/Lithium.sol
  line: 30
  has: '/// @author Hydranet'
  says: "the verified source names Hydranet as the contract's author"
  for: [project]
- id: update-batch
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/Lithium.sol
  lines: [45, 50]
  has: 'function updateChannel(ChannelConfig calldata channelConfig, SignedAssetState[] calldata assetStates) external payable nonReentrant { uint256 ethRequired = LithiumUpdater.updateChannelCalldata(store, channelConfig, assetStates);'
  says: "updateChannel takes an array of signed asset states and passes it to the updater"
  for: [what, evidence-1]
- id: update-sender
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumUpdater.sol
  line: 94
  has: 'if (msg.sender != channelConfig.alice && msg.sender != channelConfig.bob) revert InvalidSender();'
  says: "only a channel party may submit an update"
  for: [what, justification, action, notes]
- id: update-loop
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumUpdater.sol
  lines: [100, 103]
  has: 'for (uint256 i = 0; i < length;) { SignedAssetState calldata signedAssetState = signedAssetStates[i]; LithiumVerification.verifyAssetChannelStateSignaturesCalldata(channelConfig, signedAssetState);'
  says: "the update loop verifies every state's two signatures with no catch"
  for: [what, evidence-1, justification]
- id: recover-both
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumVerification.sol
  lines: [95, 100]
  has: 'if (ECDSA.recover(ethSignedHash, signedAssetState.aliceSignature) != alice) { revert InvalidAliceSignature(); } if (ECDSA.recover(ethSignedHash, signedAssetState.bobSignature) != bob) { revert InvalidBobSignature(); }'
  says: "each state's two signatures are recovered with ECDSA; a failed or wrong recovery reverts"
  for: [what, evidence-1, justification, action]
- id: settle-batch
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumSettler.sol
  lines: [80, 83]
  has: 'for (uint256 i = 0; i < length;) { SignedAssetState calldata signedAssetState = signedAssetStates[i]; LithiumVerification.verifyAssetChannelStateSignaturesCalldata(channelConfig, signedAssetState);'
  says: "unilateral settlement verifies both signatures per state in one loop"
  for: [what, evidence-1]
- id: settle-sender
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumSettler.sol
  lines: [134, 136]
  has: 'if (dispute.disputeDeadline == 0 && msg.sender != channelConfig.alice && msg.sender != channelConfig.bob) { revert InvalidSender(); }'
  says: "before a dispute only a channel party may settle; after one a watchtower may submit"
  for: [what, notes]
- id: revoke-batch
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumRevoker.sol
  lines: [91, 97]
  has: 'uint256 length = signedRevocations.length; distributions = new AssetDistribution[](length); for (uint256 i = 0; i < length;) { SignedRevocation calldata signedRevocation = signedRevocations[i]; address revoker = LithiumVerification.verifyRevocationSignatureCalldata(alice, bob, channelNumber, signedRevocation);'
  says: "penalizeRevokedChannel loops over signed revocations and recovers each revoker"
  for: [what, evidence-2, justification]
- id: revoke-permissionless
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumRevoker.sol
  line: 33
  has: 'The function is permissionless'
  says: "the source says the penalty path is permissionless, so a third party submits it"
  for: [what, evidence-2, justification, notes]
- id: no-1271
  selector: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the runtime code has no ERC-1271 entry point"
  for: [what, evidence-3, notes, action]
- id: ecrecover-gas
  bytecode: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  has: "60015afa"
  says: "the code calls ecrecover with all remaining gas"
  for: [notes]
- id: no-proxy
  storage: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty: not a proxy"
  for: [notes, upgradeable]
- id: has-code
  code: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  is: contract
  says: "the address has contract code at the block"
  for: [notes]
sources:
- who: "skylenet:T-01a28dd6-0a58-7656-b3ae-32df059cc2d5, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Lithium is a payment channel. Updating, settling or penalizing a channel takes an array of states or revocations signed by both parties, each signature recovered with ECDSA in a loop. If one party's account has real code, the recovery fails, the whole batch reverts, and the sender pays.

## Evidence

- The [verified source](https://etherscan.io/address/0x697a7057a0c6d1043ec9abbfabddc62146d15223#code) loops over SignedAssetState[] and recovers Alice's and Bob's signatures with ECDSA; one failed recovery reverts the call.
- penalizeRevokedChannel is permissionless: a third party submits SignedRevocation[] and each revoker signature must recover to Alice or Bob ([source](https://etherscan.io/address/0x697a7057a0c6d1043ec9abbfabddc62146d15223#code)).
- The runtime code has no isValidSignature selector, so a party whose account has real code is never asked through ERC-1271 ([code](https://etherscan.io/address/0x697a7057a0c6d1043ec9abbfabddc62146d15223#code)).

## Reviewer notes

### Mechanism

`updateChannel` (Lithium.sol 45-53) passes the array to `LithiumUpdater.updateChannelCalldata` (LithiumUpdater.sol 86-110), which requires `msg.sender` to be `channelConfig.alice` or `bob` (94) and loops over `signedAssetStates` (100), calling `verifyAssetChannelStateSignaturesCalldata` (103). That function (LithiumVerification.sol 69-101) recovers `aliceSignature` and `bobSignature` with `ECDSA.recover` (95, 98) and reverts `InvalidAliceSignature` / `InvalidBobSignature` when a recovered address is not the party named in `channelConfig`. Under EIP-8151 `ecrecover` returns no address for an account with real code, so one party's account taking real code reverts the whole batch; the sender pays.

`unilateralSettleChannel` (Lithium.sol 56-62) uses the same per-state check in a loop (LithiumSettler.sol 80-83). Before a dispute opens, only a channel party may call it (134); after a dispute, a watchtower may submit a higher-nonce co-signed state. `penalizeRevokedChannel` (Lithium.sol 82-92) is permissionless (LithiumRevoker.sol 33) and loops over `SignedRevocation[]` (93-97), each signature recovered with `ECDSA.recover` (LithiumVerification.sol 206) and required to be alice or bob (207).

There is no ERC-1271 path: the runtime code has no `isValidSignature(bytes32,bytes)` selector, and the signer's account is never called. There is no cancel function; a signed state is superseded only by a higher-nonce co-signed state or a dispute that also needs both signatures. The counterparty or watchtower sends the transaction and pays for a reverted batch; the signer does not send it and cannot make its account vouch there (`unfixed: third-party`). It holds no ETH or priced tokens and had no calls since deployment; not a proxy, no upgrade path.

### Checks

- Header facts: scaffolded by tools/new_finding.py at block 26,660,000; verified source; no proxy (EIP-1967 slot empty); value $0.
- Who submits and pays: updateChannel requires msg.sender == alice || bob (LithiumUpdater.sol 94); unilateralSettleChannel admits a watchtower after a dispute (LithiumSettler.sol 134); penalizeRevokedChannel is permissionless (LithiumRevoker.sol 33). The sender pays the gas of a reverted batch.
- Ruled out: ERC-1271: no isValidSignature selector in the runtime code; ECDSA.recover only (LithiumVerification.sol 95, 98, 206).
- Ruled out: fixed gas: the code calls ecrecover with all remaining gas (60015afa).
- Scan: found by Etherscan search term batchExecute; not on Sourcify; no card, triage entry or review row (tools/find.py).

### Questions

- Whether a party opening a dispute with a co-signed state counts as the signer already making a batch revert under #3463.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed as a candidate from the discovery scan of #3635.
