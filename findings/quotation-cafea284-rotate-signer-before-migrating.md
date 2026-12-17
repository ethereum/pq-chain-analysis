---
id: quotation-cafea284-rotate-signer-before-migrating
format: 2
title: Nexus Mutual's old quote key must rotate before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: sales revert today. If restarted, a quote key with real code would stop verifying; governance
  can replace it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  name: Quotation
  project: nexus-mutual
  code: verified
  code_url: https://etherscan.io/address/0xcafea28488fdb84588a27d31ff42c4206c702a4c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the quote engine key by governance before its account moves to real code, if cover sales here ever
  restart.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  file: contracts/modules/cover/Quotation.sol
  lines:
  - 241
  - 246
  has: address a = ecrecover(prefixedHash, v, r, s);
  says: isValidSignature recovers the quote signer with ecrecover over the prefixed quote hash
  for:
  - evidence-1
  - justification
  - what
- id: engine
  source: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  file: contracts/modules/cover/Quotation.sol
  line: 245
  has: return (a == qd.getAuthQuoteEngine());
  says: the recovered address must equal the quote engine key stored in QuotationData
  for:
  - evidence-1
  - what
- id: sigpath
  source: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  file: contracts/modules/cover/Quotation.sol
  lines:
  - 321
  - 332
  has: qd.setTimestampRepeated(coverDetails[4]);
  says: cover purchase marks the quote used in QuotationData, then requires the quote signature, then makes the
    cover
  for:
  - what
- id: team
  source: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  file: contracts/modules/cover/Quotation.sol
  line: 1
  has: Copyright (C) 2020 NexusMutual.io
  says: the verified source names NexusMutual.io as its author
  for:
  - project
  - what
- id: qdptr
  call: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  fn: qd()(address)
  is: '0x1776651f58a17a50098d31ba3c3cd259c1903f7a'
  says: this contract reads its quote engine key from QuotationData at 0x1776…
  for:
  - what
- id: key
  call: '0x1776651f58a17a50098d31ba3c3cd259c1903f7a'
  fn: getAuthQuoteEngine()(address)
  is: '0x176c27973e0229501d049de626d50918dda24656'
  says: the stored quote engine key is 0x176c…
  for:
  - what
- id: keyeoa
  code: '0x176c27973e0229501d049de626d50918dda24656'
  is: empty
  says: the quote engine key's account has no code
  for:
  - what
- id: unlisted
  call: '0x01bfd82675dbcc7762c84019ca518e701c0cd07e'
  fn: getLatestAddress(bytes2)(address)
  args:
  - '0x5154'
  is: '0x0000000000000000000000000000000000000000'
  says: Nexus Mutual's master lists no Quotation (QT) contract any more
  for:
  - justification
  - what
- id: notpaused
  call: '0x01bfd82675dbcc7762c84019ca518e701c0cd07e'
  fn: isPause()(bool)
  is: false
  says: the system is not paused
  for:
  - what
- id: member
  call: '0x01bfd82675dbcc7762c84019ca518e701c0cd07e'
  fn: isMember(address)(bool)
  args:
  - '0x87b2a7559d85f4653f13e6546a14189cd5455d45'
  is: true
  says: 0x87b2… is a member
  for:
  - what
- id: buyrev
  call: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  data: '0x79c8432800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000001e45544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000007b'
  from: '0x87b2a7559d85f4653f13e6546a14189cd5455d45'
  reverts_with: '0x58796ea8'
  says: a member's makeCoverUsingNXMTokens reverts with ContractDoesNotExist (this contract is not registered)
  for:
  - justification
  - what
- id: p1int
  call: '0x01bfd82675dbcc7762c84019ca518e701c0cd07e'
  fn: isInternal(address)(bool)
  args:
  - '0xcafea91714e55756c125b509274ede9bc91697cb'
  is: true
  says: the pool 0xcafea917… is an internal contract
  for:
  - what
- id: createrev
  call: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  data: '0x63f0b1570000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000145544800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000007b'
  from: '0xcafea91714e55756c125b509274ede9bc91697cb'
  reverts_with: '0x58796ea8'
  says: createCover called by an internal contract also reverts with ContractDoesNotExist
  for:
  - what
- id: gv
  call: '0x01bfd82675dbcc7762c84019ca518e701c0cd07e'
  fn: getLatestAddress(bytes2)(address)
  args:
  - '0x4756'
  is: '0xcafea6063d4ec6b045d9676e58897c1f0882ca32'
  says: the governor (GV) is 0xcafea606…
  for:
  - evidence-2
