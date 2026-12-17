---
id: memetournament-85d63914-rotate-signer-before-migrating
format: 2
title: MemeTournament signer keys must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a role signer moves to real code; the access manager can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  name: MemeTournament
  code: verified
  code_url: https://etherscan.io/address/0x85d639140549441b252f42ea4a8173eeb26760fc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signing roles to a new key with updateRole before 0x4c0bc5f9…8ee3 or the deployer moves its account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  file: MemeTournament.sol
  line: 1802
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: the signed message's signer is recovered with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: part
  source: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  file: MemeTournament.sol
  line: 1620
  has: require(isOperatorInRole(signer, ROLE_PARTICIPATION_MANAGER), "access denied");
  says: participate requires the recovered signer to hold the participation role
  for:
  - evidence-1
  - justification
  - what
- id: reward
  source: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  file: MemeTournament.sol
  line: 1687
  has: require(isOperatorInRole(signer, ROLE_REWARD_MANAGER), "access denied");
  says: claim requires the recovered signer to hold the reward role
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  file: MemeTournament.sol
  lines:
  - 1042
  - 1047
  has: userRoles[operator] = evaluateBy(msg.sender, userRoles[operator], role);
  says: updateRole sets another address's roles
  for:
  - action
  - evidence-2
  - justification
- id: mgrcheck
  source: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  file: MemeTournament.sol
  line: 1044
  has: require(isSenderInRole(ROLE_ACCESS_MANAGER), "access denied");
  says: only a caller with the access manager role can call updateRole
  for:
  - action
  - evidence-2
  - justification
- id: deployer-roles
  call: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  fn: userRoles(address)(uint256)
  args:
  - '0xcd316752ef2a1af72c3431817f30d7156b0d78e7'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the deployer holds every role, including access manager, participation and reward
  for:
  - action
  - evidence-2
- id: deployer-eoa
  code: '0xcd316752ef2a1af72c3431817f30d7156b0d78e7'
  is: empty
  says: the deployer's account has no code at the block
  for:
  - evidence-2
- id: deploy
  tx: '0xbed091476c170a5984f3c239fd0a9b66d821cd9c60c90726d20c58827e4adaa4'
  ok: true
  says: the creation transaction of this contract, sent by the deployer
  for:
  - notes
- id: mcft-bal
  call: '0xcf86f09accd244e3c81ec2bc335c53939ee0248e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x85d639140549441b252f42ea4a8173eeb26760fc'
  is: '0'
  says: the contract holds no MCFT
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x85d639140549441b252f42ea4a8173eeb26760fc'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: nextid
  call: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  fn: nextId()(uint96)
  is: '1'
  says: nextId is still 1
  for:
  - notes
- id: signer-roles
  call: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  fn: userRoles(address)(uint256)
  args:
  - '0x4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3'
  is: '786432'
  says: '0x4c0bc5f9... holds 0xc0000: the participation and reward roles, nothing else'
  for:
  - action
  - evidence-3
  - what
- id: signer-eoa
  code: '0x4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - evidence-3
- id: grant-log
  logs: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  topic: '0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f'
  from: 17662815
  to: 17662815
  count: 1
  has: 4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3
  says: the deployer granted both signing roles to 0x4c0bc5f9... in block 17,662,815
  for:
  - evidence-3
- id: old-signer-roles
  call: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  fn: userRoles(address)(uint256)
  args:
  - '0x208c27ac2a666652fbbd4fb055c86308a83e0a38'
  is: '0'
  says: the earlier signing key 0x208c27ac... holds no role at the block
  for:
  - notes
- id: revoke-log
  logs: '0x85d639140549441b252f42ea4a8173eeb26760fc'
  topic: '0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f'
  from: 17662811
  to: 17662811
  count: 1
  has: 208c27ac2a666652fbbd4fb055c86308a83e0a38
  says: the deployer revoked the earlier signing key's roles in block 17,662,811
  for:
  - notes
- id: grant-tx
  tx: '0xb88e596581bd8f16297067a53360ef64b70926f0095927e07d97926f13aae0af'
  ok: true
  says: the transaction that granted the signing roles succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-85d63914, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: MemeTournament participate and claim check signers with plain ECDSA (line
    1802), no ERC-1271; signing keys 0x4c0b…8ee3 and the deployer 0xcd31…78e7 (all roles, no code) can be rotated
    with updateRole. Author resolved the role-holder question from node reads; refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: participate/claim require an ECDSA signer with roles 0x40000/0x80000 (lines 1620, 1687); 0x4c0bc5f9 holds 0xc0000, no code; deployer EOA holds full mask, updateRole rotates"
  claims: "256d830adb42c19f3e6be514a8c2a701986d9d88ab338266098959d89734a6d6"
related: []
---

## What happens

MemeTournament lets an NFT owner enter a tournament or claim a reward only with an ECDSA signature from a key holding the participation or reward role; one key outside the deployer holds both. A role key whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [participate and claim](https://etherscan.io/address/0x85d639140549441b252f42ea4a8173eeb26760fc#code) recover the EIP-712 signer with ECDSA and require it to hold the participation or reward role.
- [updateRole](https://etherscan.io/address/0x85d639140549441b252f42ea4a8173eeb26760fc#code) lets the access manager grant roles; the deployer, an account without code, holds every role.
- [Role grant](https://etherscan.io/tx/0xb88e596581bd8f16297067a53360ef64b70926f0095927e07d97926f13aae0af): the deployer gives both signing roles to 0x4c0bc5f9…8ee3, an account without code.

## Reviewer notes

### Mechanism

participate (line 1600) and claim (line 1666) build an EIP-712 digest and recover its signer with OpenZeppelin ECDSA.recover in __deriveSigner (line 1802), a plain ecrecover with no ERC-1271 branch. participate requires the signer to hold ROLE_PARTICIPATION_MANAGER (line 1620), claim ROLE_REWARD_MANAGER (line 1687). Roles live in userRoles; the constructor gives the deployer every bit (line 999). updateRole (lines 1042-1047) lets any holder of ROLE_ACCESS_MANAGER set another address's roles, by a direct call that needs no signature. At block 26,438,999 the deployer 0xcd316752ef2a1af72c3431817f30d7156b0d78e7 (creation transaction 0xbed09147...) has no code and holds the full mask, so it can grant both roles to a new key. The contract holds 0 MCFT and 0 ETH; nextId is still 1 and tournament 1 has no participants. Role changes (RoleUpdated): block 17,641,173 features set to 1; 17,641,180 0x208c27ac... granted 0xc0000; 17,662,811 its roles revoked; 17,662,815 0x4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3 granted 0xc0000. At the block that key holds 0xc0000, has no code and nonce 0 (a signing-only key).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: __deriveSigner calls ECDSA.recover only (line 1802), and participate and claim compare the result only with userRoles (lines 1620, 1687).
- Ruled out: a proxy or unused implementation: the address is not a proxy and is itself the deployed contract (creation transaction 0xbed091476c170a5984f3c239fd0a9b66d821cd9c60c90726d20c58827e4adaa4).
- Ruled out: a key already with code: the deployer that holds every role has no code at the block.
- Ruled out: a fixed gas amount: the recovery goes through Solidity's ecrecover, which forwards all gas.
- Ruled out: cancelAuthorization by signature checks the authorizer's own key, but cancelAuthorization(bytes32) does the same by a direct call.
- Ruled out: the earlier signing key 0x208c27ac2a666652fbbd4fb055c86308a83e0a38: revoked in block 17,662,811 and holds no role at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
