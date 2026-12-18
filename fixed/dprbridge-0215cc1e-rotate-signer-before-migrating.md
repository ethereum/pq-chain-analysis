---
id: dprbridge-0215cc1e-rotate-signer-before-migrating
format: 2
title: Withdrawal confirmations depend on a submitter key without real code
status: candidate
severity: INFORMATIONAL
justification: Confirmations stop counting once the submitter account takes real code; the setter is owner-only.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  name: DPRBridge
  code: verified
  code_url: https://etherscan.io/address/0x0215cc1eed633665d3cd385f7a891df616ab1706#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  line: 457
  has: contract DPRBridge
  says: the contract is named DPRBridge
  for:
  - name
- id: confirm
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  lines:
  - 710
  - 716
  has: function confirmWithdrawTransfer(
  says: confirmWithdrawTransfer recovers the signature and requires recover_address == submiter
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  line: 716
  has: require(recover_address == submiter
  says: the recovered address is compared with submiter
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  line: 437
  has: return ecrecover(hash, v, r, s);
  says: the library's recover ends in ecrecover
  for:
  - justification
  - what
- id: setter
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  line: 634
  has: changeSubmiter
  says: changeSubmiter is guarded by onlyOwner
  for:
  - justification
  - what
- id: guard
  source: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  file: DPRBridge.sol
  lines:
  - 532
  - 534
  has: require(msg.sender == owner
  says: onlyOwner requires the caller to be owner
  for:
  - justification
  - what
- id: owner
  call: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  fn: owner()(address)
  is: '0x0215cC1eED633665d3Cd385F7a891dF616AB1706'
  says: owner reads the contract's own address
  for:
  - justification
  - what
- id: sub
  call: '0x0215cc1eed633665d3cd385f7a891df616ab1706'
  fn: submiter()(address)
  is: '0x304f341A0dbF4aE272ee4a0dc18261DE9d7C36ec'
  says: the stored submitter
  for:
  - what
- id: scode
  code: '0x304f341a0dbf4ae272ee4a0dc18261de9d7c36ec'
  is: empty
  says: the submitter holds no code
  for:
  - what
- id: snonce
  nonce: '0x304f341a0dbf4ae272ee4a0dc18261de9d7c36ec'
  is: 0
  says: the submitter has sent no transactions
  for:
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
- who: r-0x0215cc1e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Confirmations stop counting once the submitter account takes real code;
    the setter is owner-only. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: confirmWithdrawTransfer (DPRBridge.sol:710-716) requires ecrecover result == submiter; submiter reads 0x304f..., no code, nonce 0; changeSubmiter onlyOwner, owner() reads the contract itself."
  claims: "7c31b673211df640a434195af5b8fdc489e4b4fb66f36cd3b79b85cc991b829a"
related: []
---

## What happens

confirmWithdrawTransfer accepts a confirmation when an ECDSA signature recovers to the stored submitter. The submitter reads an address with no code and no sent transactions. changeSubmiter needs the owner, which reads the contract's own address.

## Evidence

- [confirmWithdrawTransfer](https://etherscan.io/address/0x0215cc1eed633665d3cd385f7a891df616ab1706#code) requires the recovered address to equal the stored submitter.

## Reviewer notes

### Mechanism

confirm: the function recovers the signature and compares the result with the stored submitter. setter and guard: changeSubmiter carries onlyOwner, which compares the caller with owner; owner reads the contract's own address.

### Checks

- Header facts: this address alone, at block 26,438,999.

### Questions

- Can the contract itself reach changeSubmiter (its owner is its own address)? Not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
