---
id: lithium-697a7057-batch-signer-code
format: 2
title: "Lithium channel parties lose the latest state if the other takes real code"
status: confirmed
severity: CRITICAL
justification: "No upgrade or admin; a party that kept a co-signed state loses it to an older one the other party settles."
category: voided-by-migration
pattern: PQ-15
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
impact: funds-loss
action: "Close open channels and move to a channel contract that can check a party's signature another way."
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
- id: recover-both
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumVerification.sol
  lines: [95, 100]
  has: 'if (ECDSA.recover(ethSignedHash, signedAssetState.aliceSignature) != alice) { revert InvalidAliceSignature(); } if (ECDSA.recover(ethSignedHash, signedAssetState.bobSignature) != bob) { revert InvalidBobSignature(); }'
  says: "every channel state must carry both parties' signatures, each recovered with ECDSA; a failed recovery reverts"
  for: [what, evidence-1, justification]
- id: settle-loop
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumSettler.sol
  lines: [80, 83]
  has: 'for (uint256 i = 0; i < length;) { SignedAssetState calldata signedAssetState = signedAssetStates[i]; LithiumVerification.verifyAssetChannelStateSignaturesCalldata(channelConfig, signedAssetState);'
  says: "unilateral settlement checks both signatures of each submitted state"
  for: [what, evidence-1]
- id: settle-sender
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumSettler.sol
  lines: [134, 136]
  has: 'if (dispute.disputeDeadline == 0 && msg.sender != channelConfig.alice && msg.sender != channelConfig.bob) { revert InvalidSender(); }'
  says: "a party opens a dispute itself, in its own transaction"
  for: [what, justification, notes]
- id: higher-nonce
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumSettler.sol
  line: 140
  has: 'if (nonce < dispute.nonce || nonce <= assetState.onchainNonce) revert InvalidNonce();'
  says: "an open dispute is answered only with a state of a higher nonce, which again needs both signatures"
  for: [what, notes]
- id: confirm-pays
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumSettler.sol
  lines: [499, 504]
  has: 'if (block.timestamp < dispute.disputeDeadline) revert DisputePeriodNotPassed(); } } uint256 aliceAmount = dispute.balances.alice; uint256 bobAmount = dispute.balances.bob;'
  says: "after the dispute deadline the channel pays the balances of the disputed state"
  for: [what, evidence-2, justification]
- id: revoke-signer
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumVerification.sol
  lines: [206, 208]
  has: 'revoker = ECDSA.recover(ethSignedHash, signedRevocation.revokerSignature); if (revoker != alice && revoker != bob) { revert InvalidRevokerSignature();'
  says: "a penalty needs the revocation signed by the party that settled a revoked state, recovered with ECDSA"
  for: [what, evidence-2, justification, notes]
- id: revoke-disputer
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumRevoker.sol
  line: 186
  has: 'if (dispute.disputerIsAlice != (revoker == alice)) revert InvalidAssetState();'
  says: "the revocation must be signed by the party that opened the dispute"
  for: [notes]
- id: revoke-victim
  source: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  file: src/libraries/LithiumRevoker.sol
  line: 208
  has: 'address victim = (revoker == alice) ? bob : alice;'
  says: "a penalty gives the channel's funds to the party that did not revoke"
  for: [evidence-2, notes]
- id: no-1271
  selector: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the runtime code has no ERC-1271 entry point"
  for: [evidence-3, notes, action]
- id: no-upgrade
  selector: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgrade function"
  for: [justification, notes]
- id: no-owner
  selector: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  fn: "owner()"
  absent: true
  says: "the code has no owner"
  for: [justification, notes]
- id: no-pause
  selector: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  fn: "paused()"
  absent: true
  says: "the code has no pause switch"
  for: [notes]
- id: no-proxy
  storage: "0x697a7057a0c6d1043ec9abbfabddc62146d15223"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty: not a proxy"
  for: [notes, upgradeable, justification]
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
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a disputer vouches for its own old state (LithiumSettler.sol:134) while every answer needs its signature again (LithiumVerification.sol:95-100, 206-208): PQ-15"
  claims: "b16b7a9e2d4a577a20acba5d2c97b0a1e12e7983614777ae41850b7187096d6f"
related: []
---

## What happens

Lithium is a payment channel. Each party keeps the latest state both signed and acts on it off chain. If one party's account takes real code, it can settle an older state with its own signature, while every answer needs that party's signature, so the other party loses the difference.

## Evidence

- The [verified source](https://etherscan.io/address/0x697a7057a0c6d1043ec9abbfabddc62146d15223#code) recovers both parties' signatures with ECDSA for every state a dispute opens or answers with.
- After the deadline the [channel](https://etherscan.io/address/0x697a7057a0c6d1043ec9abbfabddc62146d15223#code) pays the disputed state; a penalty needs the disputer's own revocation signature.
- The runtime code has no isValidSignature selector, so a party whose account has real code is never asked through ERC-1271 ([code](https://etherscan.io/address/0x697a7057a0c6d1043ec9abbfabddc62146d15223#code)).

## Reviewer notes

### Mechanism

A channel between alice and bob moves off chain by states both sign. `unilateralSettleChannel` (Lithium.sol 56-62) opens a dispute; before one opens, only a party may call it (LithiumSettler.sol 134), so the party sends that transaction itself. Each state's two signatures are recovered with `ECDSA.recover` and compared with alice and bob (LithiumVerification.sol 95-100). The other party answers within the dispute period in one of two ways: a state of a higher nonce (LithiumSettler.sol 140), which again needs both signatures, or `penalizeRevokedChannel` with the revocation the disputer signed when it moved on (LithiumVerification.sol 206-208; LithiumRevoker.sol 186), which gives the funds to the other party (208). After the deadline the channel pays the disputed balances (LithiumSettler.sol 499-504).

Under EIP-8151 `ecrecover` returns no address for an account with real code. Under the amended text that account's code can vouch for one signature, in a transaction where its code runs first. A party that takes real code can therefore open a dispute with an older state, vouching for its own signature in its own transaction; the other party's signature on that state recovers as before. Every answer needs the disputer's signature again (on the newer state, or on its revocation), and the disputer does not vouch for it, so the answer reverts and the older balances are paid. The party that relied on the newer state, or on the revocation, loses: this is a signature relied on and checked later on chain (PQ-15), not covered by the amended text, because only the disputer's own code can vouch and it gains when the check fails.

There is no ERC-1271 path (no isValidSignature selector), no owner, no upgrade function and no proxy, so nothing can change the check. Nothing pauses or ends it either (no paused selector): the dispute path is live at the block for any channel opened on it.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Ruled out: an update path: the EIP-1967 implementation slot is empty, and the code has no owner() or upgradeToAndCall selector.
- Who sends: the disputer opens the dispute itself (LithiumSettler.sol 134); the answer is sent by the other party or a watchtower (permissionless after a dispute opens).
- Ruled out: ERC-1271: no isValidSignature selector; ECDSA.recover only (LithiumVerification.sol 95, 98, 206).
- Ruled out: a migration notice: the disputer cannot take back a newer co-signed state without migrating; a dispute with an older state is answered by the newer state or punished by the disputer's revocation (LithiumRevoker.sol 186, 208).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed as a candidate from the discovery scan of #3635 (PQ-16, INFORMATIONAL).
- 2026-12-19: re-filed as PQ-15, CRITICAL, on reading who sends the dispute and who must sign its answers (#3700, the lead's ruling).
