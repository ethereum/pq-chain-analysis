---
id: relayerproxyhub-b4f8d176-signed-shortcut-lost
format: 2
title: Connext's live RelayerProxyHub drops a proposer whose account takes code
status: confirmed
severity: INFORMATIONAL
justification: A proposer loses only the signed relay, and only by taking real code; the direct propose call still works.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-14
block: 26625000
contract:
  address: "0xb4f8d176466f5f544bad53737bffaaea17185c05"
  name: "RelayerProxyHub"
  project: connext
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb4f8d176466f5f544bad53737bffaaea17185c05#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf2964cccb7cda9e808aabe8db0dddaf7890dd378"
value:
  usd: 1201
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the proposer whose account takes real code call proposeAggregateRoot on the root manager directly instead of signing for this relay.
evidence_level: source
sources:
- who: "skylenet:T-01a27399-d175-7420-a919-e9c7e7633acb"
  date: 2026-12-14
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateProposeSignature recovers by ECDSA with no ERC-1271 path; the hub is an allowlisted proposer in optimistic mode, and proposeAggregateRoot takes the same proposer directly"
  claims: "ccef23e718a6781e622294c78ea8a0e00a0e179679ab369f43f81f1d4a3b8c49"
related:
- relayerproxyhub-2d20b01e-signed-shortcut-lost
checks:
- id: recover
  source: "0xb4f8d176466f5f544bad53737bffaaea17185c05"
  file: contracts/core/connext/helpers/RelayerProxyHub.sol
  lines:
  - 621
  - 625
  has: address signer = payload.toEthSignedMessageHash().recover(_signature);
  says: the relay recovers the signer with ECDSA and requires an allowlisted proposer
  for:
  - what
  - evidence-1
  - justification
- id: no-1271
  bytecode: "0xb4f8d176466f5f544bad53737bffaaea17185c05"
  has: "1626ba7e"
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so no account is asked
  for:
  - evidence-1
  - justification
- id: wrap
  source: "0xb4f8d176466f5f544bad53737bffaaea17185c05"
  file: contracts/core/connext/helpers/RelayerProxyHub.sol
  line: 516
  has: rootManager.proposeAggregateRoot(_snapshotId, _aggregateRoot, _snapshotsRoots, _domains);
  says: after the signature check the hub proposes the root on the root manager itself
  for:
  - what
- id: rm
  call: "0xb4f8d176466f5f544bad53737bffaaea17185c05"
  fn: rootManager()(address)
  is: "0x523ab7424ad126809b1d7a134eb6e0ee414c9b3a"
  says: the hub's root manager at the block
  for:
  - notes
  - evidence-2
- id: proposer
  call: "0x523ab7424ad126809b1d7a134eb6e0ee414c9b3a"
  fn: allowlistedProposers(address)(bool)
  args:
  - "0xb4f8d176466f5f544bad53737bffaaea17185c05"
  is: true
  says: the root manager lists this hub as a proposer, so the relay can land
  for:
  - what
  - evidence-2
- id: optimistic
  call: "0x523ab7424ad126809b1d7a134eb6e0ee414c9b3a"
  fn: optimisticMode()(bool)
  is: true
  says: the root manager is in optimistic mode, where the relay's proposals are taken
  for:
  - evidence-2
  - what
- id: last
  call: "0xb4f8d176466f5f544bad53737bffaaea17185c05"
  fn: lastProposeAggregateRootAt()(uint256)
  is: 1756676591
  says: the hub has proposed before, at that timestamp
  for:
  - notes
  - evidence-3
- id: relay-fee
  source: "0xb4f8d176466f5f544bad53737bffaaea17185c05"
  file: contracts/core/connext/helpers/RelayerProxy.sol
  line: 487
  has: Address.sendValue(payable(msg.sender), _fee);
  says: the hub pays relayer fees from its own ETH, so the ETH it holds is spent on relaying
  for:
  - evidence-3
  - whose
