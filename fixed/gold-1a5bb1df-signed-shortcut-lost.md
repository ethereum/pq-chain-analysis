---
id: gold-1a5bb1df-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit but the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a5bb1df6256433a433cb919303ad1ee8e4e76c4'
  name: GOLD
  code: verified
  code_url: https://etherscan.io/address/0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36#code
  proxy_of: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  copies: 4
  family: 84b807a3d84a7b7fdb4ae1220af1534a
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders who sign permits: approve the spender directly, or keep the account on a plain key or an EIP-7702
  delegation.'
evidence_level: source
checks:
- id: impl
  storage: '0x1a5bb1df6256433a433cb919303ad1ee8e4e76c4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  says: the EIP-1967 implementation slot of the address holds the implementation whose source is cited
  for:
  - notes
- id: supply
  call: '0x1a5bb1df6256433a433cb919303ad1ee8e4e76c4'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: permit
  source: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner, then approves
  for:
  - evidence-1
  - justification
  - what
- id: permit-head
  source: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: the signed function is permit
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  says: the implementation code does not contain the ERC-1271 selector
  has: 1626ba7e
  absent: true
  for:
  - justification
  - what
- id: stub-permit
  call: '0x1a5bb1df6256433a433cb919303ad1ee8e4e76c4'
  data: '0xd505accf000000000000000000000000555555555555555555555555555555555555555500000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da'
  reverts_with: '0x4b800e4600000000000000000000000015d20b75ef6c9517998983885786e8ae982c53c10000000000000000000000005555555555555555555555555555555555555555'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: permit with an owner address holding code that returns the ERC-1271 magic value, signed by another key,
    reverts with the signer mismatch
  for:
  - what
- id: approve-head
  source: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 150
  has: function approve(address spender, uint256 value)
  says: approve is a direct function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 152
  has: _approve(owner, spender, value);
  says: approve calls _approve for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x1a5bb1df6256433a433cb919303ad1ee8e4e76c4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x5555555555555555555555555555555555555555'
  is: true
  says: approve from an address returns true
  for:
  - action
  - what
- id: recover
  source: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recover calls ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals owner
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: permit then approves
  for:
  - what
- id: name
  source: '0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36'
  file: gold/contracts/GOLD.sol
  line: 10
  has: contract GOLD is
  says: the contract name
  for:
  - name
- id: plain-permit
  call: '0x1a5bb1df6256433a433cb919303ad1ee8e4e76c4'
  data: '0xd505accf000000000000000000000000555555555555555555555555555555555555555500000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001ce7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da'
  reverts_with: '0x4b800e4600000000000000000000000015d20b75ef6c9517998983885786e8ae982c53c10000000000000000000000005555555555555555555555555555555555555555'
  says: the same permit call with no code at the owner address reverts with the same signer mismatch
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
- who: r-0x1a5bb1df, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit but the direct approve
    call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit lines 49-72 recover via ECDSA.recover/ecrecover and revert unless signer == owner (line 67); no 1626ba7e in bytecode; direct approve call returns true; supply 0 read."
  claims: "1d2fcefdcb8be17e50013d2724eae708d9c0cf96fcc9b6ee714ef4f7b0fd0f4b"
related: []
---

## What happens

permit recovers the signer with ECDSA and compares it with the owner argument, then approves. The code has no ERC-1271 selector; permit with an owner holding code that returns the magic value reverts the same as without. The holder's direct approve call still works. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36#code) recovers the signer with ECDSA and compares it with the owner.
- [approve](https://etherscan.io/address/0x9886d1ad68f7f969ec8757ca31f4bf5b14818c36#code) sets the allowance by a direct call.

## Reviewer notes

### Mechanism

permit (permit, permit-head, compare, permit-act) recovers via ECDSA (recover) and requires the signer to equal owner before approving. no1271, stub-permit and plain-permit show no ERC-1271 branch. approve-head and approve-act show the direct approval.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 branch: no1271 reads the code without selector 1626ba7e; stub-permit and plain-permit give the same revert.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
