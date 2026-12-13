---
id: ninjastaking-c4a23596-rotate-signer-before-migrating
format: 2
title: Operator key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The operator key must be replaced before its account takes real code, or the signed staking calls
  stop.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  name: NinjaStaking
  code: verified
  code_url: https://etherscan.io/address/0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c#code
  copies: 3
  family: 4e7d67c32512e407a3e305ced2a5322b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the operator role to a new key with grantRole and revoke the old one before the old key's account
  takes real code.
evidence_level: source
checks:
- id: named
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: contracts/NinjaStaking.sol
  line: 71
  has: contract NinjaStaking is
  says: the verified source names the contract NinjaStaking
  for:
  - name
- id: stake-recover
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: contracts/NinjaStaking.sol
  line: 309
  has: address signer = ECDSA.recover(configId, v, r, s);
  says: custom-lock staking recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: stake-role
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: contracts/NinjaStaking.sol
  line: 312
  has: if (!hasRole(OPERATOR_ROLE, signer)) {
  says: and reverts unless the signer holds the operator role
  for:
  - evidence-1
  - justification
  - what
- id: extend-recover
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: contracts/NinjaStaking.sol
  line: 486
  has: address signer = ECDSA.recover(configId, v, r, s);
  says: extending a lock recovers the signer with ECDSA
  for:
  - what
- id: extend-role
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: contracts/NinjaStaking.sol
  line: 488
  has: if (!hasRole(OPERATOR_ROLE, signer)) {
  says: and reverts unless the signer holds the operator role
  for:
  - what
- id: unlock-recover
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: contracts/NinjaStaking.sol
  line: 540
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the operator unlock recovers the signer with ECDSA
  for:
  - what
- id: unlock-role
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: contracts/NinjaStaking.sol
  line: 542
  has: if (!hasRole(OPERATOR_ROLE, signer)) {
  says: and reverts unless the signer holds the operator role
  for:
  - what
- id: no-1271
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: contracts/NinjaStaking.sol
  lines:
  - 306
  - 309
  has: Intentionally NOT ERC-1271 compatible
  says: the operator path is ECDSA only by design, with no ERC-1271 fallback
  for:
  - what
- id: ctor
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: contracts/NinjaStaking.sol
  lines:
  - 227
  - 229
  has: _grantRole(OPERATOR_ROLE, msg.sender);
  says: deployment grants the operator role to the deploying account
  for:
  - notes
- id: grant
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole writes the role and only the role's admin can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 135
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: revokeRole removes a member and only the role's admin can call it
  for:
  - action
  - evidence-2
  - what
- id: operator-role
  call: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: OPERATOR_ROLE()(bytes32)
  is: '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  says: the role the code checks is OPERATOR_ROLE
  for:
  - notes
- id: holds
  call: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x4ca7030386a57cb9810f0ca28d014193ae793415'
  is: true
  says: the deploying account holds the operator role at the block
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: admin-holds
  call: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4ca7030386a57cb9810f0ca28d014193ae793415'
  is: true
  says: the deploying account also holds DEFAULT_ADMIN_ROLE, so it can grant the operator role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - what
- id: key-code
  code: '0x4ca7030386a57cb9810f0ca28d014193ae793415'
  is: empty
  says: the account that holds the operator role has no code, so its signatures count today
  for:
  - action
  - evidence-2
  - what
- id: key-nonce
  nonce: '0x4ca7030386a57cb9810f0ca28d014193ae793415'
  is: 3
  says: and it is a live account that has sent transactions
  for:
  - notes
- id: refused
  call: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: stakeWithConfig(uint256[],uint256,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - - 1
  - 86400
  - 1
  - 2000000000
  - 27
  - '0x4e417f6cbea183eee7e7d24e8d673514d6f78f314da676b9480a44c87d1ffbbc'
  - '0x333967668c02b1520d509110601432e26bdc0a7fff4eee06b6ccea35610d3fde'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x4c2d4912'
  says: a valid signature from an account without the role is refused with InvalidOperatorSignature
  for:
  - evidence-1
- id: gate
  call: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: stakeWithConfig(uint256[],uint256,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - - 1
  - 86400
  - 1
  - 2000000000
  - 27
  - '0x4e417f6cbea183eee7e7d24e8d673514d6f78f314da676b9480a44c87d1ffbbc'
  - '0x333967668c02b1520d509110601432e26bdc0a7fff4eee06b6ccea35610d3fde'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c':
      stateDiff:
        '0x2a87a8048dd3fd1e37dd647affb6f4883e4d40423076733cc9122ac487d358af': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC721: transfer caller is not owner nor approved'
  says: with the role granted the same signature passes the gate, and the call fails later on the NFT transfer
  for:
  - notes
- id: norecover
  call: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: stakeWithConfig(uint256[],uint256,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - - 1
  - 86400
  - 1
  - 2000000000
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0xf645eedf'
  says: a signature that recovers nothing is refused, as an account with real code would give
  for:
  - evidence-1
  - what
- id: stakers
  call: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: getAllStakers()(address[])
  is: []
  says: no staker is registered at the block
  for:
  - evidence-3
  - whose
- id: nft-held
  call: '0x8c186802b1992f7650ac865d4ca94d55ff3c0d17'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  is: 0
  says: the contract holds none of the staking tokens at the block
  for:
  - evidence-3
- id: sel-stake
  selector: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: stakeWithConfig(uint256[],uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the custom-lock stake entry
  for:
  - what
- id: sel-extend
  selector: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: extendWithConfig(uint256[],uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the extend entry
  for:
  - what
- id: sel-unlock
  selector: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  fn: unlockWithOperatorPermit(uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has the operator unlock entry
  for:
  - what
- id: no-proxy
  storage: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so no upgrade replaces this code
  for:
  - notes
- id: gas
  bytecode: '0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c'
  has: 60015afa
  says: the recovery is the precompile called with all remaining gas, not a fixed amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r2-c4a23596, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-70, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NinjaStaking (verified, 16,498 bytes): stakeWithConfig, extendWithConfig and unlockWithOperatorPermit
    recover with ECDSA and require hasRole(OPERATOR_ROLE, signer); the role is held by 0x4ca70303...3415, an account
    with no code and nonce 3, which also holds DEFAULT_ADMIN_ROLE and can grant the role to a new key. Kept PQ-17,
    INFORMATIONAL, impact liveness, whose users (the stakers'' tokens are what the custom-period paths move): plain
    stake, unstake and extend need no signature, the contract holds nothing and has no stakers at the block, so
    only the custom-period and operator paths die when the key''s account takes real code. Fix: grant the role to
    a new key before the holder''s account takes real code. Corrections from the first refuter: the first sentence
    now says a custom-period extension rather than extending, and the mechanism says plain stake, unstake and extend
    need no signature; the second refuter agreed. The row was reopened once to add value.whose, which the gate needs
    on a confirmed card.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-runs: the three source sites that recover with ECDSA and check OPERATOR_ROLE, the role constant, the holder's empty code and nonce, its DEFAULT_ADMIN_ROLE, a refused signature from a key without the role and an accepted one with the role slot set, a zero-recovery revert, the plain unsigned calls, the empty staker set and holdings, the empty EIP-1967 slot and the all-gas ecrecover. PQ-17 INFORMATIONAL follows: a role-held signer key its holder must rotate before migrating."
  claims: "4d31945b634e2ac55d09e4dfb18d993ff45f6e2f2041d80ac99533042cd63e79"
related: []
---

## What happens

Custom-period staking, a custom-period extension and an operator unlock need a signature from a key holding the operator role. The role is held by an account with no code at the block. If it takes real code, those calls revert until the role moves to a new key; an EIP-7702 delegation still works.

## Evidence

- [stakeWithConfig](https://etherscan.io/address/0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c#code) recovers with ECDSA and requires the operator role; a valid signature from another key is refused.
- [0x4ca7…3415](https://etherscan.io/address/0x4ca7030386a57cb9810f0ca28d014193ae793415) holds the operator role and has no code at the block; grantRole can give the role to another key.
- [The contract](https://etherscan.io/address/0xc4a23596c27e1fe16b55d263bfa0bd8f15bcd92c#code) holds nothing at the block: no staker is registered and it holds none of the staking tokens.

## Reviewer notes

### Mechanism

stakeWithConfig (NinjaStaking.sol 269-320), extendWithConfig (453-500) and unlockWithOperatorPermit (512-555) build an EIP-712 digest over the caller, the lock parameters and the caller's nonce (303, 483, 537) and recover the signer with ECDSA.recover (309, 486, 540), then revert with InvalidOperatorSignature (0x4c2d4912) unless hasRole(OPERATOR_ROLE, signer) (312, 488, 542). The plain stake, unstake and extend calls need no signature; the comment at 306-308 says the path is deliberately not ERC-1271 because OPERATOR_ROLE is always assigned to EOAs; the only ERC-1271 check in the code is in rescue, for the staker's own signature. The constructor grants OPERATOR_ROLE, SUPPORT_ROLE and DEFAULT_ADMIN_ROLE to msg.sender (227-229); at the block 0x4ca70303...3415 holds all three, has no code and nonce 3. getRoleAdmin(OPERATOR_ROLE) is DEFAULT_ADMIN_ROLE and grantRole/revokeRole (AccessControl.sol 120, 135) are onlyRole(getRoleAdmin(role)), so that account can give the role to a new key. A valid EIP-712 signature from 0x7e5f...5bdf (no role) reverts 0x4c2d4912; with the hasRole slot set to 1 by a storage override the same call passes the gate and fails at the NFT transfer, so the gate is the role. Nothing is staked at the block (getAllStakers empty, staking-token balance 0).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an operator whose account has real code: the three functions call ECDSA.recover only (309, 486, 540), and the only SignatureChecker use is rescue, for the staker's own signature.
- Ruled out: the operator key unset or already an account with code: hasRole(OPERATOR_ROLE, 0x4ca7...3415) is true and that account has no code at the block.
- Ruled out: the path closed for good: 0x4ca7...3415 holds DEFAULT_ADMIN_ROLE, so grantRole can give OPERATOR_ROLE to a new key at any time.
- Ruled out: a fixed gas amount on the recovery: the precompile is called with GAS (0x60015afa in the runtime code), so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: another party's signature re-checked later: each signature is checked in the call that uses it, so this is not a voided-by-migration finding.
- Ruled out: users locked out: plain stake and unstake take no signature, so a user's own stake is not gated by the operator key; only custom-lock staking, extending and the operator unlock are.
- Ruled out: an upgrade that could replace the code: the EIP-1967 implementation slot is empty and the contract runs its own code.
- Ruled out: a real transaction of this code to replay: the study's record holds none, so no replay is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
