---
id: handdrawnmemes-50e9a0ff-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ECDSA and the code has no ERC-1271 selector; approve is a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  name: HandDrawnMemes
  code: verified
  code_url: https://etherscan.io/address/0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4#code
  copies: 3
  family: 28b3eecc2c27debc54c7f2d799d75b17
  upgradeable: 'no'
  admin: '0x1b6fffe30817c1fe9d30bcf62b940fadad84e2a1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  file: HandDrawnMemes.sol
  has: contract HandDrawnMemes is
  says: the contract is declared HandDrawnMemes
  line: 326
  for:
  - name
- id: permit-head
  source: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  file: HandDrawnMemes.sol
  has: function permit(
  says: permit is declared here
  line: 125
  for:
  - what
- id: permit-body
  source: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  file: HandDrawnMemes.sol
  has: ecrecover(
  says: the whole permit function recovers the signature with ecrecover
  lines:
  - 125
  - 172
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  file: HandDrawnMemes.sol
  has: require(deadline >= block.timestamp
  says: permit requires the deadline to be at least the block timestamp
  line: 134
  for:
  - what
- id: compare
  source: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  file: HandDrawnMemes.sol
  has: recoveredAddress == owner
  says: permit requires the recovered address to equal the owner argument
  line: 164
  for:
  - evidence-1
  - what
- id: act
  source: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  file: HandDrawnMemes.sol
  has: allowance[recoveredAddress][spender] = value;
  says: a matching signature writes the owner's allowance
  line: 168
  for:
  - notes
- id: approve-head
  source: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  file: HandDrawnMemes.sol
  has: function approve(
  says: approve is declared here
  line: 70
  for:
  - what
- id: approve-act
  source: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  file: HandDrawnMemes.sol
  has: allowance[msg.sender][spender] = amount;
  says: approve writes the caller's allowance
  line: 74
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - justification
- id: supply
  call: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  fn: totalSupply()(uint256)
  says: total supply reads 1000000000000000000000000
  is: 1000000000000000000000000
  for:
  - what
- id: valid
  call: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c393f3b564edb33568d32123c3757c2ac10e3e9038d0e6dfa7819ad47ec04c03c230af02157d19e70e13d7775da59f70f1c6dc7d5e7227dd6dba6a050effb6b8d'
  says: a permit call with a signature by the owner key does not revert
  is: 0x
  for:
  - what
- id: wrong-owner
  call: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x393f3b564edb33568d32123c3757c2ac10e3e9038d0e6dfa7819ad47ec04c03c'
  - '0x230af02157d19e70e13d7775da59f70f1c6dc7d5e7227dd6dba6a050effb6b8d'
  reverts_with: INVALID_SIGNER
  says: the same signature with another owner reverts with INVALID_SIGNER
  for:
  - notes
- id: stub-owner
  call: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x393f3b564edb33568d32123c3757c2ac10e3e9038d0e6dfa7819ad47ec04c03c'
  - '0x230af02157d19e70e13d7775da59f70f1c6dc7d5e7227dd6dba6a050effb6b8d'
  reverts_with: INVALID_SIGNER
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with code at that owner that answers the ERC-1271 magic value still reverts with INVALID_SIGNER
  for:
  - notes
- id: approve-code
  call: '0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  from: '0x00000000000000000000000000000000000000c3'
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an account holding that code calls approve directly and it returns true
  is: true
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
- who: r-0x50e9a0ff, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers with ECDSA and the code has no ERC-1271 selector; approve
    is a direct call.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit-body (whole function 125-172, has ecrecover() and compare (own check, line 164) back the signed half; approve-head/approve-act back the direct twin (writes allowance[msg.sender]); no-1271 selector absent, no isValidSignature in the permit source, and stub-owner differential (only owner code changed) still reverts INVALID_SIGNER; supply and valid are word-for-word reads; the signed path is read as not reverting for a valid signature, with no pause or guard in the permit source."
  claims: "5537d63c780781ff298ddae08548269443fd3e56de6f0e1d92d4353582ff3a49"
related: []
---

## What happens

Permit recovers the signature with ECDSA and requires the result to equal the owner. A direct approve call writes the caller's allowance. Total supply reads 1000000000000000000000000; a permit call with a valid signature does not revert.

## Evidence

- [permit](https://etherscan.io/address/0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x50e9a0ff9907db39a7f62a942fded5273b4ce8f4#code) writes the caller's allowance directly.

## Reviewer notes

### Mechanism

permit-body recovers with ecrecover; compare requires the result to equal the owner; act writes the allowance. no-1271 shows the code has no isValidSignature selector. stub-owner shows code answering the magic value at the owner does not change the revert. approve-act and approve-code show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: wrong-owner and stub-owner revert identically, so owner code is not consulted by permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
