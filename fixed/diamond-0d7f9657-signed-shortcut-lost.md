---
id: diamond-0d7f9657-signed-shortcut-lost
format: 2
title: Share holders whose accounts take real code lose this strategy's permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d7f965734058c1bde29cbead39324987071b841'
  name: Diamond
  code: verified
  code_url: https://etherscan.io/address/0x0d7f965734058c1bde29cbead39324987071b841#code
  copies: 6
  family: 19a96868bc855f4c7c39eceb4bf7f7fc
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders by a direct call, not permit, before moving their accounts to real
  code.
evidence_level: source
checks:
- id: libconst
  source: '0x0d7f965734058c1bde29cbead39324987071b841'
  file: Diamond.sol
  line: 993
  has: 0x356E5e8637531d2F32b561dd44c309f2e7157C66;
  says: the library address is a constant in the strategy's code
  for:
  - evidence-2
  - upgradeable
  - what
- id: fallback
  source: '0x0d7f965734058c1bde29cbead39324987071b841'
  file: Diamond.sol
  line: 1317
  has: let result := delegatecall(
  says: the fallback delegatecalls calls the strategy does not define to the library
  for:
  - evidence-2
  - what
- id: libconst-bc
  bytecode: '0x0d7f965734058c1bde29cbead39324987071b841'
  has: 356e5e8637531d2f32b561dd44c309f2e7157c66
  says: the running code holds the library address
  for:
  - evidence-2
  - upgradeable
- id: nopermit-here
  selector: '0x0d7f965734058c1bde29cbead39324987071b841'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: permit is not defined by the strategy itself, so it reaches the library through the fallback
  for:
  - notes
- id: permit-sel
  selector: '0x356e5e8637531d2f32b561dd44c309f2e7157c66'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the library defines permit
  for:
  - notes
- id: permit-rec
  source: '0x356e5e8637531d2f32b561dd44c309f2e7157c66'
  file: BaseLibrary.sol
  line: 3093
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x356e5e8637531d2f32b561dd44c309f2e7157c66'
  file: BaseLibrary.sol
  line: 3118
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must equal the owner named
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x356e5e8637531d2f32b561dd44c309f2e7157c66'
  file: BaseLibrary.sol
  line: 3088
  has: 'require(deadline >= block.timestamp, "ERC20: PERMIT_DEADLINE_EXPIRED");'
  says: the only other guard on permit is the signer's own deadline
  for:
  - notes
- id: approve
  source: '0x356e5e8637531d2f32b561dd44c309f2e7157c66'
  file: BaseLibrary.sol
  line: 2827
  has: _approve(msg.sender, spender, amount);
  says: approve sets the same allowance by a direct call from the owner
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x356e5e8637531d2f32b561dd44c309f2e7157c66'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271b
  bytecode: '0x356e5e8637531d2f32b561dd44c309f2e7157c66'
  has: 0b135d3f
  absent: true
  says: nor its shifted form
  for:
  - evidence-1
  - what
- id: redeem
  source: '0x356e5e8637531d2f32b561dd44c309f2e7157c66'
  file: BaseLibrary.sol
  line: 1882
  has: _withdraw(receiver, owner, assets, shares);
  says: share holders take their deposits back through withdraw and redeem
  for:
  - notes
- id: code-l
  code: '0x356e5e8637531d2f32b561dd44c309f2e7157c66'
  is: contract
  says: the library has code at the block, so permit can run
  for:
  - notes
- id: supply
  storage: '0x0d7f965734058c1bde29cbead39324987071b841'
  slot: '0xd2841a5d2692465040bd5e06a6f3b37483952c866e0f304dc0e03f76a1f8a0b2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no shares are outstanding at the block (raw totalSupply in the strategy's storage struct)
  for:
  - what
- id: setup
  storage: '0x0d7f965734058c1bde29cbead39324987071b841'
  slot: '0xd2841a5d2692465040bd5e06a6f3b37483952c866e0f304dc0e03f76a1f8a0b1'
  is: '0x795374726174656779204578616d706c65000000000000000000000000000022'
  says: the strategy's storage was set up at this address (its share name is stored)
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
- who: r-0d7f9657, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Diamond example strategy that delegates every call it does not define to the BaseLibrary at a
    constant address (0x356e5e86): permit requires ecrecover == owner, approve the direct twin, live; set up at
    this address (share name stored), no shares at the block. Kept as a card per the coordinator''s ruling (its
    clones were not read). PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no
    corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fallback delegates to a constant library whose permit requires ecrecover == owner (3079-3125); approve direct; supply slot 0 and name stored at the block"
  claims: "71e2b7fc7439e924f4abfd83e014b1ae814de8a849a5451b42b2ab357e2b85ca"
related: []
---

## What happens

This strategy forwards calls it lacks to a fixed library whose permit sets a share allowance only if the recovered signer is the owner. No shares exist at the block. A holder whose account takes real code loses permit but can still approve directly; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x356e5e8637531d2f32b561dd44c309f2e7157c66#code) recovers the signer with ecrecover and requires it to equal the owner; the library has no ERC-1271 path.
- [The strategy](https://etherscan.io/address/0x0d7f965734058c1bde29cbead39324987071b841#code) delegates to that library at an address fixed in its code, so the check cannot be changed.

## Reviewer notes

### Mechanism

The strategy (Diamond) defines only its hooks and getters; its fallback delegatecalls other selectors to the library at the constant 0x356E5e86 (Diamond.sol 992-993, 1309-1336). The library's permit (BaseLibrary.sol 3079-3124) checks the deadline, recovers the EIP-712 Permit digest with ecrecover, increments the owner's nonce and requires the recovered address to be non-zero and equal to owner, then sets the allowance in the strategy's storage. No pause, cap or phase guards permit. approve (2826-2829) sets the same allowance from msg.sender. The library address cannot be changed: it is a compile-time constant in the strategy, which has no setter for it. At the block the struct is set up here and raw totalSupply is 0; permit still runs.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: none in permit (3079-3124), and neither 0x1626ba7e nor 0x0b135d3f is in the library's runtime code.
- Ruled out: a signature another party already relied on: a permit only sets an allowance, which the owner can also set or revoke by approve.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, called with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
