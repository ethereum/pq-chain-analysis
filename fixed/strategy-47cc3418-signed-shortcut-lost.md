---
id: strategy-47cc3418-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover and matches the owner; approve is a separate direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  name: Strategy
  code: verified
  code_url: https://etherscan.io/address/0x47cc34188a2869daa1ce821c8758aa8442715831#code
  copies: 2
  family: 9e22fdf255304d16559da2d9c1d75cdc
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  file: '@yield-protocol/strategy-v2/contracts/Strategy.sol'
  says: the contract declaration line names it Strategy
  line: 28
  has: contract Strategy is AccessControl, ERC20Rewards {
  for:
  - name
- id: permit-header
  source: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  says: the signed function is declared on this line
  line: 55
  has: function permit(
  for:
  - what
- id: permit-body
  source: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  says: the whole function body recovers the signer with ecrecover
  lines:
  - 55
  - 84
  has: address signer = ecrecover(hash, v, r, s);
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  says: the recovered address must be non-zero and equal the owner argument
  line: 79
  has: signer != address(0) && signer == owner,
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  says: a matching signature sets the allowance
  line: 83
  has: _setAllowance(owner, spender, amount);
  for:
  - what
- id: approve-header
  source: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20.sol'
  says: the direct function is declared on this line
  line: 69
  has: function approve(address spender, uint wad)
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20.sol'
  says: approve sets the allowance of the caller for the spender
  line: 70
  has: return _setAllowance(msg.sender, spender, wad);
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  has: 1626ba7e
  absent: true
  says: the runtime code carries no 1626ba7e (ERC-1271 isValidSignature) value
  for:
  - what
- id: supply
  call: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  fn: totalSupply()(uint256)
  args: []
  is: 109024085413335213129
  says: totalSupply() reads 109024085413335213129
  for:
  - what
- id: permit-valid
  call: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf42b5DC5B6E7D1ce5FD397B08d6486e7317f8a3F'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xac434bdc3822ead89f8f8c2efeed8bcb44a87c4d43c08fa98a80d1d7736ae8ad'
  - '0x0f0b949142a1bdf16911be1e04fde2c4765c608ccd7f384442a2be978556d748'
  is: ''
  says: a permit signed by a fresh key for its own address with nonce 0 returns without reverting
  for:
  - what
- id: permit-changed
  call: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf42b5DC5B6E7D1ce5FD397B08d6486e7317f8a3F'
  - '0x2222222222222222222222222222222222222222'
  - '1001'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xac434bdc3822ead89f8f8c2efeed8bcb44a87c4d43c08fa98a80d1d7736ae8ad'
  - '0x0f0b949142a1bdf16911be1e04fde2c4765c608ccd7f384442a2be978556d748'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with the amount changed reverts with the contract's message
  for:
  - what
- id: permit-stub
  call: '0x47cc34188a2869daa1ce821c8758aa8442715831'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf42b5DC5B6E7D1ce5FD397B08d6486e7317f8a3F'
  - '0x2222222222222222222222222222222222222222'
  - '1001'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xac434bdc3822ead89f8f8c2efeed8bcb44a87c4d43c08fa98a80d1d7736ae8ad'
  - '0x0f0b949142a1bdf16911be1e04fde2c4765c608ccd7f384442a2be978556d748'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0xf42b5dc5b6e7d1ce5fd397b08d6486e7317f8a3f':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with the owner address holding code that returns the ERC-1271 magic value, the changed-amount call still
    reverts with the same message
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
- who: r-0x47cc3418, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ecrecover and matches the owner; approve is a separate
    direct call.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: whole-function source check has ecrecover(, own check for the signer == owner line, act lines for permit (_setAllowance) and the direct approve (header + act), no-1271 bytecode absence plus permit-stub differential, permit-valid shows the path runs (live read, guards in body), supply read matches."
  claims: "69804b1de811f062ed75c25bd12cfea484246c1faac346821b7e9bff67d75d7e"
related: []
---

## What happens

permit recovers the signer with ecrecover and sets the allowance if it equals the owner. ERC-1271 is not asked of the owner; a direct approve is declared. totalSupply() reads 109024085413335213129; a valid permit runs, a changed amount reverts.

## Evidence

- [permit](https://etherscan.io/address/0x47cc34188a2869daa1ce821c8758aa8442715831#code) recovers with ecrecover and requires the signer to equal the owner.
- [approve](https://etherscan.io/address/0x47cc34188a2869daa1ce821c8758aa8442715831#code) sets the caller's allowance for the spender in one direct call.

## Reviewer notes

### Mechanism

permit-body recovers the signer; permit-compare compares it with the owner argument; permit-act sets the allowance. approve-act is the direct twin. permit-valid and permit-changed show the function runs for a matching signature and refuses a changed one; permit-stub repeats the refusal with ERC-1271-answering code at the owner; no-1271 reads the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a guard that closes permit: permit-body shows the guards on the function (deadline and nonce in its own body); permit-valid shows it runs with a maximal deadline.
- Ruled out: an ERC-1271 branch: no-1271 and permit-stub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