- id: readd
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  data: '0xbb7f70180000000000000000000000000000000000000000000000000000000000020000000000000000000000000000cafea28488fdb84588a27d31ff42c4206c702a4c0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xcafea6063d4ec6b045d9676e58897c1f0882ca32'
  is: 0x
  says: the governor can add this address to the registry again (addContract succeeds in a call)
  for:
  - what
- id: tcptr
  call: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  fn: tc()(address)
  is: '0x5407381b6c251cfd498ccd4a1d877739cb7960b8'
  says: this contract calls the TokenController at 0x5407…
  for:
  - what
- id: gracesrc
  source: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  file: contracts/modules/cover/Quotation.sol
  lines:
  - 282
  - 284
  has: uint gracePeriod = tc.claimSubmissionGracePeriod();
  says: making a cover with no underlying token asks the TokenController for claimSubmissionGracePeriod
  for:
  - what
- id: tcnograce
  call: '0x5407381b6c251cfd498ccd4a1d877739cb7960b8'
  fn: claimSubmissionGracePeriod()(uint256)
  reverts: true
  says: the current TokenController no longer answers claimSubmissionGracePeriod
  for:
  - what
- id: rotatesrc
  source: '0xcafea28488fdb84588a27d31ff42c4206c702a4c'
  file: contracts/modules/cover/QuotationData.sol
  lines:
  - 191
  - 193
  has: authQuoteEngine = _add;
  says: changeAuthQuoteEngine replaces the stored quote engine key
  for:
  - action
  - evidence-2
- id: rotate
  call: '0x1776651f58a17a50098d31ba3c3cd259c1903f7a'
  data: '0x1407264b0000000000000000000000000000000000000000000000000000000000000002'
  from: '0xcafea6063d4ec6b045d9676e58897c1f0882ca32'
  is: 0x
  says: the governor can call changeAuthQuoteEngine today
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Nexus Mutual Quotation sells cover only on the quote engine key''s ECDSA signature;
    governance can replace the key. Corrected after an unsure refuter: the path is dormant and re-registering alone
    would not restart sales. LOW -> INFORMATIONAL.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "635fd6b894f45f3a3d26fd8e43fc3225d0b098f809fe24cc6c3caf8742f3d7c1"
related: []
---

## What happens

Nexus Mutual's old Quotation contract sells cover only on a quote signed by one stored quote engine key. Sales are dormant: the master lists no Quotation contract, so purchases revert, and re-registering alone would not restart them. A quote key moved to real code would stop verifying.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xcafea28488fdb84588a27d31ff42c4206c702a4c#code) recovers the quote signer with ECDSA and compares it with the stored quote engine key.
- [changeAuthQuoteEngine](https://etherscan.io/address/0xcafea28488fdb84588a27d31ff42c4206c702a4c#code) in QuotationData replaces that key; Nexus Mutual's governor can call it.

## Reviewer notes

### Mechanism

makeCoverUsingNXMTokens (onlyMember, whenNotPaused), verifyCoverDetails and createCover (both onlyInternal) reach _verifyCoverDetails or the same steps: quote expiry and period checks, qd.setTimestampRepeated (onlyInternal in QuotationData), then verifySignature, which hashes the quote and calls isValidSignature (lines 241-246): ecrecover over the eth_sign-prefixed hash, compared with qd.getAuthQuoteEngine(). There is no ERC-1271 path. The key is an account without code. QuotationData.changeAuthQuoteEngine (onlyInternal) replaces it; a call from the governor succeeds at the block. At the block the master (now forwarding to the registry) lists no QT contract, and isInternal of this address reverts with ContractDoesNotExist, so QuotationData refuses its writes: a member's purchase and an internal contract's createCover both revert. The governor can addContract this address to the registry again (call succeeds), but that alone would not restart sales: _makeCover calls tc.claimSubmissionGracePeriod (lines 282-284) for covers with no underlying token, and the current TokenController reverts on it. Restarting would need more, such as an upgrade of what it calls.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: closed for good: not shown. The governor's addContract call for this address succeeds, though re-registering alone does not restart sales; the TokenController is a proxy and the branch for products with an underlying token uses tc.mint, so a further change could reopen it. Not settled whether any product has an underlying token.
- Ruled out: an ERC-1271 path: isValidSignature (lines 241-246) only recovers and compares.
- Ruled out: a direct path without a signature: every cover purchase path calls verifySignature (lines 321-332, 346-352).
- Ruled out: holdings: 0 ETH, 0 NXM and 0 DAI at the block; nothing is locked here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
