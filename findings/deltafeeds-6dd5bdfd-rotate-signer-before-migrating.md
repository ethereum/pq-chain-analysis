---
id: deltafeeds-6dd5bdfd-rotate-signer-before-migrating
format: 2
title: Empty Multidata price feed freezes for good if its owner key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner account takes real code; the owner can install a new key with changeOwner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  name: DeltaFeeds
  project: multidata
  code: bytecode
  code_url: https://etherscan.io/address/0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62#code
  copies: 2
  family: '59bd4ca37ab9b926fbf0ed3a668e6539'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Install a new owner key with changeOwner, signed by the current key through privilegedCall, before the owner
  account takes real code.
evidence_level: bytecode
checks:
- id: upd
  source: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  file: contracts/DeltaFeeds.sol
  lines:
  - 256
  - 268
  has: checkMessageSignature(keccak256(abi.encode(
  says: update() checks a signature over the epoch ids, metric ids, prices and deltas
  for:
  - evidence-1
  - what
- id: needmet
  source: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  file: contracts/DeltaFeeds.sol
  line: 157
  has: 'require(0 != metricsCount, "MultidataFeeds: NO_METRICS");'
  says: update() requires at least one metric
  for:
  - what
- id: addm
  source: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  file: contracts/DeltaFeeds.sol
  lines:
  - 114
  - 118
  has: selfCall
  says: addMetrics accepts only calls from the contract itself
  for:
  - evidence-1
  - what
- id: privcall
  source: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  file: contracts/MultipartyCommons.sol
  lines:
  - 63
  - 71
  has: address(this).call(privilegedCallData)
  says: privilegedCall checks the signature of the call data, then calls the contract itself with it
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  file: contracts/MultipartyCommons.sol
  line: 85
  has: return ECDSA.recover(generateMessageHash(hashStruct), v, r, s) == mpOwner();
  says: the signature is recovered with ECDSA and must come from the stored owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 79
  - 80
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: ECDSA.recover calls ecrecover with all remaining gas and reverts when it returns nothing
  for:
  - what
- id: selfcall
  source: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  file: contracts/MultipartyCommons.sol
  line: 17
  has: 'require(msg.sender == address(this), "MP: NO_ACCESS");'
  says: functions marked selfCall accept only calls from the contract itself
  for:
  - evidence-1
  - what
- id: change
  source: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  file: contracts/NonProxiedOwnerMultipartyCommons.sol
  lines:
  - 29
  - 53
  has: mpOwner_ = newOwner;
  says: changeOwner, a selfCall function, replaces the owner, the quorum and the participants
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  fn: mpOwner()(address)
  is: '0x77708f4e94c79e3aa130bedfbe0492b7d61e0ddb'
  says: the stored owner key whose signature the contract accepts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: quorum
  storage: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the quorum is 1
  for:
  - evidence-2
- id: plen
  storage: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the participant list holds 1 address
  for:
  - evidence-2
- id: part0
  storage: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  slot: '0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b'
  is: '0x00000000000000000000000077708f4e94c79e3aa130bedfbe0492b7d61e0ddb'
  says: the only participant is the owner's address
  for:
  - evidence-2
- id: nmet
  call: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  fn: getMetricsCount()(uint256)
  is: '0'
  says: the feed lists no metrics
  for:
  - what
- id: epoch
  call: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  fn: getStatus()(uint32)
  is: '0'
  says: the epoch of the last update is zero
  for:
  - what
- id: deleg
  code: '0x77708f4e94c79e3aa130bedfbe0492b7d61e0ddb'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x77708f4e94c79e3aa130bedfbe0492b7d61e0ddb'
  is: 27
  says: the owner's account has sent 27 transactions
  for:
  - notes
- id: noup
  selector: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - what
- id: noup2
  selector: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - what
- id: team
  source: '0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62'
  file: contracts/MultipartyCommons.sol
  line: 48
  has: keccak256(bytes("Multidata.Multiparty.Protocol")),
  says: the signing domain names the Multidata multiparty protocol
  for:
  - project
- id: name
  source: "0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62"
  file: contracts/DeltaFeeds.sol
  line: 15
  has: "contract DeltaFeeds is ICoreMultidataFeedsReader,"
  says: "the contract's name in its source"
  for: [name]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6dd5bdfd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DeltaFeeds 0x6dd5bdfd (Multidata, verified, not upgradeable). update() and privilegedCall use
    ECDSA.recover and require the result to equal mpOwner(); there is no ERC-1271 path. addMetrics, updateMetrics
    and changeOwner accept only the contract''s own call, which privilegedCall makes. At block 26438999: mpOwner
    is 0x7770...0ddb, which has an EIP-7702 delegation to 0x63c0c19a and nonce 27; quorum is 1 and the owner is
    the only participant. getMetricsCount is 0 and the status epoch is 0, so the feed has no metrics and serves
    no prices. It is dormant: the owner can start it by signing addMetrics. The contract holds 0 ETH. If the owner
    account takes real code, nothing can update or change the contract again. Rated INFORMATIONAL PQ-17 (liveness);
    the owner should rotate with changeOwner before migrating. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms owner-only ECDSA and self-call-only key rotation; pinned reads establish a delegated live owner and zero metrics, so the dormant feed needs rotation before migration."
  claims: "85aeff8702b17242510ebdb138a7bc0cd046588049d7bd571c311f36a84b02fb"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: only the owner key (EIP-7702, nonce 27) signs update and privilegedCall, so users can't make it vouch (unfixed fits); copies 2 is real (0x7f55ee2a, same code and deployer)."
  claims: "79e7d56795aa809c90841123d31b460ad798d71105f5586292dc9640f5c54936"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contracts/DeltaFeeds.sol line 15 at the card's own address reads `contract DeltaFeeds is ICoreMultidataFeedsReader, ...` (Routescan; Etherscan names it DeltaFeeds too); tool name check passes."
  claims: "8cac4a62db04b76be9c7ae99d5a64da06df675c456d9c2513a880323d82efc0b"
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Name DeltaFeeds: contracts/DeltaFeeds.sol line 15 at the card's address; Etherscan names it DeltaFeeds (Similar Match of 0x7f55ee2a, same code hash 0x48ecbed2); every check passes"
  claims: "8cac4a62db04b76be9c7ae99d5a64da06df675c456d9c2513a880323d82efc0b"
related: []
---

## What happens

This price feed takes updates and settings changes only when its stored owner key signs them with ECDSA. It lists no metrics at the block; the owner can start it by signing new ones. If that account takes real code first, nothing can change it again; an EIP-7702 delegation keeps working.

## Evidence

- [update and privilegedCall](https://etherscan.io/address/0x6dd5bdfd7684cf365d3d858be98b08f799d8ae62#code) check the owner's ECDSA signature; addMetrics and changeOwner take only the contract's own call.
- The [owner](https://etherscan.io/address/0x77708f4e94c79e3aa130bedfbe0492b7d61e0ddb) is the only participant, quorum one; it holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

update() calls checkUpdateAccess, which hashes the epoch ids, metric ids, prices and deltas under the contract's EIP-712 domain and requires ECDSA.recover of the signature to equal mpOwner(). privilegedCall does the same for arbitrary call data and then calls the contract itself; addMetrics, updateMetrics and changeOwner accept only that self-call, guarded by a deadline and an unused salt. ECDSA.recover calls ecrecover with all remaining gas and reverts on a zero result, so once the owner account holds real code every update and every privileged call reverts, and changeOwner can no longer be reached. The contract has no upgrade function. At the block mpOwner() is 0x7770...0ddb, the quorum is 1 and the only participant is that address, which holds an EIP-7702 delegation and has sent 27 transactions. getMetricsCount() is 0 and the status epoch is 0; update() requires at least one metric, so the feed serves no prices until the owner signs addMetrics.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the recovered address is compared directly with mpOwner() (MultipartyCommons.sol line 85).
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol line 79); the dossier lists no replay.
- Ruled out: a direct path: addMetrics, updateMetrics and changeOwner require the contract itself as caller (MultipartyCommons.sol line 17); privilegedCall is the only call the contract makes to itself (line 67).
- Ruled out: a closed path: the owner key is set and live (EIP-7702 delegation, 27 transactions), so it can still add metrics and start the feed.
- Ruled out: an upgrade path: no upgradeTo or upgradeToAndCall selector in the code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read under the census's ruling on #6162 (8156439433): unfixed third-party: users submit the owner's signatures and only signatures of that key replace it; nothing shows that only the owner or its operator sends the update. Code set to bytecode: the explorer shows a Similar Match only.
- 2027-01-01: contract.name filled in from the source of the contract with the same code (#7253).
