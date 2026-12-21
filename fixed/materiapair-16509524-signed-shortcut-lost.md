---
id: materiapair-16509524-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the owner with ecrecover and no ERC-1271 selector; the holder's direct approve call
  remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  name: MateriaPair
  code: verified
  code_url: https://etherscan.io/address/0x165095249ec5972eba62fb4e1d792563da063a0b#code
  copies: 8
  family: d492b6b138d1b57e72666e36fcd399c8
  upgradeable: 'no'
  admin: '0xb498a69ff7b9a73c58491d564fc6a462b259c860'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: cname
  source: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  file: MateriaPair.sol
  line: 12
  has: contract MateriaPair is
  says: the contract is MateriaPair
  for:
  - name
- id: permit
  source: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  file: MateriaERC20.sol
  lines:
  - 81
  - 93
  has: function permit(
  says: the whole permit function
  for:
  - notes
- id: sig
  source: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  file: MateriaERC20.sol
  line: 90
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: apprp
  source: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  file: MateriaERC20.sol
  line: 92
  has: _approve(owner, spender, value);
  says: permit calls _approve for the owner
  for:
  - evidence-1
- id: approve
  source: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  file: MateriaERC20.sol
  line: 63
  has: function approve(address spender, uint value) external returns (bool) {
  says: approve header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: appr
  source: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  file: MateriaERC20.sol
  line: 64
  has: _approve(msg.sender, spender, value);
  says: approve calls _approve for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  fn: totalSupply()(uint256)
  is: 1000
  says: total supply reads 1000
  for:
  - what
- id: cmp
  source: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  file: MateriaERC20.sol
  line: 91
  has: recoveredAddress == owner
  says: permit requires the recovered address to equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permith
  source: '0x165095249ec5972eba62fb4e1d792563da063a0b'
  file: MateriaERC20.sol
  line: 81
  has: function permit(address owner, address spender, uint value, uint deadline, uint8 v, bytes32 r, bytes32 s)
    external {
  says: permit header
  for:
  - action
  - evidence-1
  - justification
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
- who: r-0x16509524, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ecrecover and no ERC-1271 selector; the holder''s
    direct approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: ecrecover (MateriaERC20.sol:90), == owner (91), _approve(owner,...) (92), approve calls _approve(msg.sender,...) (63-64), no 1626ba7e in bytecode, totalSupply() 1000"
  claims: "2eaa73128b487905bca5b054c76600f686fd72a78b1ac1f52f08ab6e91f83c50"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal the owner argument. The holder's own approve call also approves. Total supply reads 1000.

## Evidence

- [permit](https://etherscan.io/address/0x165095249ec5972eba62fb4e1d792563da063a0b#code) requires the ecrecover result to equal the owner and then calls _approve.
- [approve](https://etherscan.io/address/0x165095249ec5972eba62fb4e1d792563da063a0b#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit (permith) recovers with ecrecover (sig) and requires the result to equal the owner argument (cmp); the code has no 1626ba7e selector (noerc); approve (approve, appr) is the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
