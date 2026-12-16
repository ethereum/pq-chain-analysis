---
id: asteroidtoken-a5677873-signed-shortcut-lost
format: 2
title: Token permit signatures are checked by recovering the owner
status: candidate
severity: INFORMATIONAL
justification: Permit recovers the owner with ecrecover and a direct approve function is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  name: AsteroidToken
  code: verified
  code_url: https://etherscan.io/address/0xa56778733ae485f80fb74a9729fd955e1103c3ae#code
  copies: 5
  family: 8fc2d79a03c91ccf6b110fb42013a402
  upgradeable: 'no'
  admin: '0x3e7968e41e9c8c408c87836a8f1ab8056c46db59'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call from the account, not a permit signature.
evidence_level: source
checks:
- id: name-line
  source: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  file: src/asteroid_token/AsteroidToken.sol
  has: contract AsteroidToken is AsteroidNft, ERC20, Ownable, IStartableToken {
  says: the contract's declaration line
  line: 21
  for:
  - name
- id: permit-header
  source: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  file: lib/solady/src/tokens/ERC20.sol
  has: function permit(
  says: the header line of permit
  line: 389
  for:
  - what
- id: permit-body
  source: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  file: lib/solady/src/tokens/ERC20.sol
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: the whole of permit calls precompile 1 and compares the result with owner
  lines:
  - 389
  - 469
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  file: lib/solady/src/tokens/ERC20.sol
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the returned address equals owner
  line: 454
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  file: lib/solady/src/tokens/ERC20.sol
  has: sstore(keccak256(0x2c, 0x34), value)
  says: permit stores the allowance for the spender
  line: 463
  for:
  - notes
- id: permit-deadline
  source: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  file: lib/solady/src/tokens/ERC20.sol
  has: if gt(timestamp(), deadline) {
  says: permit reverts when the block time is past the deadline
  line: 415
  for:
  - notes
- id: approve-header
  source: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  file: lib/solady/src/tokens/ERC20.sol
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: the header line of approve
  line: 186
  for:
  - action
  - justification
  - what
- id: approve-act
  source: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  file: lib/solady/src/tokens/ERC20.sol
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the allowance for the caller
  line: 203
  for:
  - action
  - what
- id: no-1271
  bytecode: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector bytes
  for:
  - what
- id: permit-valid
  call: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c01345b782fc99c45aee496a81b694e5a0c8359ad6b036436bd7240185d48adc05508a08469e4d21cac4e1f8aa83fefce70cf92a7324d19d88de60f623dd724e1'
  is: 0x
  says: permit with a throwaway key's signature returns
  for:
  - what
- id: permit-changed
  call: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000002ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c01345b782fc99c45aee496a81b694e5a0c8359ad6b036436bd7240185d48adc05508a08469e4d21cac4e1f8aa83fefce70cf92a7324d19d88de60f623dd724e1'
  reverts_with: '0xddafbaef'
  says: the same call with a changed value reverts
  for:
  - what
- id: permit-stub
  call: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  data: '0xd505accf000000000000000000000000333333333333333333333333333333333333333300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c01345b782fc99c45aee496a81b694e5a0c8359ad6b036436bd7240185d48adc05508a08469e4d21cac4e1f8aa83fefce70cf92a7324d19d88de60f623dd724e1'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xddafbaef'
  says: a signature not made by the owner reverts although the owner address holds code that returns the magic value
  for:
  - what
- id: permit-nostub
  call: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  data: '0xd505accf000000000000000000000000333333333333333333333333333333333333333300000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c01345b782fc99c45aee496a81b694e5a0c8359ad6b036436bd7240185d48adc05508a08469e4d21cac4e1f8aa83fefce70cf92a7324d19d88de60f623dd724e1'
  reverts_with: '0xddafbaef'
  says: the same call with no code at that owner address reverts the same way
  for:
  - what
- id: stub-answer
  call: '0x3333333333333333333333333333333333333333'
  data: '0x1626ba7e'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub returns the ERC-1271 magic value
  for:
  - what
- id: approve-call
  call: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x3e7968e41e9c8c408c87836a8f1ab8056c46db59'
  is: true
  says: approve called by the token's owner address returns true
  for:
  - action
- id: supply
  call: '0xa56778733ae485f80fb74a9729fd955e1103c3ae'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: total supply reads 10000000000000000000000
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
- who: r-0xa5677873, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ecrecover and a direct approve function is
    declared. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit-body (whole function 389-469, precompile 1 staticcall) and permit-compare (own line 454) back recovery and the owner comparison; approve-header and approve-act back the direct twin; no-1271 plus the permit-stub/permit-nostub/stub-answer differential back no ERC-1271 branch; permit-valid/permit-changed back valid and changed-value behaviour. The card states what it reads and leaves other signed functions as a stated open question of a candidate."
  claims: "cf5f678e0e8f6625d21372723810bcf2dab08fdf4763d4d5fdaab231160798b1"
related: []
---

## What happens

Permit recovers the signer with the ecrecover precompile and reverts unless it equals the owner. A valid signature returns; a changed value reverts; owner code returning the ERC-1271 magic value changes nothing. A direct approve is declared at line 186.

## Evidence

- [permit](https://etherscan.io/address/0xa56778733ae485f80fb74a9729fd955e1103c3ae#code) recovers the signer and compares it with owner.

## Reviewer notes

### Mechanism

permit-header and permit-body show the recovery; permit-compare reverts unless the recovered address equals owner; permit-approve stores the allowance; permit-deadline compares the block time with the deadline.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: An ERC-1271 branch: no-1271 reads the selector absent and permit-stub equals permit-nostub with the stub proven by stub-answer.

### Questions

- Signed functions other than permit were not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
