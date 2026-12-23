---
id: earnablefi-2ed5e7c7-signed-shortcut-lost
format: 2
title: Signed delegation stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed path stops for such holders; the holder's direct delegate call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ed5e7c7eddd05bc9100c44a803feaf62c031762'
  name: EarnableFi
  code: verified
  code_url: https://etherscan.io/address/0x2ed5e7c7eddd05bc9100c44a803feaf62c031762#code
  copies: 2
  family: db3680ee9aa840dd93d8f1f849851bac
  upgradeable: 'no'
  admin: '0xc577be79d784de92c3d06ed2e60efcf0be2c8cc2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to call delegate directly instead of signing.
evidence_level: source
checks:
- id: cname
  source: '0x2ed5e7c7eddd05bc9100c44a803feaf62c031762'
  file: EarnableFi.sol
  line: 1270
  has: contract EarnableFi is
  says: the contract declaration
  for:
  - name
- id: sig-fn
  source: '0x2ed5e7c7eddd05bc9100c44a803feaf62c031762'
  file: EarnableFi.sol
  lines:
  - 1639
  - 1680
  has: function delegateBySig(
  says: the whole signed function
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x2ed5e7c7eddd05bc9100c44a803feaf62c031762'
  file: EarnableFi.sol
  line: 1675
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sig-act
  source: '0x2ed5e7c7eddd05bc9100c44a803feaf62c031762'
  file: EarnableFi.sol
  line: 1679
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x2ed5e7c7eddd05bc9100c44a803feaf62c031762'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - justification
  - what
- id: direct-fn
  source: '0x2ed5e7c7eddd05bc9100c44a803feaf62c031762'
  file: EarnableFi.sol
  line: 1626
  has: function delegate(address delegatee) external {
  says: the direct delegate function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-act
  source: '0x2ed5e7c7eddd05bc9100c44a803feaf62c031762'
  file: EarnableFi.sol
  line: 1627
  has: return _delegate(msg.sender, delegatee);
  says: the caller's own votes are delegated
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x2ed5e7c7eddd05bc9100c44a803feaf62c031762'
  fn: totalSupply()(uint256)
  is: '30000000000000000000000000000'
  says: total supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x2ed5e7c7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed path stops for such holders; the holder''s direct delegate call
    still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with ecrecover (EarnableFi.sol:1675) and delegates the signer's votes (1679); delegate (1626-1627) does the same for msg.sender; supply read."
  claims: "0ea4d3574c27fd21ad259340abd3f004fa35160a1765c62fa10be1679449d278"
related: []
---

## What happens

A holder delegates votes by a signature that delegateBySig recovers with ecrecover, or by calling delegate directly. A holder whose account takes real code loses the signed path; the direct call still works. Total supply reads 30000000000000000000000000000.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2ed5e7c7eddd05bc9100c44a803feaf62c031762#code) recovers the signer with ecrecover and delegates that signer's votes.
- [delegate](https://etherscan.io/address/0x2ed5e7c7eddd05bc9100c44a803feaf62c031762#code) delegates the caller's own votes.

## Reviewer notes

### Mechanism

sig-fn shows the whole delegateBySig body; ecrec the ecrecover line; sig-act the line that delegates the recovered signer's votes; no1271 the absence of selector 1626ba7e from the runtime; direct-fn and direct-act the direct delegate function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: supply reads the value in the supply check; no check here reads who holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
