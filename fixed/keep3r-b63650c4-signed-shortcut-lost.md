---
id: keep3r-b63650c4-signed-shortcut-lost
format: 2
title: Signed permit and delegation use ecrecover
status: confirmed
severity: INFORMATIONAL
justification: permit and delegateBySig recover the signer with ecrecover; approve and delegate are declared as
  direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  name: Keep3r
  code: verified
  code_url: https://etherscan.io/address/0xb63650c42d6fcca02f5353a711cb85400db6a8fe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: contract Keep3r is ReentrancyGuard {
  says: the contract declaration line
  line: 469
  for:
  - name
- id: name-call
  call: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  fn: name()(string)
  is: Keep3r
  says: name() returns Keep3r
  for:
  - notes
- id: permit-head
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: function permit(
  says: the permit function header
  line: 1333
  for:
  - what
- id: permit-body
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: ecrecover(
  says: the whole permit function recovers the signer with ecrecover
  lines:
  - 1333
  - 1343
  for:
  - evidence-1
  - justification
  - what
- id: permit-eq
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: 'require(signatory == owner, "permit: unauthorized");'
  says: permit requires the recovered address to equal owner
  line: 1339
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: allowances[owner][spender] = amount;
  says: permit stores the amount as the owner's allowance for the spender
  line: 1342
  for:
  - notes
- id: dbs-head
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: function delegateBySig(
  says: the delegateBySig function header
  line: 542
  for:
  - what
- id: dbs-body
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: ecrecover(
  says: the whole delegateBySig function recovers the signer with ecrecover
  lines:
  - 542
  - 551
  for:
  - justification
  - what
- id: dbs-act
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates for the recovered address
  line: 550
  for:
  - notes
- id: approve-head
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: function approve(
  says: the approve function header
  line: 1316
  for:
  - justification
  - what
- id: approve-act
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: allowances[msg.sender][spender] = amount;
  says: approve stores the amount as the caller's allowance for the spender
  line: 1317
  for:
  - what
- id: delegate-head
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: function delegate(
  says: the delegate function header
  line: 529
  for:
  - justification
  - what
- id: delegate-act
  source: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  file: Keep3r.sol
  has: return _delegate(msg.sender, delegatee);
  says: delegate delegates for the caller
  line: 530
  for:
  - what
- id: no-1271
  bytecode: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the selector 0x1626ba7e
  for:
  - what
- id: supply
  call: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() reads 0
  for:
  - what
- id: nonce
  call: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  fn: nonces(address)(uint256)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 0
  says: the throwaway key's nonce reads 0
  for:
  - notes
- id: permit-ok
  call: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b2648ffe07d3761f9b806ad6b86936263bfe4af91ec8a767e3be5912ba015656114922805c5d61f040fe747b775ce7fd8f3cdd7d9a3a166ca86eb0e2b127f4c4f'
  is: 0x
  says: permit with a signature from a throwaway key (owner, spender 0x01, amount 1, far deadline) returns
  for:
  - what
- id: permit-bad
  call: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b2648ffe07d3761f9b806ad6b86936263bfe4af91ec8a767e3be5912ba015656114922805c5d61f040fe747b775ce7fd8f3cdd7d9a3a166ca86eb0e2b127f4c4f'
  reverts_with: 'permit: unauthorized'
  says: 'the same call with amount 2 reverts with permit: unauthorized'
  for:
  - what
- id: dbs-ok
  call: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  data: '0xc3cda5200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd16977764f5454124c906eeedf91bb561766853245e1b73017762e5062b787236c8a6d2a2473813f3a01ccfc497a4a2948b6c5137feb358da32c1b695a3706ff'
  is: 0x
  says: delegateBySig with a throwaway key's signature (delegatee 0x01, nonce 0, far expiry) returns
  for:
  - what
- id: dbs-bad
  call: '0xb63650c42d6fcca02f5353a711cb85400db6a8fe'
  data: '0xc3cda5200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bd16977764f5454124c906eeedf91bb561766853245e1b73017762e5062b787236c8a6d2a2473813f3a01ccfc497a4a2948b6c5137feb358da32c1b695a3706ff'
  reverts_with: 'delegateBySig: nonce'
  says: 'the same call with nonce 1 reverts with delegateBySig: nonce'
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
- who: r-0xb63650c4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit and delegateBySig recover the signer with ecrecover; approve and
    delegate are declared as direct calls.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing check: both signed functions (permit, delegateBySig) recover with ecrecover (source lines 1333-1343, 542-551), permit requires signatory == owner, the direct twins approve/delegate act for msg.sender (lines 1316-1317, 529-530), selector 0x1626ba7e is absent, totalSupply reads 0, and live status is stated from calls: a valid throwaway-key signature returns for both and a changed argument reverts. Name, header facts and empty whose (usd 0) are fine."
  claims: "c3a0728bde0201c74c36a80243a42668f405c13b8d30bedc81d7ef0a21fe6572"
related: []
---

## What happens

permit and delegateBySig recover the signer with ecrecover; permit requires it to equal owner. The holder's own approve and delegate calls are declared. totalSupply() reads 0. A valid throwaway-key signature returns for both; a changed argument reverts. The runtime code lacks selector 0x1626ba7e.

## Evidence

- [permit](https://etherscan.io/address/0xb63650c42d6fcca02f5353a711cb85400db6a8fe#code) recovers the signer with ecrecover and requires it to equal owner.

## Reviewer notes

### Mechanism

permit-body and dbs-body show ecrecover in each signed function; permit-eq compares the recovered address with owner; dbs-act delegates for the recovered address; permit-act and approve-act store an allowance; delegate-act delegates for the caller; no-1271 shows selector 0x1626ba7e absent; the four call checks show a throwaway key's signature returns and a changed argument reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: supply reads 0 (supply); the signed functions return for a valid signature (permit-ok, dbs-ok), so the supply read does not stop them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
