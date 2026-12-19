---
id: relayerproxyhub-2d20b01e-signed-shortcut-lost
format: 2
title: Connext proposers with real code lose this signed relay
status: confirmed
severity: INFORMATIONAL
justification: Proposers keep the direct propose call on the root manager; the relay is dormant and reopenable.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d20b01e5979309b50cf461689333ca14e6e876d'
  name: RelayerProxyHub
  code: verified
  code_url: https://etherscan.io/address/0x2d20b01e5979309b50cf461689333ca14e6e876d#code
  copies: 5
  family: 09555f443a989b4c282c1924026ce72b
  upgradeable: 'no'
  admin: '0xade09131c6f43fe22c2cbabb759636c43cfc181e'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have proposers whose accounts take real code call proposeAggregateRoot on the root manager directly instead
  of signing for this relay.
evidence_level: source
checks:
- id: recover
  source: '0x2d20b01e5979309b50cf461689333ca14e6e876d'
  file: contracts/core/connext/helpers/RelayerProxyHub.sol
  lines:
  - 622
  - 625
  has: address signer = payload.toEthSignedMessageHash().recover(_signature);
  says: the signer is recovered with ECDSA and must be an allowlisted proposer of the root manager
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: wrap
  source: '0x2d20b01e5979309b50cf461689333ca14e6e876d'
  file: contracts/core/connext/helpers/RelayerProxyHub.sol
  lines:
  - 505
  - 517
  has: rootManager.proposeAggregateRoot(_snapshotId, _aggregateRoot, _snapshotsRoots, _domains);
  says: after the signature check the hub proposes the root on the root manager itself
  for:
  - what
- id: rm
  call: '0x2d20b01e5979309b50cf461689333ca14e6e876d'
  fn: rootManager()(address)
  is: '0x0031d290B8526e2Eb6ac22111E5fF96EcA760258'
  says: the hub's root manager at the block
  for:
  - notes
- id: direct
  call: '0x0031d290b8526e2eb6ac22111e5ff96eca760258'
  fn: proposeAggregateRoot(uint256,bytes32,bytes32[],uint32[])()
  args:
  - '1'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  - []
  from: '0x2d20b01e5979309b50cf461689333ca14e6e876d'
  reverts_with: '0xdaab2bde0000000000000000000000002d20b01e5979309b50cf461689333ca14e6e876d'
  says: the root manager's proposeAggregateRoot checks the caller itself against the proposer allowlist, so a proposer
    can call it directly
  for:
  - action
  - justification
- id: notprop
  call: '0x0031d290b8526e2eb6ac22111e5ff96eca760258'
  fn: allowlistedProposers(address)(bool)
  args:
  - '0x2d20b01e5979309b50cf461689333ca14e6e876d'
  is: 'false'
  says: the root manager does not list this hub as a proposer at the block
  for:
  - justification
  - what
- id: slow
  call: '0x0031d290b8526e2eb6ac22111e5ff96eca760258'
  fn: optimisticMode()(bool)
  is: 'false'
  says: the root manager is in slow mode, where proposals are refused
  for:
  - justification
  - what
- id: rmowner
  call: '0x0031d290b8526e2eb6ac22111e5ff96eca760258'
  fn: owner()(address)
  is: '0xade09131C6f43fe22C2CbABb759636C43cFc181e'
  says: the root manager's owner, the same address that owns this hub
  for:
  - what
  - whose
- id: ownercode
  code: '0xade09131c6f43fe22c2cbabb759636c43cfc181e'
  is: empty
  says: the owner is a live key account
  for:
  - notes
- id: addprop
  selector: '0x0031d290b8526e2eb6ac22111e5ff96eca760258'
  fn: addProposer(address)
  says: the root manager has addProposer, which its owner uses to allowlist proposers
  for:
  - whose
- id: optim
  selector: '0x0031d290b8526e2eb6ac22111e5ff96eca760258'
  fn: activateOptimisticMode()
  says: the root manager's owner can switch optimistic mode back on
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2d20b01e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Connext RelayerProxyHub (verified): it relays an aggregate-root proposal signed by an allowlisted
    RootManager proposer, recovered by ECDSA with no ERC-1271; the hub stores no signer of its own (RelayerProxyHub.sol
    622-625). RootManager.proposeAggregateRoot takes the same proposal from the proposer as msg.sender, with no
    signature (call check at the block; the bundled RootManager source, lines 279-280 and 464-469, agrees). Moved
    rotate-signer-before-migrating LOW -> signed-shortcut-lost INFORMATIONAL PQ-19, liveness, per the lead''s relayer
    ruling on #874. Dormant: the hub is not a proposer and the RootManager is in slow mode, but the owner (a key
    account owning both) can turn them back on. Holds 0 ETH. The refuter agreed; caveat: the RootManager source
    read was the copy bundled with the hub''s source.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (RelayerProxyHub.sol:622-625) needs an allowlisted ECDSA signer; direct shows root manager checks msg.sender; relay dormant but owner can reopen (addProposer, activateOptimisticMode)"
  claims: "774d3e85a9733d9ca2de3081d56afb54cc701cd48c99a263fd3c0e1e5174c552"
related: []
---

## What happens

This hub relays an ECDSA-signed aggregate root to Connext's root manager, accepting it only if the signer is an allowlisted proposer there. At the block the root manager is in slow mode and does not list this hub as a proposer, so the relay is dormant; its owner can turn both back on.

## Evidence

- [_validateProposeSignature](https://etherscan.io/address/0x2d20b01e5979309b50cf461689333ca14e6e876d#code) recovers the signer and requires rootManager.allowlistedProposers(signer).

## Reviewer notes

### Mechanism

proposeAggregateRootOnRoot (relayers only) and proposeAggregateRootOnRootKeep3r (keepers) call _validateProposeSignature (RelayerProxyHub.sol 610-626): it hashes snapshotId, aggregateRoot, lastProposeAggregateRootAt and domain, recovers the signer with ECDSA and reverts unless rootManager.allowlistedProposers(signer). The hub then calls rootManager.proposeAggregateRoot itself, so the hub must also be an allowlisted proposer. Under EIP-8151 a proposer whose account has real code recovers nothing and the relay fails for it. The same proposer can call proposeAggregateRoot on the root manager (0x0031d290b8526e2eb6ac22111e5ff96eca760258) directly: that function checks msg.sender against the same allowlist. At block 26,438,999 the root manager has optimisticMode false and does not list this hub as a proposer, and lastProposeAggregateRootAt is 0 (the relay has never proposed). The root manager's owner (the same EOA as this hub's owner) can add the hub with addProposer and call activateOptimisticMode.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: closed for good: the root manager's owner 0xade09131c6f43fe22c2cbabb759636c43cfc181e has no code and can add the hub as a proposer and switch optimistic mode on, so the path can be reopened.
- Ruled out: an ERC-1271 path for proposers with code: _validateProposeSignature has none (lines 610-626).
- Ruled out: funds at stake: the hub holds 0 ETH at the block; it pays relayers from its own balance or Keep3r credits, not the proposer's funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
