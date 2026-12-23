---
id: cyanpaymentplanv1-52ab06b7-rotate-signer-before-migrating
format: 2
title: CyanPaymentPlanV1 signer must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks when the signer's account takes real code; the admin role can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  name: CyanPaymentPlanV1
  code: verified
  code_url: https://etherscan.io/address/0x52ab06b7a6eefaf50587cdb7d896a999970067be#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateCyanSignerAddress before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  file: contracts/CyanPaymentPlanV1.sol
  line: 11
  has: contract CyanPaymentPlanV1 is AccessControl, ReentrancyGuard {
  says: the contract's declared name
  for:
  - name
- id: verify-fn
  source: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  file: contracts/CyanPaymentPlanV1.sol
  lines:
  - 852
  - 879
  has: function verifySignature(
  says: 'the whole verifySignature function: it hashes the plan fields, then requires the recovered address to equal
    the stored signer'
  for:
  - evidence-1
  - what
- id: compare
  source: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  file: contracts/CyanPaymentPlanV1.sol
  line: 877
  has: signedHash.recover(signature) == _cyanSigner,
  says: line 877 compares the recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recovery calls the ecrecover precompile
  for:
  - what
- id: bnpl-call
  source: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  file: contracts/CyanPaymentPlanV1.sol
  lines:
  - 99
  - 118
  has: verifySignature(
  says: the BNPL create function calls verifySignature with its signature argument
  for:
  - what
- id: pawn-call
  source: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  file: contracts/CyanPaymentPlanV1.sol
  lines:
  - 330
  - 350
  has: verifySignature(
  says: the PAWN create function calls verifySignature with its signature argument
  for:
  - what
- id: setter-header
  source: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  file: contracts/CyanPaymentPlanV1.sol
  lines:
  - 882
  - 888
  has: function updateCyanSignerAddress(
  says: the function that assigns the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-guard
  source: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  file: contracts/CyanPaymentPlanV1.sol
  line: 884
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: the setter carries the default admin role modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-probe
  call: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  fn: updateCyanSignerAddress(address)
  args:
  - '0x2F1B556F88A302d8800367389153686A082a5124'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'AccessControl: account 0x0000000000000000000000000000000000000001 is missing role 0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a caller without the role is refused by the setter
  for:
  - action
  - evidence-2
- id: signer-slot
  storage: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  slot: '0x3'
  is: '0x0000000000000000000000004477332adc9545c48a4e5a10e1a202cf224fae93'
  says: storage slot 3 reads this address
  for:
  - what
- id: signer-code
  code: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: empty
  says: the address in that slot has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x4477332adc9545c48a4e5a10e1a202cf224fae93'
  is: 0
  says: that address has sent no transaction
  for:
  - what
- id: probe-neg
  call: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  data: '0x3ae329af000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004166d7883e243b1da1b561b3ca314a077480f86124c9318640369396ea9ee259cb640f8ffb7dd0a6f5a0363e7e8c90f41de043e4d653a0191666f7a5ff96eee0311b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: a throwaway key's signature over a create call is refused as an invalid signature
  for:
  - what
- id: probe-pos
  call: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  data: '0x3ae329af000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004166d7883e243b1da1b561b3ca314a077480f86124c9318640369396ea9ee259cb640f8ffb7dd0a6f5a0363e7e8c90f41de043e4d653a0191666f7a5ff96eee0311b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x52ab06b7a6eefaf50587cdb7d896a999970067be':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000002f1b556f88a302d8800367389153686a082a5124'
  reverts_with: Signed block number must be older
  says: the same call with slot 3 set to the throwaway key's address passes the signature check and stops at the
    next requirement
  for:
  - what
- id: no-1271
  bytecode: '0x52ab06b7a6eefaf50587cdb7d896a999970067be'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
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
- who: r-0x52ab06b7, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Breaks when the signer''s account takes real code; the admin role can replace
    the signer. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: verifySignature compares the recovered address with the stored signer (lines 852-879, 877), both create functions call it, slot 3 holds a codeless, nonce-0 address, the admin-guarded setter exists and refuses a caller without the role, no ERC-1271 selector. Liveness and admin holder are stated as open questions of a candidate."
  claims: "26f19057a35578b6a4e1c9ddd93283581e4a15eb50546e121b00043302aa5d7f"
related: []
---

## What happens

Creating a payment plan needs a signature that recovers to the stored signer. The stored signer is an address with no code that has sent no transaction. If that account takes real code, it stops signing for this contract until the signer is replaced.

## Evidence

- [verifySignature](https://etherscan.io/address/0x52ab06b7a6eefaf50587cdb7d896a999970067be#code) compares the recovered address with the stored signer.
- [updateCyanSignerAddress](https://etherscan.io/address/0x52ab06b7a6eefaf50587cdb7d896a999970067be#code) assigns the signer under the default admin role; a caller without it is refused.

## Reviewer notes

### Mechanism

verify-fn and compare: verifySignature recovers the signature over the plan fields and requires the recovered address to equal the stored signer. bnpl-call and pawn-call: both create functions call it. probe-neg and probe-pos: slot 3 is the compare target (signer-slot). setter-header and setter-guard: the signer is replaced by updateCyanSignerAddress under the default admin role; setter-probe shows a caller without the role is refused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: verify-fn is the whole function and holds one recovery compared with the stored signer; no-1271 reads the selector absent.

### Questions

- Who holds the default admin role is not read (grant logs are not read here).
- Each create call needs a signed block number within 50 blocks of the call (a caller input); whether the signer still issues signatures is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
