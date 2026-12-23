---
id: resolver-7411f667-rotate-signer-before-migrating
format: 2
title: Resolver's CoW fill signer must be rotated before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the manager can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  name: Resolver
  code: verified
  code_url: https://etherscan.io/address/0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 32091
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant COW_SIGNER_ROLE to a new key from manager 0x4e84774e...3310 before signer 0x6034a515...762c moves
  to real code.
evidence_level: source
checks:
- id: caller
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/CowResolver.sol
  lines:
  - 83
  - 84
  has: if (msg.sender != COW_SETTLEMENT) {
  says: fillCow accepts calls only from the settlement contract
  for:
  - what
- id: recover
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/CowResolver.sol
  line: 103
  has: address signer = ECDSA.recoverCalldata(hashCowFill(fill), signature);
  says: fillCow recovers the fill's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-check
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/CowResolver.sol
  line: 104
  has: _checkRole(COW_SIGNER_ROLE, signer);
  says: the recovered signer must hold COW_SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: role-admin
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7152ed35a66ea5d76ed1a917f7d7aeb0a1d5de578ceed77e7acce25f4b26d163'
  is: '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  says: COW_SIGNER_ROLE is administered by MANAGER_ROLE
  for:
  - action
  - justification
- id: grant
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can grant it to a new account
  for:
  - action
  - justification
  - what
- id: manager
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x4e84774e08c979b00fe0f39edca0b1d732d03310'
  is: 'true'
  says: 0x4e84774e...3310 holds MANAGER_ROLE at the block
  for:
  - action
  - justification
- id: old-manager
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xc1cadaf64d0b842dbbd0f15eda5b1c7d54047c9d'
  is: 'false'
  says: the deployer's manager 0xc1cadaf6...7c9d no longer holds MANAGER_ROLE here
  for:
  - notes
- id: manager-grant
  logs: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25652422
  to: 25652422
  topics:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x0000000000000000000000004e84774e08c979b00fe0f39edca0b1d732d03310'
  min: 1
  says: MANAGER_ROLE was granted to 0x4e84774e...3310 at block 25,652,422
  for:
  - notes
- id: manager-eoa
  code: '0x4e84774e08c979b00fe0f39edca0b1d732d03310'
  is: empty
  says: the manager account has no code
  for:
  - action
- id: manager-nonce
  nonce: '0x4e84774e08c979b00fe0f39edca0b1d732d03310'
  is: 78
  says: the manager account has nonce 78 at the block
  for:
  - notes
- id: signer-role
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7152ed35a66ea5d76ed1a917f7d7aeb0a1d5de578ceed77e7acce25f4b26d163'
  - '0x6034a515bea3505e56cb8c0d062fb119df58762c'
  is: 'true'
  says: 0x6034a515...762c holds COW_SIGNER_ROLE at the block
  for:
  - action
  - evidence-2
- id: signer-eoa
  code: '0x6034a515bea3505e56cb8c0d062fb119df58762c'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: settlement
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: COW_SETTLEMENT()(address)
  is: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  says: the settlement contract this Resolver accepts is 0x9008d19f...ab41
  for:
  - what
- id: not-paused
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: paused()(bool)
  is: 'false'
  says: the Resolver is not paused at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  is: '13107296140'
  says: the Resolver holds 13,107.30 USDC
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  is: '14580758837'
  says: the Resolver holds 14,580.76 USDT
  for:
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  is: '2449836477114915424'
  says: the Resolver holds 2.45 WETH
  for:
  - what
- id: ecrecover
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error
  for:
  - what
- id: no-1271
  bytecode: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: withdraw
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/Common.sol
  lines:
  - 159
  - 167
  has: token.safeTransfer(msg.sender, amount);
  says: the financier withdraws the inventory with no signature
  for:
  - whose
- id: financier-admin
  source: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  file: src/Common.sol
  line: 60
  has: _setRoleAdmin(FINANCIER_ROLE, MANAGER_ROLE);
  says: the operator's manager role controls who withdraws the inventory
  for:
  - whose
- id: financier
  call: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x90ae81e350820d4cceeb313af90be8da2e3c8d05e7cdbd321e6dbc055898ea00'
  - '0x4e84774e08c979b00fe0f39edca0b1d732d03310'
  is: 'true'
  says: the manager 0x4e84774e...3310 also holds FINANCIER_ROLE
  for:
  - whose
- id: fill-tx
  tx: '0x706301dfb434ed814a55c9009a19da3f7922963202cf401209e16f6d58fce59d'
  to: '0x9008d19f58aabd9ed0d60971565aa8510560ab41'
  ok: true
  says: a real transaction to the settlement contract succeeds
  for:
  - evidence-2
- id: fill-log
  logs: '0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe'
  topic: '0x83a93df6b82390adbf70df31e03441e94516147f8bf4780f1af2fdcce16381a0'
  from: 26438987
  to: 26438987
  topics:
  - null
  - null
  - '0x0000000000000000000000006034a515bea3505e56cb8c0d062fb119df58762c'
  min: 1
  says: fillCow logged a fill signed by 0x6034a515...762c at block 26,438,987
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7411f667, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Resolver copy holding most of the family''s value). fillCow, callable only
    by CoW settlement 0x9008...ab41, needs an ECDSA-recovered signer holding COW_SIGNER_ROLE (0x6034...762c, no
    code); the manager 0x4e84...3310 (no code; given the role at 25,652,422 after 0xc1ca renounced) administers
    it. Busy: last fill before the block at 26,438,987. 13,107.30 USDC, 14,580.76 USDT, 2.45 WETH of operator inventory.
    INFORMATIONAL PQ-17, liveness. Refuter agreed with no objection.'
