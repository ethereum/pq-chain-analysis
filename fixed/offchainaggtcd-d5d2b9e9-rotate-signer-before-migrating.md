---
id: offchainaggtcd-d5d2b9e9-rotate-signer-before-migrating
format: 2
title: Band data-source keys must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A data source whose key moves to real code stops counting; its owner can register a replacement key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  name: OffchainAggTCD
  code: verified
  code_url: https://etherscan.io/address/0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 12975
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have each data source's owner register a new key's address and unstake the old one before the old key's
  account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  file: OffchainAggTCD.sol
  line: 1701
  has: address recovered = ecrecover(message, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover and the account is never asked
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  file: OffchainAggTCD.sol
  line: 1704
  has: if (activeList[recovered] != NOT_FOUND) {
  says: a signature counts only if the recovered address is in the active list
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  file: OffchainAggTCD.sol
  line: 1708
  has: require(validSignatures.mul(3) > activeCount.mul(2));
  says: valid signatures must exceed two thirds of the active count
  for:
  - evidence-2
  - what
- id: register
  source: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  file: OffchainAggTCD.sol
  lines:
  - 1443
  - 1447
  has: function register(address dataSource,
  says: register enters a new data-source address for a caller who locks at least the minimum stake
  for:
  - action
  - justification
- id: drop
  source: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  file: OffchainAggTCD.sol
  line: 1476
  has: _removeDataSource(dataSource, prevDataSource);
  says: unstake first removes the data source from its list
  for:
  - action
  - justification
- id: readd
  source: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  file: OffchainAggTCD.sol
  line: 1507
  has: if (getStake(dataSource, provider.owner) >= params.get(prefix, "min_provider_stake")) {
  says: the source is added back only if its owner still holds the minimum stake
  for:
  - action
- id: active
  call: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  fn: activeCount()(uint256)
  is: '5'
  says: five data sources are active at the block
  for:
  - what
- id: receipts-12m
  storage: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  slot: '0xa'
  is: '0x00000000000000000000000000000000000000000000000000000000000001f1'
  at: 12000000
  says: the withdraw-receipt count was 497 at block 12,000,000
  for:
  - what
- id: receipts-now
  storage: '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  slot: '0xa'
  is: '0x00000000000000000000000000000000000000000000000000000000000001f1'
  says: 'the same count at the pinned block: no stake withdrawal since'
  for:
  - what
- id: balance-16m
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  is: '7190000000000000000'
  at: 16000000
  says: the contract held 7.19 ETH at block 16,000,000
  for:
  - what
- id: balance-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607'
  is: '7190000000000000000'
  says: 'the same balance at the pinned block: no fee in or out'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d5d2b9e9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what happens: the card says nothing about the contract being idle: no report since the study''s
    last recovery at block 9,893,859, stake registry unchanged since block 12,000,000 and fee balance unchanged
    since block 16,000,000, 0 transactions in 90 days. It must state that it is dormant (with the checks) and that
    the owners could restart it, as the rules ask of a dormant contract (the card was edited after this answer)'
- who: reader-27, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Band data-source aggregator (verified): reports need over two thirds of the active data sources to
    sign with ECDSA, recovered without asking the account; five sources active; a source owner replaces a key with
    register plus unstake. The refuter objected that the card did not say the contract is idle: I added a What-happens
    sentence with its checks (receipt count unchanged since block 12,000,000, balance since block 16,000,000). INFORMATIONAL
    PQ-17.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all source checks ok: report recovers with ecrecover (1701), counts only active signers, quorum >2/3; register/unstake rotate keys"
  claims: "a414b73c39742569c8897314f86d9082be40e615e295557b4da44cd4811fa462"
related: []
---

## What happens

Band's aggregator accepts a report when over two thirds of its active data sources sign it. It never asks the account: a source whose key moves to real code stops counting; an EIP-7702 delegation works. Five sources are active. Its receipts and balance are unchanged since blocks 12M and 16M.

## Evidence

- [report](https://etherscan.io/address/0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607#code) recovers each signature with ecrecover and counts it only if the signer is in the active list.
- [report](https://etherscan.io/address/0xd5d2b9e9bcd172d5fc8521afd2c98dd239f5b607#code) then requires valid signatures to exceed two thirds of the active sources.

## Reviewer notes

### Mechanism

report (lines 1689-1716) recovers each signature with ecrecover (1701), counts it if the recovered address is in activeList (1704) and requires validSignatures*3 > activeCount*2 (1708). There is no ERC-1271 branch: an account with real code is never asked. The active list holds data-source addresses entered by register (anyone with the minimum stake; the caller becomes the source's owner) and left by unstake: unstake removes the source (1476) and re-adds it only if its owner still holds the minimum stake (1507), so an owner replaces a key by registering a new address and unstaking the old one (the owner's own withdrawal goes through the withdraw_delay receipt). At the block five sources are active (activeList walk from guard 0x01 via storage slot 2), all accounts without code and with nonce 0. With five active, four valid signatures are needed, so two keys moving to real code would stall report. The dossier shows 0 calls in the last 90 days and the latest table recovery at block 9,893,859: the contract looks idle, but no check can show that, so the card does not say it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for sources with code: report has none (lines 1701-1708).
- Ruled out: a direct-call shortcut for the same act (PQ-19): report is open to any caller carrying signatures; a source's owner has no way to submit a report without the signatures of more than two thirds of the sources.
- Ruled out: a second contract in the dossier: no copies and no dependents are listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
