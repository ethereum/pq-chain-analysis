---
id: fofar-28b66fa4-rotate-signer-before-migrating
format: 2
title: Fofar trading-start signature fails if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signature route to start trading stops; the owner can start trading by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2'
  name: FOFAR
  code: verified
  code_url: https://etherscan.io/address/0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2#code
  copies: 4
  family: 51fcf5a2e043db62b2354bdf580b0ee6
  upgradeable: 'no'
  admin: '0xc34bc66b7672e578c33431946b5936393b27dd64'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Start trading with activateTrading, or hand ownership to another key, before the owner's account takes real
  code.
evidence_level: source
checks:
- id: rec
  source: '0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2'
  file: FOFAR.sol
  line: 642
  has: address sender = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: cmp
  source: '0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2'
  file: FOFAR.sol
  line: 643
  has: require(sender == owner()
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-sets
  source: '0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2'
  file: FOFAR.sol
  lines:
  - 645
  - 646
  has: bTradingActive = true;
  says: the permit path sets the same two flags as the direct call
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2'
  file: FOFAR.sol
  lines:
  - 614
  - 617
  has: function activateTrading() external onlyOwner
  says: the owner can start trading by a direct call
  for:
  - action
  - justification
  - what
- id: xfer
  source: '0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2'
  file: FOFAR.sol
  line: 49
  has: function transferOwnership(address newOwner) public virtual onlyOwner
  says: only the owner can hand ownership over
  for:
  - action
- id: 'off'
  call: '0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2'
  fn: bTradingActive()(bool)
  is: false
  says: trading is not active at the block
  for:
  - what
- id: ownercode
  code: '0xc34bc66b7672e578c33431946b5936393b27dd64'
  is: empty
  says: the owner account has no code
  for:
  - what
- id: ownernonce
  nonce: '0xc34bc66b7672e578c33431946b5936393b27dd64'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: owner
  call: '0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2'
  fn: owner()(address)
  is: '0xc34bc66b7672e578c33431946b5936393b27dd64'
  says: the owner at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28b66fa4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the trading-start signature must recover to owner();
    the owner can start trading by a direct call; the guards on the signed path are read.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FOFAR.sol:642-643 ecrecover must equal owner(); activateTrading (614-617) does the same for the owner; bTradingActive is false, so the permit path is live and has no deadline or nonce guard."
  claims: "4ea9dcca4d332ed4108b4727587f6df31940e9a828dc12a14704b64a66a98d59"
- who: "skylenet:T-01a266fe-6c55-75a3-b8e8-e50629ea4193, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: activateTradingWithPermit recovers to owner() and sets the same flags as the owner-only activateTrading (614-617, 645-646); the signed shortcut is lost, the direct call remains, so PQ-19."
  claims: "790ee9dcf8925431580911e2d80f81bad546ce4482fb681b97d11798fd4ed4a4"
related: []
---

## What happens

Trading is not active. activateTradingWithPermit starts it when a signature recovers to the owner address. If the owner's account takes real code, that signature no longer recovers to it. The owner can still call activateTrading.

## Evidence

- [activateTradingWithPermit](https://etherscan.io/address/0x28b66fa45a35ca29badbf0e24252c35e93bbd2a2#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

rec and cmp: the signed route recovers an address and compares it with owner(). direct: activateTrading does the same state change for the owner without a signature. xfer: only the owner can change the owner. off: trading is not active. ownercode and ownernonce: the owner is an account with no code that has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a second signer: the only recovery in the code is the one in rec.
- Ruled out: an ERC-1271 path for the owner: the route uses ecrecover only (rec).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: pattern corrected from PQ-17 to PQ-19: the owner's direct activateTrading does the same act as the
  permit ("Choosing between patterns", step 3); re-checked.