- id: direct
  source: "0x523ab7424ad126809b1d7a134eb6e0ee414c9b3a"
  file: contracts/messaging/RootManager.sol
  line: 280
  has: if (!allowlistedProposers[msg.sender]) revert RootManager_onlyProposer__NotWhitelistedProposer(msg.sender);
  says: the root manager's proposeAggregateRoot checks the caller itself against the same allowlist
  for:
  - action
  - justification
- id: connext-deployments
  ref: https://github.com/connext/monorepo/blob/7758e62037bba281b8844c37831bde0b838edd36/packages/deployments/contracts/deployments.json#L51825
  says: Connext's mainnet deployment record at that commit lists this address as its RelayerProxyHub
  for:
  - project
- id: withdraw
  source: "0xb4f8d176466f5f544bad53737bffaaea17185c05"
  file: contracts/core/connext/helpers/RelayerProxy.sol
  line: 362
  has: function withdraw(address _token) external onlyOwner nonReentrant {
  says: the owner withdraws the hub's whole ETH balance, so the ETH it holds for relaying is the operator's
  for:
  - whose
---

## What happens

This hub relays an ECDSA-signed aggregate root to Connext's root manager and accepts it only from a signer the root manager lists as a proposer. That proposer can call proposeAggregateRoot itself. Once its account takes real code its signature stops recovering here; only the direct call remains.

## Evidence

- [_validateProposeSignature](https://etherscan.io/address/0xb4f8d176466f5f544bad53737bffaaea17185c05#code) recovers the signer with ECDSA and requires rootManager.allowlistedProposers(signer); the code has no ERC-1271 path.
- The [root manager](https://etherscan.io/address/0x523ab7424ad126809b1d7a134eb6e0ee414c9b3a#code) is in optimistic mode and lists this hub as a proposer, so the relay is live.
- The [hub](https://etherscan.io/address/0xb4f8d176466f5f544bad53737bffaaea17185c05#code) holds 0.81 ETH, which it spends on relaying, and has proposed before.

## Reviewer notes

### Mechanism

`proposeAggregateRootOnRoot` (relayers) and `proposeAggregateRootOnRootKeep3r` (keepers) call `_validateProposeSignature` (RelayerProxyHub.sol 610-626): it hashes snapshotId, aggregateRoot, lastProposeAggregateRootAt and domain, recovers the signer with ECDSA (line 622) and reverts unless `rootManager.allowlistedProposers(signer)` (line 623). The hub then calls `rootManager.proposeAggregateRoot` itself (line 516), so the hub must also be allowlisted, and it is. The signer is an allowlisted proposer too, and `RootManager.proposeAggregateRoot` checks `msg.sender` against the same allowlist (RootManager.sol 279-281), so the same proposer can propose directly with no signature. Under EIP-8151 the recovery returns no address once the signer's account has real code, so the signed relay stops for it and the direct call stays.

### Checks

- Every read is at block 26,625,000.
- The address runs the same code as the carded copy 0x2d20b01e (same runtime code hash); its verified source is contracts/core/connext/helpers/RelayerProxyHub.sol at the lines above.
- `rootManager()` is 0x523ab742…, `allowlistedProposers(hub)` is true, `optimisticMode()` is true, `paused()` on the root manager is false, and `lastProposeAggregateRootAt()` is 1756676591 (2025-08-31).
- The code holds no `1626ba7e` selector, so a proposer with code is never asked whether it signed.
- Ruled out: dormant like the carded copy. This hub is a listed proposer and the root manager is in optimistic mode, so the relay can land today.
- Ruled out: funds of the proposer at stake. The hub's 0.81 ETH is its own relaying balance, not the proposer's.

### History

- 2026-12-14: filed at block 26,625,000; the same code as the carded copy 0x2d20b01e, whose checks this entry re-runs at this address.
- 2026-12-14: confirmed for #2585: whose backed by the owner's withdraw and the relayer-fee payment; project by Connext's deployment record.
