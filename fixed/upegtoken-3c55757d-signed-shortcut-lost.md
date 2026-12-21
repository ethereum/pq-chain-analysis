---
id: upegtoken-3c55757d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: permit compares an ecrecover result with owner; the holder's own approve call sets an allowance without
  a signature.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  name: UpegToken
  code: verified
  code_url: https://etherscan.io/address/0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11#code
  copies: 2
  family: c32d33447becfc5bb24ced948b8d0a1c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  file: src/token/UpegToken.sol
  has: contract UpegToken is Upeg, ERC20, Ownable, IStartableToken {
  says: the contract is declared UpegToken
  line: 19
  for:
  - name
- id: perm-hdr
  source: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  file: lib/solady/src/tokens/ERC20.sol
  has: function permit(
  says: header of permit
  line: 389
  for:
  - what
- id: perm-doc
  source: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  file: lib/solady/src/tokens/ERC20.sol
  has: The `permit` function uses the ecrecover precompile (0x1).
  says: the file's comment says permit uses the ecrecover precompile at address 1
  line: 14
  for:
  - what
- id: perm-body
  source: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  file: lib/solady/src/tokens/ERC20.sol
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: the whole permit body calls precompile address 1 and prepares ecrecover calldata
  lines:
  - 389
  - 469
  for:
  - justification
  - what
- id: perm-cmp
  source: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  file: lib/solady/src/tokens/ERC20.sol
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the value returned by the precompile call equals owner
  line: 454
  for:
  - evidence-1
  - justification
  - what
- id: perm-act
  source: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  file: lib/solady/src/tokens/ERC20.sol
  has: sstore(keccak256(0x2c, 0x34), value)
  says: permit stores value in the allowance slot of owner and spender
  line: 463
  for:
  - what
- id: appr-hdr
  source: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  file: lib/solady/src/tokens/ERC20.sol
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: header of approve
  line: 186
  for:
  - what
- id: appr-act
  source: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  file: lib/solady/src/tokens/ERC20.sol
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores amount in the allowance slot of the caller and spender
  line: 203
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000'
  says: totalSupply reads 10000000000000000000000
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
- who: r-0x3c55757d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit compares an ecrecover result with owner; the holder''s own approve
    call sets an allowance without a signature. (candidate); the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both PQ-19 halves are backed by source checks run at the block: permit (ERC20.sol 389-469) compares the ecrecover result with owner (line 454) and stores the allowance (463); approve (186, 203) stores the caller's allowance without a signature. UpegToken.sol does not override permit or approve (grep). No ERC-1271 selector in the runtime code. totalSupply and name are read word for word."
  claims: "3e258eb37df48a810d55da0bd43f9266b73add6e9e1b560e3171521160afd584"
related: []
---

## What happens

permit sets an allowance when the ecrecover result equals the owner it names. approve sets the caller's allowance without a signature. The runtime code lacks selector 1626ba7e. totalSupply reads 10000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11#code) compares the precompile result with owner.
- [approve](https://etherscan.io/address/0x3c55757dba6d1c4ecd6317ce125ddeb8b5b83e11#code) stores the allowance for the caller.

## Reviewer notes

### Mechanism

perm-hdr, perm-doc, perm-body and perm-cmp show permit calling precompile 1 and comparing the returned address with owner; perm-act shows the allowance store. appr-hdr and appr-act show approve storing an allowance for the caller. no1271 shows selector 1626ba7e absent.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the runtime code.

### Questions

- Whether the holders' permit signatures are in use, and the deadline and nonce a given signature carries, were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