related: []
---

## What happens

The Resolver sells its 13,107 USDC, 14,580 USDT and 2.45 WETH to CoW's settlement via fillCow, for fills ECDSA-signed by a COW_SIGNER_ROLE holder; the last found was at block 26,438,987. If the signer takes real code, fills stop until another key gets the role; an EIP-7702 delegation keeps working.

## Evidence

- [fillCow](https://etherscan.io/address/0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe#code) recovers the fill's signer with ECDSA and requires it to hold COW_SIGNER_ROLE; no ERC-1271 path exists.
- [The last fill found](https://etherscan.io/tx/0x706301dfb434ed814a55c9009a19da3f7922963202cf401209e16f6d58fce59d), at block 26,438,987, was signed by 0x6034a515bea3505e56cb8c0d062fb119df58762c.

## Reviewer notes

### Mechanism

fillCow (CowResolver.sol 82-120) requires msg.sender to be the immutable COW_SETTLEMENT, here 0x9008d19f58aabd9ed0d60971565aa8510560ab41, checks the fill, its deadline and that its id is unused, recovers the signer of the EIP-712 CowFill digest with ECDSA.recoverCalldata (line 103; ecrecover at ECDSA.sol line 190, a zero result reverts) and requires it to hold COW_SIGNER_ROLE (line 104). It then pulls the sell token from the settlement and pays the buy token from this contract's inventory. COW_SIGNER_ROLE's admin is MANAGER_ROLE (line 69), so a manager can grantRole or revokeRole it (AccessControl.sol 120, 135). The constructor (block 25,581,603) granted COW_SIGNER_ROLE to 0x6034a515bea3505e56cb8c0d062fb119df58762c and MANAGER_ROLE to 0xc1cadaf64d0b842dbbd0f15eda5b1c7d54047c9d; at block 25,652,422 that manager granted MANAGER_ROLE to 0x4e84774e08c979b00fe0f39edca0b1d732d03310 and renounced its own at block 25,652,431. At the block 0x4e84774e...3310 (no code, nonce 78) holds MANAGER_ROLE and FINANCIER_ROLE, the signer has no code and nonce 0, and the contract is not paused. Under EIP-8151 a signer with real code recovers nothing, so its fills revert until the manager grants the role to another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: fillCow calls only ECDSA.recoverCalldata, and neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: PQ-19 (a direct route for the signer): fillCow only accepts calls from the settlement contract, so the signer cannot do the fill itself; the signature gates the settlement's act.
- Ruled out: locked funds: withdraw and withdrawNative pay the FINANCIER_ROLE holder (0x4e84774e...3310) and rebalanceWithdraw pays manager-approved routes, all without a signature.
- Ruled out: the 1inch path: settleOrder passes the maker's signature to the 1inch protocol.
- Ruled out: a difference from the filed card resolver-a80fb695-rotate-signer-before-migrating: same source and the same signer 0x6034a515...762c, but this copy's settlement is 0x9008d19f...ab41, its manager is 0x4e84774e...3310 (0xc1cadaf6...7c9d renounced MANAGER_ROLE here at block 25,652,431), and it is active: my scan of CowFillExecuted from this address, blocks 26,360,556 to 26,438,999 in 2,000-block steps, found 378 fills, all signed by 0x6034a515...762c.
- Ruled out: other COW_SIGNER_ROLE holders: my scan of RoleGranted and RoleRevoked from this address from deployment (block 25,581,603) to block 26,438,999 found COW_SIGNER_ROLE granted only to 0x6034a515...762c; the range exceeds the gateway's log limit, so it is not a check.
- Ruled out: the family replay 0x3d4efc91e6cbf9b563a85f58e79e3a22606a8c4392df92bd14f8fd2feea47c7d reaches this address, but this row's dossier lists no replay, so it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
