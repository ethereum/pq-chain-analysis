---
id: baseerc20-ab6aa8a6-signed-shortcut-lost
format: 2
title: Permit approval checks an ecrecover signature against the owner
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the signer with ecrecover and compares it with owner; approve sets an allowance for
  the caller.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  name: BaseERC20
  code: verified
  code_url: https://etherscan.io/address/0xab6aa8a6eafc8572b27a26b9c6892af45274e94f#code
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
- id: decl
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: contract BaseERC20 is IERC20, Permittable
  says: the contract declaration line
  line: 406
  for:
  - name
- id: permit-head
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: function permit(
  says: permit is declared here
  line: 659
  for:
  - what
- id: permit-body
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: _permit(
  says: permit calls _permit and then _approve
  lines:
  - 659
  - 680
  for:
  - notes
- id: permit-act
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: _approve(owner, spender, value);
  says: permit sets the allowance of owner for spender
  line: 679
  for:
  - notes
- id: recover-head
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: function _permit(
  says: _permit is declared here
  line: 344
  for:
  - notes
- id: recover-body
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: ecrecover(
  says: _permit recovers the signer with ecrecover
  lines:
  - 344
  - 394
  for:
  - justification
  - what
- id: recover-line
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the signature is recovered here
  line: 387
  for:
  - evidence-1
- id: compare
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: recoveredAddress != address(0) && owner == recoveredAddress,
  says: the recovered address must equal owner
  line: 390
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: deadline == 0 || deadline >= block.timestamp,
  says: a deadline of 0 or one not before the block time passes
  line: 357
  for:
  - notes
- id: nonce
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: permitNonces[owner]++,
  says: the owner's nonce is part of the signed digest and increases
  line: 381
  for:
  - notes
- id: approve-head
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: function approve(
  says: approve is declared here
  line: 549
  for:
  - what
- id: approve-act
  source: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  file: BaseERC20.sol
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance
  line: 556
  for:
  - justification
  - what
- id: no1271
  selector: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: supply
  call: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: totalSupply() reads 0
  for:
  - what
- id: nonce0
  call: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  fn: permitNonces(address)(uint256)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: '0'
  says: the throwaway owner's nonce reads 0
  for:
  - notes
- id: valid
  call: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '0'
  - '27'
  - '0x0dcde2452fb0a2908cb0520136c34f2b9b9a6e82e984db44a7551c8843a0253c'
  - '0x32bb051a66229e610ef11fbe298fa5e4e63bc50d711b7ae8b3be547b1f8ea8a2'
  is: ''
  says: permit with a throwaway key's signature over value 1 returns without reverting
  for:
  - what
- id: changed
  call: '0xab6aa8a6eafc8572b27a26b9c6892af45274e94f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - '2'
  - '0'
  - '27'
  - '0x0dcde2452fb0a2908cb0520136c34f2b9b9a6e82e984db44a7551c8843a0253c'
  - '0x32bb051a66229e610ef11fbe298fa5e4e63bc50d711b7ae8b3be547b1f8ea8a2'
  reverts_with: 'Permittable: Signature invalid'
  says: 'the same call with value 2 reverts with Permittable: Signature invalid'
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
- who: r-0xab6aa8a6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the signer with ecrecover and compares it with owner; approve
    sets an allowance for the caller.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit->_permit recovers with ecrecover (BaseERC20.sol:387) and requires owner == recovered (:390); direct approve sets _approve(msg.sender,...) (:556); valid/changed show permit runs at the block."
  claims: "f01241fb2bd58e7a433104cd53ca365fec5ea65c3c5c22600bfdf7692a784814"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal owner. A throwaway key's signature over value 1 returns; the same call with value 2 reverts. totalSupply() reads 0. The runtime code has no isValidSignature(bytes32,bytes) selector. approve sets the caller's allowance.

## Evidence

- [permit and _permit](https://etherscan.io/address/0xab6aa8a6eafc8572b27a26b9c6892af45274e94f#code) recover with ecrecover and compare the result with owner.

## Reviewer notes

### Mechanism

permit-head, permit-body and permit-act show permit calling _permit then _approve; recover-line and compare show the recovery and comparison; deadline and nonce show the guards; valid and changed show the call runs for a matching signature; approve-head and approve-act show the direct call; supply reads the state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a selector read (no1271) finds no isValidSignature(bytes32,bytes) selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
