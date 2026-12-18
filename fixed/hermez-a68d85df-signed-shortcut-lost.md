---
id: hermez-a68d85df-signed-shortcut-lost
format: 2
title: Hermez users whose accounts take real code lose signed account creation
status: confirmed
severity: INFORMATIONAL
justification: Only a user that moves to real code loses the signed path; the direct deposit stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa68d85df56e733a06443306a095646317b5fa633'
  name: Hermez
  label: 'Polygon: Hermez'
  code: verified
  code_url: https://etherscan.io/address/0x6d85d79d69b7e190e671c16e8611997152bd3e95#code
  proxy_of: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  copies: 2
  family: 0c12e3d4bcd895323c6df774e191c46c
  upgradeable: 'yes'
  admin: '0x07a00a617e1dab02aa31887eb5d521d4529a32e3'
value:
  usd: 83385
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell users to open their rollup account by their own deposit transaction before moving their account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: contracts/hermez/lib/HermezHelpers.sol
  line: 300
  has: address ethAddress = ecrecover(messageDigest, v, r, s);
  says: _checkSig recovers the signer of the rollup key with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: coord
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: contracts/hermez/Hermez.sol
  line: 894
  has: ethAddress = _checkSig(babyPubKey, r, s, v);
  says: a coordinator transaction's account owner is the recovered address
  for:
  - what
- id: direct
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: contracts/hermez/Hermez.sol
  lines:
  - 452
  - 453
  has: msg.sender,
  says: addL1Transaction queues the account for the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: contracts/hermez/Hermez.sol
  lines:
  - 434
  - 439
  has: msg.sender,
  says: deposits are pulled from users into the contract
  for:
  - whose
- id: batches-now
  call: '0xa68d85df56e733a06443306a095646317b5fa633'
  fn: lastForgedBatch()(uint32)
  is: '7631'
  says: 7,631 batches forged at the block
  for:
  - what
- id: batches-2023
  call: '0xa68d85df56e733a06443306a095646317b5fa633'
  fn: lastForgedBatch()(uint32)
  is: '7631'
  at: 17100000
  says: the same 7,631 batches at block 17,100,000
  for:
  - what
- id: last-l1
  call: '0xa68d85df56e733a06443306a095646317b5fa633'
  fn: lastL1L2Batch()(uint64)
  is: '17039009'
  says: the last batch that processed L1 transactions was at block 17,039,009
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a68d85df, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: no L1-L2 batch since block 17,039,009 (2023) and no recoveries since 16,910,164; the
    card must state that the rollup is dormant and the signed path only returns if coordinators forge again (the
    card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hermez (Polygon''s zk rollup, proxy to 0x6d85d79d): a coordinator can open a rollup account for
    an address that signed its babyjubjub key, recovered by ecrecover in _checkSig, while addL1Transaction opens
    or funds the same account for the caller with no signature. A user whose account takes real code loses only
    the signed route: a migration notice (PQ-19), re-rated from the old LOW to INFORMATIONAL. The refuter objected
    that the card hid the rollup''s dormancy; the reader agreed and corrected it: a third sentence says no batch
    has been forged since block 17,100,000 (lastForgedBatch is 7,631 there and at the block, checked both), and
    the mechanism adds the last L1-L2 batch at block 17,039,009. Nothing else was disputed.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: forgeBatch's _checkSig ecrecovers the babyjubjub-key signer (HermezHelpers.sol:300), while addL1Transaction opens the same account for msg.sender with no signature (Hermez.sol:452-453)"
  claims: "c1a63f204aa4cd311ef6fa95c7e6d805d8e56f6e789145ff16498071544e016d"
related: []
---

## What happens

Hermez lets a coordinator open a rollup account for an address that signed its key with ECDSA. A signer whose account takes real code loses it but can still deposit to open the account; an EIP-7702 delegation keeps working. No batch has been forged since block 17,100,000 (2023).

## Evidence

- [_checkSig](https://etherscan.io/address/0x6d85d79d69b7e190e671c16e8611997152bd3e95#code) recovers the address that signed the rollup key and rejects a zero result.
- [addL1Transaction](https://etherscan.io/address/0x6d85d79d69b7e190e671c16e8611997152bd3e95#code) opens or funds an account for the caller itself, with no signature.

## Reviewer notes

### Mechanism

forgeBatch builds L1 data in _buildL1Data; for each coordinator L1 transaction with v != 0 it calls _checkSig (HermezHelpers, lines 263-308), which ecrecovers an EIP-712 digest over the babyjubjub key and requires a nonzero address; that address becomes the new account's owner. Under EIP-8151 a signer with real code recovers nothing, _checkSig reverts and the coordinator must drop that transaction. addL1Transaction (Hermez.sol 395-460) queues the same account creation with msg.sender as owner and no signature. The rollup is dormant: lastForgedBatch is 7,631 at blocks 17,100,000 and 26,438,999, and the last batch that processed L1 transactions was at block 17,039,009; the signed path matters again only if a coordinator forges again.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: _checkSig has no path for signers with code (lines 263-308).
- Ruled out: A rated issue: the recovery forwards all gas (no constant), no replays are listed, and the signature is checked when the batch is forged, not later against a party that relied on it.
- Ruled out: The token permit inside addL1Transaction is the token's own check, not this contract's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
