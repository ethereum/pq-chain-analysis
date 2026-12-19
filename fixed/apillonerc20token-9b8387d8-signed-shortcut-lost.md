---
id: apillonerc20token-9b8387d8-signed-shortcut-lost
format: 2
title: Permit checks the owner's signature by ECDSA recovery
status: candidate
severity: INFORMATIONAL
justification: Permit recovers the signer with ECDSA and approve is a direct call for the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  name: ApillonERC20Token
  code: verified
  code_url: https://etherscan.io/address/0x9b8387d83064d40e78396940e2544b8f646958f5#code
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
- id: permit-head
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: function permit(
  says: line 49 declares permit
  line: 49
  for:
  - what
- id: permit-body
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit body recovers the signer with ECDSA.recover
  lines:
  - 49
  - 68
  for:
  - evidence-1
  - justification
  - what
- id: recover-line
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: line 64 recovers the signer
  line: 64
  for:
  - notes
- id: compare
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: line 65 requires the recovered address to equal owner
  line: 65
  for:
  - evidence-1
  - what
- id: act
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: _approve(owner, spender, value);
  says: line 67 approves
  line: 67
  for:
  - what
- id: deadline
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: line 58 is the deadline guard
  line: 58
  for:
  - notes
- id: nonce
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: _useNonce(owner)
  says: line 60 uses the owner's nonce
  line: 60
  for:
  - notes
- id: approve-head
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: line 136 declares approve
  line: 136
  for:
  - what
- id: approve-act
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: _approve(owner, spender, amount);
  says: line 138 approves for the caller
  line: 138
  for:
  - justification
  - what
- id: mint
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: contracts/ApillonERC20Token.sol
  has: function mint(address to, uint256 amount) public onlyRole(CONTROLLER_ROLE) {
  says: line 32 declares mint with the role guard
  line: 32
  for:
  - notes
- id: name-line
  source: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  file: contracts/ApillonERC20Token.sol
  has: contract ApillonERC20Token is
  says: line 12 declares the contract
  line: 12
  for:
  - name
- id: no1271
  bytecode: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  has: 1626ba7e
  absent: true
  says: the runtime holds no 1626ba7e bytes
  for:
  - what
- id: supply
  call: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: paused
  call: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: paused reads false
  for:
  - what
- id: valid
  call: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  data: '0xd505accf000000000000000000000000c149a5aa23b60215743057d4e80e68bffb96c082000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b2a22c5d892ebf9739ee0fe80aacb103981319579ef60de5f8276727aa8acdbdd20fd16f2a43d2a33738900d4b5651a7e9776159ff5dd27e083a32068a562530f'
  is: 0x
  says: permit with a signature of a throwaway key returns
  for:
  - what
- id: changed
  call: '0x9b8387d83064d40e78396940e2544b8f646958f5'
  data: '0xd505accf000000000000000000000000c149a5aa23b60215743057d4e80e68bffb96c082000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b2a22c5d892ebf9739ee0fe80aacb103981319579ef60de5f8276727aa8acdbdd20fd16f2a43d2a33738900d4b5651a7e9776159ff5dd27e083a32068a562530f'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with a changed value reverts with that text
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
- who: r-0x9b8387d8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the signer with ECDSA and approve is a direct call for the
    same act. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the signer with ECDSA.recover and requires signer == owner (ERC20Permit.sol:64-65); approve (ERC20.sol:138) is the direct twin; valid/changed show permit runs."
  claims: "eddd7d415f030c5737d479cfc9617ab89a1a6e56dd47e0193ee4811f74511de4"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner, then approves. approve approves for the caller. Total supply reads 0 and paused reads false; permit returns for a valid signature and reverts for a changed value.

## Evidence

- [permit](https://etherscan.io/address/0x9b8387d83064d40e78396940e2544b8f646958f5#code) recovers the signer with ECDSA.recover and requires it to equal the owner.

## Reviewer notes

### Mechanism

permit-body recovers the signer; compare requires it equal owner; act approves; approve-act is the direct twin; no1271 reads no 1626ba7e bytes; valid and changed show the call runs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no1271 reads no 1626ba7e bytes and permit-body is the whole function.

### Questions

- Who holds the role that mint (check mint) requires was not read, so whether supply can rise is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
