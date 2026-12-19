---
id: judgeaierc20-0c44e5dd-signed-shortcut-lost
format: 2
title: Owner's signed trading switch stops if the owner account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The owner's signed switch stops for an owner account with real code; its direct enableTrading call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8'
  name: JudgeAIERC20
  code: verified
  code_url: https://etherscan.io/address/0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0dbbe3a6c148c18563d05a36ada45de12d97ed3f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call enableTrading directly instead of signing once the owner account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8'
  file: JudgeAIERC20.sol
  lines:
  - 680
  - 681
  has: address sender = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover and required to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8'
  file: JudgeAIERC20.sol
  line: 648
  has: function enableTrading() external onlyOwner {
  says: the owner can enable trading by a direct call
  for:
  - action
  - justification
  - what
- id: guard
  source: '0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8'
  file: JudgeAIERC20.sol
  line: 36
  has: require(owner() == _msgSender()
  says: onlyOwner requires the caller to be the owner
  for:
  - action
- id: owner
  call: '0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8'
  fn: owner()(address)
  is: '0x0dBbe3A6C148C18563d05A36AdA45de12d97ed3f'
  says: the owner address
  for:
  - what
- id: trading
  call: '0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8'
  fn: tradingActive()(bool)
  is: 'true'
  says: the trading flag reads true
  for:
  - what
- id: swap
  call: '0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8'
  fn: swapEnabled()(bool)
  is: 'true'
  says: the swap flag reads true
  for:
  - what
- id: ocode
  code: '0x0dbbe3a6c148c18563d05a36ada45de12d97ed3f'
  is: empty
  says: the owner account has no code
  for:
  - notes
- id: onone
  nonce: '0x0dbbe3a6c148c18563d05a36ada45de12d97ed3f'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: flags
  source: '0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8'
  file: JudgeAIERC20.sol
  lines:
  - 649
  - 650
  has: tradingActive = true;
  says: the direct function sets the trading flag, as the signed one does
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0c44e5dd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19 INFORMATIONAL, moved to signed-shortcut-lost: the owner''s signed enableTradingWithPermit
    has a direct twin, the owner-only enableTrading, that sets the same two flags; the first reviewer rejected the
    PQ-17 version for that reason and the author redid the card; the refuter agreed with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enableTradingWithPermit requires ecrecover==owner() (JudgeAIERC20.sol:680-681); enableTrading (648-651) is onlyOwner and sets the same two flags, both true at the block."
  claims: "1bba9de7e9d91f0076780258c3071ca3d77d68cd1fd3b8f257d0f145e634e4b6"
related: []
---

## What happens

A signature that recovers to the owner lets anyone switch trading and swaps on. An owner account with real code no longer matches; its direct enableTrading call sets the same two flags. Both flags read true now.

## Evidence

- [enableTradingWithPermit](https://etherscan.io/address/0x0c44e5dd192c668ed05d67ea3ee47d0e3bb771c8#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

ecdsa: the signed function recovers with ecrecover and compares to owner(). direct, guard, flags: enableTrading is owner-only and sets the same flags. owner: the owner address read. ocode, onone: the owner account has no code and has sent transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: trading, swap: both flags read true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
