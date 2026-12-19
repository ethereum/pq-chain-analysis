---
id: resolver-a80fb695-rotate-signer-before-migrating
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
  address: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  name: Resolver
  code: verified
  code_url: https://etherscan.io/address/0xa80fb695d273eda9766342f5805c97e027ca8901#code
  copies: 2
  family: cfa9347d4e50158c51dfadeef9038b1d
  upgradeable: 'no'
value:
  usd: 499
  whose: operator
  basis: held
activity:
  txs_90d: 35
impact: liveness
action: Grant COW_SIGNER_ROLE to a new key from manager 0xc1cadaf6...7c9d before signer 0x6034a515...762c moves
  to real code.
evidence_level: source
checks:
- id: caller
  source: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  file: src/CowResolver.sol
  lines:
  - 83
  - 84
  has: if (msg.sender != COW_SETTLEMENT) {
  says: fillCow accepts calls only from the settlement contract
  for:
  - what
- id: recover
  source: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  file: src/CowResolver.sol
  line: 103
  has: address signer = ECDSA.recoverCalldata(hashCowFill(fill), signature);
  says: fillCow recovers the fill's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-check
  source: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  file: src/CowResolver.sol
  line: 104
  has: _checkRole(COW_SIGNER_ROLE, signer);
  says: the recovered signer must hold COW_SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: role-admin
  call: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7152ed35a66ea5d76ed1a917f7d7aeb0a1d5de578ceed77e7acce25f4b26d163'
  is: '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  says: COW_SIGNER_ROLE is administered by MANAGER_ROLE
  for:
  - action
  - justification
- id: grant
  source: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can grant it to a new account
  for:
  - action
  - justification
  - what
- id: manager
  call: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xc1cadaf64d0b842dbbd0f15eda5b1c7d54047c9d'
  is: 'true'
  says: 0xc1cadaf6...7c9d holds MANAGER_ROLE at the block
  for:
  - action
  - justification
- id: manager-eoa
  code: '0xc1cadaf64d0b842dbbd0f15eda5b1c7d54047c9d'
  is: empty
  says: the manager account has no code
  for:
  - action
- id: signer-role
  call: '0xa80fb695d273eda9766342f5805c97e027ca8901'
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
  call: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  fn: COW_SETTLEMENT()(address)
  is: '0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13'
  says: the settlement contract this Resolver accepts is 0xf553d092...cb13
  for:
  - what
- id: not-paused
  call: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  fn: paused()(bool)
  is: 'false'
  says: the Resolver is not paused at the block
  for:
  - what
- id: ecrecover
  source: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error
  for:
  - what
- id: no-1271
  bytecode: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: withdraw
  source: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  file: src/Common.sol
  lines:
  - 159
  - 167
  has: token.safeTransfer(msg.sender, amount);
  says: the financier withdraws the inventory with no signature
  for:
  - whose
- id: financier-admin
  source: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  file: src/Common.sol
  line: 60
  has: _setRoleAdmin(FINANCIER_ROLE, MANAGER_ROLE);
  says: the operator's manager role controls who withdraws the inventory
  for:
  - whose
- id: fill-tx
  tx: '0x9ed1ad9b3586e75e18cad1baff1cfdabdf37e70609e35c94fd4a007a59caacc7'
  to: '0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13'
  ok: true
  says: a real transaction to the settlement contract succeeds
  for:
  - evidence-2
- id: fill-log
  logs: '0xa80fb695d273eda9766342f5805c97e027ca8901'
  topic: '0x83a93df6b82390adbf70df31e03441e94516147f8bf4780f1af2fdcce16381a0'
  from: 25941607
  to: 25941607
  topics:
  - null
  - null
  - '0x0000000000000000000000006034a515bea3505e56cb8c0d062fb119df58762c'
  min: 1
  says: fillCow logged a fill signed by 0x6034a515...762c at block 25,941,607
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
- who: r-a80fb695, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 (dormancy): The card gives the last fill only as a block number, in a present-tense sentence,
    so it reads as a working service. Fills ran only from 7 to 9 Sep 2026 (blocks 25,926,344-25,941,607), none were
    found in the 70 days to the block, and on 29 Oct 2026 the financier withdrew 500 USDT and 0.099 WETH. Fix: date
    the dormancy. what-1 should read "The Resolver sells its token inventory to its settlement contract via fillCow,
    for fills ECDSA-signed by a COW_SIGNER_ROLE holder; the last f (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Resolver (2 addresses): fillCow, callable only by its settlement 0xf553...cb13, requires an ECDSA-recovered
    signer holding COW_SIGNER_ROLE (0x6034...762c, no code); the manager 0xc1ca...7c9d (no code) administers the
    role. Last fill found 9 Sep 2026. $499 of operator inventory. LOW -> INFORMATIONAL PQ-17, liveness. Refuter
    objected only to the dormancy wording; the reader applied the refuter''s text and resubmitted ACCEPTED. Copy
    0x7411...7cbe (most of the family''s value) added as a row.'
related: []
---

## What happens

The Resolver sells its token inventory to its settlement contract via fillCow, for fills ECDSA-signed by a COW_SIGNER_ROLE holder; the last found was on 9 Sep 2026 (block 25,941,607). If the signer takes real code, fills stop until another key gets the role; an EIP-7702 delegation keeps working.

## Evidence

- [fillCow](https://etherscan.io/address/0xa80fb695d273eda9766342f5805c97e027ca8901#code) recovers the fill's signer with ECDSA and requires it to hold COW_SIGNER_ROLE; no ERC-1271 path exists.
- [The last fill found](https://etherscan.io/tx/0x9ed1ad9b3586e75e18cad1baff1cfdabdf37e70609e35c94fd4a007a59caacc7), at block 25,941,607, was signed by 0x6034a515bea3505e56cb8c0d062fb119df58762c.

## Reviewer notes

### Mechanism

fillCow (CowResolver.sol 82-120) requires msg.sender to be the immutable COW_SETTLEMENT (0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13), checks the fill and its deadline, recovers the signer of the EIP-712 CowFill digest with ECDSA.recoverCalldata (line 103; ecrecover at ECDSA.sol line 190, a zero result is an error that reverts) and requires it to hold COW_SIGNER_ROLE (line 104). It then swaps with the settlement from this contract's inventory. COW_SIGNER_ROLE's admin is MANAGER_ROLE (line 69), so a manager can grantRole or revokeRole it (AccessControl.sol 120, 135). The constructor granted MANAGER_ROLE to 0xc1cadaf64d0b842dbbd0f15eda5b1c7d54047c9d and COW_SIGNER_ROLE to 0x6034a515bea3505e56cb8c0d062fb119df58762c (deployment transaction 0x22c166fef9938c29a7721ff935a97fc537fab9fe5f2ac08759bbdd5762079a6b, block 25,845,534); both still hold them at the block and neither has code. Under EIP-8151 the recovery returns nothing for a signer with real code, so fillCow reverts until a manager grants the role to another key. A scan of CowFillExecuted logs from block 25,845,534 to the block found 30 fills, the last found at block 25,941,607. The path stays open: the Resolver is not paused and the signer still holds the role.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: fillCow calls only ECDSA.recoverCalldata, and neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: PQ-19 (a direct route for the signer): fillCow only accepts calls from the settlement contract, so the signer cannot do the fill itself; the signature gates the settlement's act.
- Ruled out: locked funds: withdraw and withdrawNative pay the FINANCIER_ROLE holder and rebalanceWithdraw pays manager-approved routes, all without a signature.
- Ruled out: the 1inch path: settleOrder passes the maker's signature to the 1inch protocol, which checks it.
- Ruled out: the family's replay 0x3d4efc91e6cbf9b563a85f58e79e3a22606a8c4392df92bd14f8fd2feea47c7d is a settlement at 0x9008d19f58aabd9ed0d60971565aa8510560ab41 reaching the copy 0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe, not this address; it is not cited.
- Ruled out: copy: 0x7411f667ceb2c7049f38c2b4dd78a9ec3f757cbe runs code of the same size (11,109 bytes), uses settlement 0x9008d19f58aabd9ed0d60971565aa8510560ab41, holds the family's larger value and also gives COW_SIGNER_ROLE to 0x6034…762c; it has no card or row of its own.
- Ruled out: dormancy: my scan of CowFillExecuted (topic 0x83a93df6b82390adbf70df31e03441e94516147f8bf4780f1af2fdcce16381a0) from this address, blocks 25,845,534 to 26,438,999 in 2,000-block steps, found 30 fills, all signed by 0x6034…762c, the last at block 25,941,607; the gateway's 2,000-block limit keeps it out of the checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
