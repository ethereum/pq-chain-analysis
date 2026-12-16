---
id: satopeg-b5accda1-signed-shortcut-lost
format: 2
title: Permit signature and direct approve both set allowances
status: confirmed
severity: INFORMATIONAL
justification: permit compares the returned address with owner; the direct approve call sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  name: satopeg
  code: verified
  code_url: https://etherscan.io/address/0xb5accda1b5d9191af97b542b658b1ecbbf970f21#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf68f06a531a34825cc99074792f4437a6d1386b0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  file: SATO_PEG.sol
  line: 48
  has: contract satopeg is ERC20, Ownable {
  says: the contract declaration line
  for:
  - name
- id: permit-head
  source: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  file: solady/main/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: permit is declared here
  for:
  - what
- id: permit-body
  source: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  file: solady/main/src/tokens/ERC20.sol
  lines:
  - 389
  - 469
  has: staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: the body of permit makes this call to address 1
  for:
  - what
- id: permit-call
  source: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  file: solady/main/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls address 1 with the digest and v, r, s
  for:
  - what
- id: permit-cmp
  source: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  file: solady/main/src/tokens/ERC20.sol
  line: 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit compares the returned address with owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  file: solady/main/src/tokens/ERC20.sol
  line: 415
  has: if gt(timestamp(), deadline) {
  says: permit reverts when the block timestamp is greater than deadline
  for:
  - notes
- id: permit-act
  source: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  file: solady/main/src/tokens/ERC20.sol
  line: 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: permit stores the allowance
  for:
  - evidence-1
  - justification
- id: approve-head
  source: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  file: solady/main/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve is declared here
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  file: solady/main/src/tokens/ERC20.sol
  line: 203
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the allowance for the caller
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - what
- id: valid
  call: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x277ECc7ca9B57e56fb8C62388EC520c42351Ad2E'
  - '0x0000000000000000000000000000000000000001'
  - 1000
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xd8608c12654ee2d8af6f4408d68f494e3642bce4fcad9ba28e6cb4de93ba2c53'
  - '0x5345bb0044be83bf403c78601f3788cb3bda300f53eddfeab6fda4e60291bc02'
  is: []
  says: permit returns for a throwaway key's valid signature
  for:
  - what
- id: changed
  call: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x277ECc7ca9B57e56fb8C62388EC520c42351Ad2E'
  - '0x0000000000000000000000000000000000000001'
  - 1001
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xd8608c12654ee2d8af6f4408d68f494e3642bce4fcad9ba28e6cb4de93ba2c53'
  - '0x5345bb0044be83bf403c78601f3788cb3bda300f53eddfeab6fda4e60291bc02'
  reverts_with: '0xddafbaef'
  says: the same call with a changed value reverts
  for:
  - what
- id: changed-stub
  call: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x277ECc7ca9B57e56fb8C62388EC520c42351Ad2E'
  - '0x0000000000000000000000000000000000000001'
  - 1001
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xd8608c12654ee2d8af6f4408d68f494e3642bce4fcad9ba28e6cb4de93ba2c53'
  - '0x5345bb0044be83bf403c78601f3788cb3bda300f53eddfeab6fda4e60291bc02'
  reverts_with: '0xddafbaef'
  override:
    '0x277ecc7ca9b57e56fb8c62388ec520c42351ad2e':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the changed-value call still reverts when the owner address holds code that returns the ERC-1271 magic value
  for:
  - what
- id: approve-call
  call: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1000
  from: '0xf68f06a531a34825cc99074792f4437a6d1386b0'
  is: true
  says: approve returns true when called by the account owner() returns
  for:
  - notes
- id: owner
  call: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  fn: owner()(address)
  is: '0xF68f06a531a34825cc99074792F4437a6d1386B0'
  says: owner() returns this account
  for:
  - notes
- id: supply
  call: '0xb5accda1b5d9191af97b542b658b1ecbbf970f21'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000
  says: totalSupply() returns 10000000000000000000000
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
- who: r-0xb5accda1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording only: title and what-happens never say that permit fails for a holder with code while approve
    still works; the failure is stated only in the pattern line'
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit compares the returned address with owner; the direct approve call
    sets the same allowance.; the refuter was agree, with these remarks the reader accepted as wording or stated
    limits: wording only: title and what-happens never say that permit fails for a holder with code while approve
    still works; the failure is stated only in the pattern line.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-cmp/permit-call (ERC20.sol:448,454) show ecrecover-precompile recovery compared to owner; approve-act (203) is the direct twin; valid/changed/changed-stub show permit live, no ERC-1271."
  claims: "d7f5dfc3990520c0e74e491a66b4f916b27091a0fd4ceb3e16eab6c8378af3ee"
related: []
---

## What happens

permit passes the signed digest to address 1 and compares the returned address with owner. The holder's direct approve call is declared and stores the allowance. permit returns for a valid signature and reverts on a changed value, also with ERC-1271 code at owner.

## Evidence

- [permit](https://etherscan.io/address/0xb5accda1b5d9191af97b542b658b1ecbbf970f21#code) compares the address returned by the call to address 1 with owner and then stores the allowance.
- [approve](https://etherscan.io/address/0xb5accda1b5d9191af97b542b658b1ecbbf970f21#code) stores the allowance for the caller.

## Reviewer notes

### Mechanism

permit-body, permit-call and permit-cmp: permit calls address 1 and compares the returned address with owner; permit-deadline reverts past the deadline; permit-act stores the allowance. approve-head and approve-act: approve stores the allowance for the caller. valid, changed and changed-stub: a valid signature passes, a changed value reverts, and code at owner returning the ERC-1271 magic value leaves the revert unchanged; no-1271 shows no ERC-1271 selector in the runtime code. supply: totalSupply() reads 10000000000000000000000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Other signed functions of the contract were not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
