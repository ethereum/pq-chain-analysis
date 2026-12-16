---
id: parcelpayroll-02736efc-rotate-signer-before-migrating
format: 2
title: Approver keys need swapping before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Approval signatures are recovered with ECDSA and matched to a stored set that the owner can change.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02736efc07a0641a8593b60f26258bb6d718e71f'
  name: ParcelPayroll
  code: verified
  code_url: https://etherscan.io/address/0x588e3a2b9a94d45a1a132ac948f2377fe48f2625#code
  proxy_of: '0x588e3a2b9a94d45a1a132ac948f2377fe48f2625'
  copies: 64
  family: e3fb4fc9f9caf9de5dc45b9e5aeee731
  upgradeable: 'yes'
  admin: '0x1cf5ae9f805eeeb43e2ad17265b898c61c1b65d7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: exec-fn
  source: '0x588e3a2b9a94d45a1a132ac948f2377fe48f2625'
  file: contracts/ParcelPayroll.sol
  line: 152
  has: function executePayroll(
  says: the payout function is executePayroll
  for:
  - what
- id: exec-validates
  source: '0x588e3a2b9a94d45a1a132ac948f2377fe48f2625'
  file: contracts/ParcelPayroll.sol
  line: 177
  has: validateSignatures(roots, signatures);
  says: executePayroll calls validateSignatures on the approval signatures
  for:
  - what
- id: validate-fn
  source: '0x588e3a2b9a94d45a1a132ac948f2377fe48f2625'
  file: contracts/ParcelPayroll.sol
  line: 489
  has: function validateSignatures(
  says: validateSignatures is the function that checks the signers
  for:
  - what
- id: owner-code
  code: '0x1cf5ae9f805eeeb43e2ad17265b898c61c1b65d7'
  is: contract
  says: the owner address has code
  for:
  - notes
- id: name
  source: '0x588e3a2b9a94d45a1a132ac948f2377fe48f2625'
  file: contracts/ParcelPayroll.sol
  line: 40
  has: contract ParcelPayroll is
  says: the implementation's contract name
  for:
  - name
- id: member
  source: '0x588e3a2b9a94d45a1a132ac948f2377fe48f2625'
  file: contracts/ParcelPayroll.sol
  lines:
  - 502
  - 505
  has: approvers[signer] == address(0) ||
  says: a recovered signer outside the approver set is refused, and the revert that follows
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x588e3a2b9a94d45a1a132ac948f2377fe48f2625'
  file: contracts/ParcelPayroll.sol
  line: 637
  has: return digest.recover(v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - justification
  - what
- id: swap
  source: '0x588e3a2b9a94d45a1a132ac948f2377fe48f2625'
  file: contracts/payroll/ApproverManager.sol
  lines:
  - 214
  - 218
  has: function swapApprover(
  says: swapApprover is guarded by onlyOwner
  for:
  - justification
  - what
- id: owner
  call: '0x02736efc07a0641a8593b60f26258bb6d718e71f'
  fn: owner()(address)
  is: '0x1Cf5AE9F805eeeb43e2Ad17265b898C61c1b65D7'
  says: the owner at the block
  for:
  - justification
  - what
- id: paused
  call: '0x02736efc07a0641a8593b60f26258bb6d718e71f'
  fn: paused()(bool)
  is: false
  says: paused reads false
  for:
  - what
- id: appr
  call: '0x02736efc07a0641a8593b60f26258bb6d718e71f'
  fn: getApprovers()(address[])
  is:
  - '0x5D47660A5B5AC9FacA0c429696C617fd4683dfd5'
  - '0x671c091413430a33cEb0B36D33992bacED46A9F5'
  - '0xc213344aE80e433687Bd7dF85CC8338724Fbdf3e'
  says: the three approvers read
  for:
  - what
- id: c1
  code: '0x5d47660a5b5ac9faca0c429696c617fd4683dfd5'
  is: empty
  says: first approver has no code
  for:
  - what
- id: c2
  code: '0x671c091413430a33ceb0b36d33992baced46a9f5'
  is: empty
  says: second approver has no code
  for:
  - what
- id: c3
  code: '0xc213344ae80e433687bd7df85cc8338724fbdf3e'
  is: empty
  says: third approver has no code
  for:
  - what
- id: n1
  nonce: '0x5d47660a5b5ac9faca0c429696c617fd4683dfd5'
  min: 1
  says: first approver has sent transactions
  for:
  - what
- id: n2
  nonce: '0x671c091413430a33ceb0b36d33992baced46a9f5'
  min: 1
  says: second approver has sent transactions
  for:
  - what
- id: n3
  nonce: '0xc213344ae80e433687bd7df85cc8338724fbdf3e'
  min: 1
  says: third approver has sent transactions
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
- who: r-0x02736efc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Approval signatures are recovered with ECDSA and matched to a stored set
    that the owner can change. (candidate); the refuter was agree, with no objections. The wording the refuter or
    reviewer remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new
    refuter was run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: member (ParcelPayroll.sol:502-505) reverts on a signer outside approvers, recover (637), swap onlyOwner (214-218), paused false, approver code/nonce reads."
  claims: "6f3a3ca6872778168ff63e2fc04519c1dd3adba76a8f0c9f4bdc8c25b2c3935d"
related: []
---

## What happens

executePayroll recovers each approval signature with ECDSA and reverts if the signer is not in the approver set. An approver account taking real code would stop recovering. swapApprover replaces one; owner-only. paused() reads false; three approvers read, none has code, each has sent transactions.

## Evidence

- [The signer check](https://etherscan.io/address/0x588e3a2b9a94d45a1a132ac948f2377fe48f2625#code) rejects a recovered signer that is not in the approver set.

## Reviewer notes

### Mechanism

member shows the stored-set comparison and recover shows the ECDSA recovery; swap and owner show the setter's guard; owner-code shows the owner address has code. paused, appr and the code and nonce checks show the state read.

### Checks

- Header facts: this address alone, at block 26,438,999; 64 addresses run this code.
- Ruled out: The owner address has code (owner-code); how it reaches swapApprover is not read here.

### Questions

- How does the owner (an address that has code) reach swapApprover? Not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
