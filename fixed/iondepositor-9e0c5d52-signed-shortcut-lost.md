---
id: iondepositor-9e0c5d52-signed-shortcut-lost
format: 2
title: Permit approvals rest on an ECDSA signature from the owner
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover; a direct approve is declared beside it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  name: IonDepositor
  code: verified
  code_url: https://etherscan.io/address/0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6#code
  copies: 1
  admin: '0x22f5413c075ccd56d575a54763831c4c27a37bdb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: src/vault/adapter/ion/IonDepositor.sol
  line: 17
  has: contract IonDepositor is AdapterBase
  says: the contract's declaration line
  for:
  - name
- id: permit-head
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 476
  has: function permit(
  says: the permit declaration
  for:
  - what
- id: permit-body
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  lines:
  - 476
  - 519
  has: ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - justification
  - what
- id: deadline
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 485
  has: if (deadline < block.timestamp) revert PermitDeadlineExpired(deadline);
  says: permit reverts for a deadline before the block time
  for:
  - notes
- id: nonce
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 503
  has: nonces[owner]++,
  says: permit signs over the owner's nonce and increments it
  for:
  - notes
- id: cmp
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 514
  has: recoveredAddress != owner
  says: permit reverts when the recovered address differs from the owner argument
  for:
  - evidence-1
  - what
- id: act
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 517
  has: _approve(recoveredAddress, spender, value);
  says: permit approves the spender for the recovered address
  for:
  - evidence-1
  - what
- id: approve-head
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value)
  says: the direct approve declaration
  for:
  - justification
  - what
- id: approve-act
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 157
  has: _approve(owner, spender, value);
  says: direct approve approves for the caller
  for:
  - what
- id: no1271
  bytecode: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - what
- id: nonce0
  call: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  fn: nonces(address)(uint256)
  args:
  - '0x3b328271F38a60a3A0b667603d77F45F5e075103'
  is: 0
  says: the throwaway owner's nonce reads 0
  for:
  - what
- id: diff-ok
  call: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  data: '0xd505accf0000000000000000000000003b328271f38a60a3a0b667603d77f45f5e07510300000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb3f83681dfa0ee66a615fbd747cc345b169cc6afe6600b17333e354001a21ef87ce71c0b00e840973cd3f22564d715a2ad96f44dabf2c37f08d3ed4a76505bae'
  is: ''
  says: permit with a valid signature from the throwaway owner returns without reverting
  for:
  - what
- id: diff-bad
  call: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  data: '0xd505accf0000000000000000000000003b328271f38a60a3a0b667603d77f45f5e07510300000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb3f83681dfa0ee66a615fbd747cc345b169cc6afe6600b17333e354001a21ef87ce71c0b00e840973cd3f22564d715a2ad96f44dabf2c37f08d3ed4a76505bae'
  reverts_with: '0xbf18af43'
  says: the same call with the value changed by one reverts with the InvalidSigner error data
  for:
  - what
- id: err
  source: '0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6'
  file: src/vault/adapter/abstracts/AdapterBase.sol
  line: 474
  has: error InvalidSigner(address signer);
  says: the InvalidSigner error declaration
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
- who: r-0x9e0c5d52, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ecrecover; a direct approve is declared beside it.;
    the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit-body (ecrecover), own cmp and act checks, direct approve head and act, no 1626ba7e, diff-ok/diff-bad show the signed path is live; no second signed function or other permit/approve override in source."
  claims: "684cc981701d2bb6c638743f509f2f60ba5c47b5a35dc55c5e2ed36175e9d53c"
related: []
---

## What happens

permit recovers the signer with ecrecover and approves the spender if it equals the owner. A throwaway key's valid signature is accepted; a changed value reverts. The runtime code has no 1626ba7e. Direct approve is declared at line 155.

## Evidence

- [permit](https://etherscan.io/address/0x9e0c5d524dc3ff0aa734c52aa57ab623436364e6#code) compares the recovered address with the owner argument, then approves the spender.

## Reviewer notes

### Mechanism

permit-body recovers; cmp compares with the owner argument; act approves. deadline and nonce are its guards; diff-ok and diff-bad show it runs for a valid signature and not for a changed value. approve-head and approve-act show the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271 shows the selector bytes absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
