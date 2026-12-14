---
id: eigendafactregistry-a21b97f3-operator-bls-bn254
format: 2
title: "EigenDA fact registry proves blobs on BN254 quorum records quantum can forge"
status: confirmed
severity: LOW
justification: "A forged fact moves nothing: its one known reader acts only through its operator, and also trusts unchecked registries."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa21b97f3de1154246ca352866b5f490fbe64effa"
  name: "EigenDAFactRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa21b97f3de1154246ca352866b5f490fbe64effa#code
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
impact: liveness
action: "Verify a post-quantum aggregate certificate instead of the BN254 quorum check, through an upgrade or a new deployment."
evidence_level: source
checks:
- id: entry
  source: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  file: src/facts/da/EigenDAFactRegistry.sol
  line: 26
  has: ) external {
  says: verifyBlobs has no modifier
  for:
  - what
  - evidence-1
- id: record
  source: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  file: src/facts/da/EigenDAFactRegistry.sol
  line: 44
  has: _registeredFact[fact] = T.FactState.FINALIZED_PROVED;
  says: it registers the fact as proved
  for:
  - what
  - evidence-1
- id: batch
  source: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  file: src/dep/eigenda/EigenDARollupUtils.sol
  line: 69
  has: eigenDAServiceManager.batchIdToBatchMetadataHash(blobVerificationProof.batchId)
  says: each blob must match the batch the ServiceManager stored
  for:
  - what
  - evidence-1
- id: fixed
  source: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  file: src/facts/da/EigenDAFactRegistry.sol
  line: 11
  has: address public immutable EIGENDA_SERVICE_MANAGER;
  says: the ServiceManager is immutable
  for:
  - evidence-2
  - justification
  - action
- id: sm
  call: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  fn: EIGENDA_SERVICE_MANAGER()(address)
  is: '0x870679e138bcdf293b7ff14dd44b70fc97e12fc0'
  says: it reads EigenDA's ServiceManager 0x870679e1
  for:
  - what
  - evidence-2
- id: reader-allows
  call: '0x42d0227d4fdc7712668cfb6b7be892013888d61d'
  fn: getAllowedDAFactRegistry(uint256)(address)
  args:
  - 0
  is: '0xa21b97f3de1154246ca352866b5f490fbe64effa'
  says: the Nord bridge 0x42d0227d allows this registry as a DA fact registry
  for:
  - what
  - evidence-3
  - notes
- id: reader-reads
  source: '0x0171e6963a2449c4eff903927ae05e8a4b9a30d9'
  file: src/bridge/facets/NordOperatorFacet.sol
  line: 39
  has: if (!NordFactLib.isFinalizedFact(daFactRegistry, updateFacts.daFact)) {
  says: submitStateUpdate reverts unless the DA fact is finalized in the registry it names
  for:
  - what
  - notes
- id: reader-facet
  call: '0x42d0227d4fdc7712668cfb6b7be892013888d61d'
  fn: getFacet(bytes4)(address)
  args:
  - '0xdd163810'
  is: '0x0171e6963a2449c4eff903927ae05e8a4b9a30d9'
  says: the bridge routes submitStateUpdate (0xdd163810) to NordOperatorFacet 0x0171e696
  for:
  - what
  - notes
- id: reader-operator
  source: '0x0171e6963a2449c4eff903927ae05e8a4b9a30d9'
  file: src/bridge/facets/NordOperatorFacet.sol
  line: 35
  has: onlyOperator
  says: only an operator may submit a state update
  for:
  - justification
  - notes
- id: operator
  call: '0x42d0227d4fdc7712668cfb6b7be892013888d61d'
  fn: getOperator(uint256)(address)
  args:
  - 0
  is: '0xcf267701c047db88a7a6382582a390bacf1a978b'
  says: the bridge's operator is 0xcf267701
  for:
  - justification
  - notes
- id: operator-count
  call: '0x42d0227d4fdc7712668cfb6b7be892013888d61d'
  fn: getOperatorCount()(uint256)
  is: 1
  says: and it is the only one
  for:
  - justification
  - notes
- id: owner
  call: '0x42d0227d4fdc7712668cfb6b7be892013888d61d'
  fn: getOwner(uint256)(address)
  args:
  - 0
  is: '0xcf267701c047db88a7a6382582a390bacf1a978b'
  says: the same address is the bridge's owner
  for:
  - notes
- id: reader-finalized
  source: '0x0171e6963a2449c4eff903927ae05e8a4b9a30d9'
  file: src/bridge/facets/NordOperatorFacet.sol
  line: 83
  has: if (!NordFactLib.isFinalizedStateFact(stateFactRegistry, pendingFacts)) revert E.InvalidStateTransition();
  says: updateState applies a state update only once the state registry finalized it
  for:
  - justification
  - notes
- id: reader-mock
  call: '0x42d0227d4fdc7712668cfb6b7be892013888d61d'
  fn: getAllowedDAFactRegistry(uint256)(address)
  args:
  - 1
  is: '0x6712ccb2683b30185e24424bcfddc64b02e1f2fa'
  says: the bridge also allows 0x6712ccb2
  for:
  - justification
  - evidence-3
  - notes
- id: mock-unchecked
  source: '0x6712ccb2683b30185e24424bcfddc64b02e1f2fa'
  file: test/mocks/MockEigenDAFactRegistry.sol
  line: 39
  has: _registeredFact[sha256(commitmentData)] = T.FactState.FINALIZED_PROVED;
  says: 0x6712ccb2, verified as MockEigenDAFactRegistry, marks a fact proved without checking the blobs
  for:
  - justification
  - evidence-3
  - notes
- id: reader-tx
  tx: '0x4dd1e31f802fef94697abf9f7aa6d98fcb8e2ef9ee23b5d8c2b6ac67ace0dfb6'
  to: '0x42d0227d4fdc7712668cfb6b7be892013888d61d'
  ok: true
  says: a state update to the bridge in block 21,080,537 succeeded
  for:
  - notes
- id: reader-last
  tx: '0x1c385db0b9c0a76f9af07933cb07bba1644bea8757e159bce965cf2bff22ee0e'
  to: '0x42d0227d4fdc7712668cfb6b7be892013888d61d'
  ok: true
  says: the bridge's last successful state update, in block 21,201,346
  for:
  - notes
- id: operator-idle
  nonce: '0xcf267701c047db88a7a6382582a390bacf1a978b'
  is: 644
  says: the operator's transaction count at the block, reached by block 21,201,376
  for:
  - notes
- id: operator-idle-then
  nonce: '0xcf267701c047db88a7a6382582a390bacf1a978b'
  at: 21201376
  is: 644
  says: the operator had sent all 644 of its transactions by block 21,201,376
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2645f-2401-722b-a029-592ec40ef8ff, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyBlobs checks blobs against the ServiceManager's batch (EigenDARollupUtils.sol 69) and marks them proved (44); the Nord bridge allows it, its operator-only facet reads it, and it also allows a mock"
  claims: "e4bf1dbc124c1f5be908cb0b51452a2ee43e2e7105deb4a84043d0d3c450174e"
related: []
---

## What happens

Anyone can call verifyBlobs here: it checks each blob against the batch EigenDA's ServiceManager stored after its BN254 BLS quorum check, then registers the blobs' commitment as proved. Forged operator keys get blobs registered for data nobody holds. Layer N's Nord bridge reads these facts.

## Evidence

- [verifyBlobs](https://etherscan.io/address/0xa21b97f3de1154246ca352866b5f490fbe64effa#code) checks each blob against the ServiceManager's stored batch and marks the fact proved.
- Its [ServiceManager](https://etherscan.io/address/0x870679e138bcdf293b7ff14dd44b70fc97e12fc0#code) is fixed in this contract.
- The [Nord bridge](https://etherscan.io/address/0x42d0227d4fdc7712668cfb6b7be892013888d61d#readProxyContract) allows it, and also a [registry](https://etherscan.io/address/0x6712ccb2683b30185e24424bcfddc64b02e1f2fa#code) that checks nothing.

## Reviewer notes

### Mechanism

verifyBlobs (EigenDAFactRegistry.sol lines 23-45) checks each blob with EigenDARollupUtils.verifyBlob, which compares it with batchIdToBatchMetadataHash of the ServiceManager (EigenDARollupUtils.sol line 69), and stores the sha256 of their commitments as FINALIZED_PROVED (line 44). The ServiceManager stores a batch only after its BN254 quorum check, which is its own card. The reader: the Nord bridge 0x42d0227d (a MultiFacetProxy) routes submitStateUpdate to NordOperatorFacet 0x0171e696, which takes only its operator's call (line 35), reverts unless the DA fact is finalized in an allowed registry the caller names (line 39), and then proposes the state update to its SP1 state registry 0x00a23ca9 (line 52); updateState, also for the operator only (line 63), applies it only once that registry finalized it (line 83).

### Checks

- Path state: open (no modifier), idle. XATU (blocks 21,080,000 to 21,080,999): the bridge's operator calls verifyBlobs here, and the bridge reads getFactState here in its state updates. The operator sent its last transaction in block 21,201,376; the bridge's last state updates (blocks 21,201,346 and 21,201,376) read 0xd46995cf instead (XATU).
- What the reader trusts at block 26,590,000: DA registries this one, 0x6712ccb2 and 0x76800994 (verified as MockEigenDAFactRegistry: no check) and 0xd46995cf (OptimisticEigenDAFactRegistry); state registry 0x00a23ca9; owner and operator 0xcf267701.
- What the reader holds: no ETH; of the four unpriced tokens it lists (named USDC, ETH, BTC, WIF, not those tokens' addresses), nearly all the supply (balanceOf and totalSupply over decimals, not checks).
- Rating: LOW (rubric, step 1): nothing can be taken through this check. The bridge acts on a fact only in its operator's call and applies an update only after its state registry finalizes it, and it already accepts facts from registries that check nothing. The registry cannot change; the bridge's owner can revoke it.
- The bridge and its other registries have no card.
- Nothing here can be changed.
- eth_getCode at block 26,590,000: 5,910 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0xa21b97f3de1154246ca352866b5f490fbe64effa: verified, name EigenDAFactRegistry
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-11: second reading on #1693: stays a candidate; a check cannot settle its question.
- 2026-12-11: checked on #1840: re-rated from MEDIUM to LOW (step 1: nothing can be taken through the check) and confirmed. Its reader found: the Nord bridge, which acts on a fact only through its operator and also allows two registries that check nothing.
