---
id: clutoken-9e6daea7-signed-shortcut-lost
format: 2
title: Permit signatures are recovered with ECDSA beside a direct approve
status: confirmed
severity: INFORMATIONAL
justification: A bad permit signature reverts despite ERC-1271 code at the owner address; the holder's direct approve
  returns true.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  name: CLUToken
  code: verified
  code_url: https://etherscan.io/address/0x9e6daea7fa998aba4217bae71afe32cccbe74be3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6d3f54c8896aeb34709c426e80ddd585fbff1004'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  file: CLU.sol
  has: contract CLUToken is ERC20, ERC20Burnable, ERC20Permit, Ownable2Step, Pausable {
  says: the contract declaration
  line: 24
  for:
  - name
- id: permit-fn
  source: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  file: ERC20Permit.sol
  has: function permit(
  says: the permit function header
  line: 42
  for:
  - evidence-1
- id: permit-body
  source: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  file: ERC20Permit.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA.recover
  lines:
  - 42
  - 65
  for:
  - evidence-1
  - what
- id: permit-deadline
  source: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  file: ERC20Permit.sol
  has: if (block.timestamp > deadline) {
  says: permit reverts after the deadline
  line: 51
  for:
  - what
- id: permit-cmp
  source: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  file: ERC20Permit.sol
  has: if (signer != owner) {
  says: permit compares the recovered address with owner
  line: 60
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  file: ERC20Permit.sol
  has: _approve(owner, spender, value);
  says: permit approves the spender
  line: 64
  for:
  - what
- id: approve-fn
  source: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  file: ERC20.sol
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the direct approve header
  line: 120
  for:
  - evidence-2
- id: approve-act
  source: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  file: ERC20.sol
  has: _approve(owner, spender, value);
  says: approve approves the spender for the caller
  line: 122
  for:
  - evidence-2
- id: approve-call
  call: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  from: '0x6D3F54c8896AEB34709c426E80dDd585fbFF1004'
  is: true
  says: approve called from the address owner() returns true
  for:
  - justification
  - what
- id: paused
  call: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: valid
  call: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x555106f4E46E30aaD2f9f6ae0C60288Eb5ff62b7'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x9eeda54e6df329a898dce6d1f3e239950f45a40b0dbe480304eb630f5d2af069'
  - '0x2832985f0f14d8dd151cf59e9dd2460979bca2961a024e8df0db2d77c20e0583'
  says: a permit with a valid signature from a throwaway key returns
  is: []
  for:
  - what
- id: changed
  call: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x555106f4E46E30aaD2f9f6ae0C60288Eb5ff62b7'
  - '0x0000000000000000000000000000000000000001'
  - '2'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x9eeda54e6df329a898dce6d1f3e239950f45a40b0dbe480304eb630f5d2af069'
  - '0x2832985f0f14d8dd151cf59e9dd2460979bca2961a024e8df0db2d77c20e0583'
  says: the same permit with a changed value reverts with ERC2612InvalidSigner
  reverts_with: '0x4b800e46'
  for:
  - what
- id: bad-stub
  call: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x555106f4E46E30aaD2f9f6ae0C60288Eb5ff62b7'
  - '0x0000000000000000000000000000000000000001'
  - '2'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x9eeda54e6df329a898dce6d1f3e239950f45a40b0dbe480304eb630f5d2af069'
  - '0x2832985f0f14d8dd151cf59e9dd2460979bca2961a024e8df0db2d77c20e0583'
  says: the same changed permit reverts the same when the key's address holds code that answers the ERC-1271 magic
    value
  reverts_with: '0x4b800e46'
  override:
    '0x555106f4e46e30aad2f9f6ae0c60288eb5ff62b7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: stub-answers
  call: '0x555106f4e46e30aad2f9f6ae0c60288eb5ff62b7'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  is: '0x1626ba7e'
  says: the stub code returns the ERC-1271 magic value
  override:
    '0x555106f4e46e30aad2f9f6ae0c60288eb5ff62b7':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x9e6daea7fa998aba4217bae71afe32cccbe74be3'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x9e6daea7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A bad permit signature reverts despite ERC-1271 code at the owner address;
    the holder''s direct approve returns true.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and compares signer (ERC20Permit.sol:42-65); valid permit returns, changed one reverts with and without 1271 stub; direct approve returns true; paused false."
  claims: "8294d388667056779033902529f6e104308490f8c03b58165b0a048036a47403"
related: []
---

## What happens

permit approves a spender when ECDSA.recover returns the owner. A bad permit signature reverts the same with and without ERC-1271-answering code at the owner address. The holder's direct approve call returns true. paused() reads false; a valid permit signature from a throwaway key returns.

## Evidence

- [permit](https://etherscan.io/address/0x9e6daea7fa998aba4217bae71afe32cccbe74be3#code) recovers the signer with ECDSA.recover and compares it with owner.
- [approve](https://etherscan.io/address/0x9e6daea7fa998aba4217bae71afe32cccbe74be3#code) approves the spender for the caller.

## Reviewer notes

### Mechanism

permit-body, permit-cmp and permit-approve show the signed path; approve-fn and approve-act the direct one; changed, bad-stub and stub-answers show the signer address is not asked through ERC-1271; no-1271 reads the selector absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: valid and changed: the permit runs for a valid signature and reverts for a changed value (permit-deadline is the deadline guard).
- Ruled out: paused reads false.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
