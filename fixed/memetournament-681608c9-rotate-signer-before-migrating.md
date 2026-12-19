---
id: memetournament-681608c9-rotate-signer-before-migrating
format: 2
title: Role signer keys must be replaced before their account takes real code
status: candidate
severity: INFORMATIONAL
justification: A role holder whose account takes real code stops being recovered; updateRole can replace the role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  name: MemeTournament
  code: verified
  code_url: https://etherscan.io/address/0x681608c93c587424b017efe2fc646d0cfbb3268f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move the role to a new signer with updateRole before the signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  file: MemeTournament.sol
  line: 1218
  has: contract MemeTournament is AccessControl
  says: the contract is named MemeTournament
  for:
  - name
  - what
- id: recover
  source: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  file: MemeTournament.sol
  lines:
  - 1786
  - 1798
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: __deriveSigner recovers the signer with ECDSA.recover and returns it
  for:
  - evidence-1
  - justification
  - what
- id: part
  source: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  file: MemeTournament.sol
  line: 1612
  has: require(isOperatorInRole(signer, ROLE_PARTICIPATION_MANAGER), "access denied");
  says: participate requires the recovered signer to hold the participation role
  for:
  - evidence-2
  - what
- id: claim
  source: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  file: MemeTournament.sol
  line: 1679
  has: require(isOperatorInRole(signer, ROLE_REWARD_MANAGER), "access denied");
  says: claim requires the recovered signer to hold the reward role
  for:
  - what
- id: updaterole
  source: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  file: MemeTournament.sol
  line: 1047
  has: userRoles[operator] = evaluateBy(msg.sender, userRoles[operator], role);
  says: updateRole assigns a role to an operator
  for:
  - action
  - justification
- id: guard
  source: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  file: MemeTournament.sol
  line: 1044
  has: require(isSenderInRole(ROLE_ACCESS_MANAGER), "access denied");
  says: updateRole requires its caller to hold ROLE_ACCESS_MANAGER
  for:
  - action
- id: grant
  logs: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  topic: '0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f'
  topics:
  - '0x000000000000000000000000cd316752ef2a1af72c3431817f30d7156b0d78e7'
  - '0x0000000000000000000000004c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3'
  from: 21744473
  to: 21744473
  count: 1
  says: in block 21,744,473 a RoleUpdated log set a role for 0x4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3
  for:
  - what
- id: roles
  call: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  fn: userRoles(address)(uint256)
  args:
  - '0x4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3'
  is: '786432'
  says: at the block the role bits of that account are 786432, the sum of the two role constants
  for:
  - what
- id: code
  code: '0x4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3'
  is: empty
  says: that account has no code
  for:
  - what
- id: nonce
  nonce: '0x4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3'
  is: 0
  says: that account has sent no transactions
  for:
  - what
- id: pconst
  source: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  file: MemeTournament.sol
  line: 1277
  has: uint32 public constant ROLE_PARTICIPATION_MANAGER = 0x0004_0000;
  says: the participation role constant is 0x40000
  for:
  - what
- id: rconst
  source: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  file: MemeTournament.sol
  line: 1286
  has: uint32 public constant ROLE_REWARD_MANAGER = 0x0008_0000;
  says: the reward role constant is 0x80000
  for:
  - what
- id: g-access
  call: '0x681608c93c587424b017efe2fc646d0cfbb3268f'
  fn: isOperatorInRole(address,uint256)(bool)
  args:
  - '0xcd316752ef2a1af72c3431817f30d7156b0d78e7'
  - '0x8000000000000000000000000000000000000000000000000000000000000000'
  is: true
  says: one account, the one that set the signer's role, reads as holding the access-manager role at the block
  for:
  - action
- id: g-code
  code: '0xcd316752ef2a1af72c3431817f30d7156b0d78e7'
  is: empty
  says: that account has no code
  for:
  - action
- id: g-nonce
  nonce: '0xcd316752ef2a1af72c3431817f30d7156b0d78e7'
  is: 69
  says: that account has sent 69 transactions
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x681608c9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''participation and reward roles'' needs reads of the role constants (262144, 524288);
    action: add a check that an access-manager holder exists (granter 0xcd31... EOA with all bits) (the card was
    edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate: the signer is recovered with ECDSA and participate and claim require
    the recovered account to hold a role; the refuter objected only to wording (role constants and the action''s
    reach), which the author fixed with checks; who else may call updateRole is under Questions.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: __deriveSigner (MemeTournament.sol:1786-1798) is only ECDSA.recover; participate:1612 and claim:1679 require the role; roles, code and nonce reads back the holder text."
  claims: "a07a4624200a2bb479cd4d65b78d97be20ae3f76737b558849ddf040a8f7ba0e"
related: []
---

## What happens

MemeTournament accepts a participate or claim signature recovered with ECDSA from an account holding the matching role. One account holds both roles at the block, has no code and has sent no transactions.

## Evidence

- [__deriveSigner](https://etherscan.io/address/0x681608c93c587424b017efe2fc646d0cfbb3268f#code) recovers the signer with ECDSA.recover.
- [participate](https://etherscan.io/address/0x681608c93c587424b017efe2fc646d0cfbb3268f#code) requires the recovered signer to hold the participation role.

## Reviewer notes

### Mechanism

__deriveSigner (recover) returns the ECDSA-recovered address; participate (part) and claim (claim) require it to hold a role. The RoleUpdated log (grant) shows the role grant to the signer read; roles reads its role bits at the block; code and nonce read that account. updateRole (updaterole) changes roles when its guard (guard) passes. g-access, g-code and g-nonce read the account that set the signer's role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the whole of __deriveSigner (recover) is the ECDSA.recover call and returns it.

### Questions

- Who holds the role needed to call updateRole at the block (the guard line requires it) is not read; the reach of that account to the setter is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
