---
id: prisontoken-a04fecdb-signed-shortcut-lost
format: 2
title: Permit signatures depend on the owner's account having no real code
status: candidate
severity: INFORMATIONAL
justification: permit compares a call to address 0x01 with its owner argument; approve is the holder's direct twin.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  name: PrisonToken
  code: verified
  code_url: https://etherscan.io/address/0xa04fecdb4e07340d3856e685da21f2d7986d37e2#code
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
- id: name
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  line: 84
  has: contract PrisonToken {
  says: the contract declaration line
  for:
  - name
- id: permit-head
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  line: 484
  has: function permit(
  says: the permit function header
  for:
  - evidence-1
  - justification
  - what
- id: permit-body
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  lines:
  - 484
  - 592
  has: let result := staticcall(gas(), 0x01, ptr, 0x80, add(ptr, 0x80), 0x20)
  says: permit calls address 0x01 with the hash, v, r and s
  for:
  - justification
  - what
- id: cmp
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  line: 561
  has: switch eq(signer, owner)
  says: the returned address is compared with owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  line: 588
  has: sstore(slot, value)
  says: permit stores the allowance for owner and spender
  for:
  - justification
- id: deadline
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  line: 496
  has: if gt(timestamp(), deadline) {
  says: permit reverts when the block time is above the deadline argument
  for:
  - what
- id: approve-head
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  line: 287
  has: function approve(address _spender, uint256 _value) external returns (bool _success) {
  says: the approve function header
  for:
  - justification
  - what
- id: approve-act
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  line: 295
  has: sstore(slot, _value)
  says: approve stores the allowance
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - what
- id: supply
  call: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000000'
  says: totalSupply() reads 1e30
  for:
  - what
- id: caller
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  line: 292
  has: caller()
  says: approve reads the caller
  for:
  - what
- id: deadline-param
  source: '0xa04fecdb4e07340d3856e685da21f2d7986d37e2'
  file: contracts/PrisonToken.sol
  line: 488
  has: uint256 deadline,
  says: permit takes a deadline parameter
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
- who: r-0xa04fecdb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit compares a call to address 0x01 with its owner argument; approve
    is the holder''s direct twin. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit-body spans the whole permit (484-592) with the staticcall to 0x01 on hash,v,r,s and no isValidSignature/ERC-1271 call in it (source read: none; no1271 bytecode absent), cmp reads 'switch eq(signer, owner)', permit-act the allowance store, approve-head/approve-act/caller the holder's direct twin, supply and deadline-param back the other What happens sentences. Rule 6 is met: the card is a candidate and states in Questions that acceptance of a valid signature and which signatures can run (caller-input deadline) were not read."
  claims: "9a76f0a28b87e077c1a2a0d74f9945738d2e98102fbb65d2b20bea4a7d9883d0"
related: []
---

## What happens

permit calls address 0x01 with the signed hash and compares the result with its owner argument. approve sets an allowance for the caller. The runtime code has no 1626ba7e byte sequence. totalSupply() reads 1e30; the deadline is a caller input.

## Evidence

- [permit](https://etherscan.io/address/0xa04fecdb4e07340d3856e685da21f2d7986d37e2#code) compares the result of its call with the owner argument.

## Reviewer notes

### Mechanism

permit-head and permit-body show the signed function; cmp compares the result with owner; permit-act stores the allowance; approve-head and approve-act show the direct twin; no1271 reads the code for the byte sequence.

### Checks

- Header facts: this address alone, at block 26,438,999.

### Questions

- Whether a valid signature is accepted was not tested; the deadline guard (line 496) takes a caller input, so which signatures can run was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
