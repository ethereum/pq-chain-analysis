---
id: stakemanage-473f38ca-rotate-signer-before-migrating
format: 2
title: APP stake endings need the coupon signer key rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the admin can install a new key before that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  name: StakeManage
  code: verified
  code_url: https://etherscan.io/address/0x473f38ca2c7883e7346027e2aaadefe32b227a51#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signing key with setAdminSigner before that account takes real code.
evidence_level: source
checks:
- id: endstake
  source: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  file: contracts/external/StakeManage.sol
  lines:
  - 41
  - 46
  has: require(_coupon._isVerifiedCoupon(_tokenId,_validInfo,adminSigner) == true,"coupon is no valid");
  says: ending a stake requires a coupon that verifies against the stored adminSigner
  for:
  - evidence-1
  - what
- id: recover
  source: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  file: contracts/libs/CouponSet.sol
  lines:
  - 22
  - 25
  has: address signer = ecrecover(digest, _coupon.v, _coupon.r, _coupon.s);
  says: each coupon is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  file: contracts/libs/CouponSet.sol
  line: 25
  has: return signer == _adminSigner;
  says: the recovered address is compared with the stored signing key
  for:
  - evidence-1
- id: nonempty
  source: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  file: contracts/libs/CouponSet.sol
  line: 24
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns nothing fails the call
  for:
  - what
- id: setter
  source: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  file: contracts/external/StakeManage.sol
  lines:
  - 30
  - 33
  has: function setAdminSigner(address _adminSigner) external onlyAdmin{
  says: setAdminSigner installs a new signing key, for an admin only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  file: contracts/external/StakeManage.sol
  lines:
  - 21
  - 24
  has: require(hasRole(ADMIN, msg.sender), "You are not authorized.");
  says: only an address holding the admin role passes the check
  for:
  - evidence-2
- id: appends
  source: '0xc7e4d1dfb2ffda31f27c6047479dfa7998a07d47'
  file: contracts/AopandaParty.sol
  lines:
  - 468
  - 470
  has: require(msg.sender ==stakeManage,"only specific control contract");
  says: the APP contract ends a stake only for this contract
  for:
  - what
- id: adminbypass
  source: '0xc7e4d1dfb2ffda31f27c6047479dfa7998a07d47'
  file: contracts/AopandaParty.sol
  line: 210
  has: function setEndStake_admin(uint256[] calldata _tokenId) external onlyAdmin {
  says: the APP admin can end stakes without a coupon
  for:
  - notes
- id: signer
  call: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  fn: adminSigner()(address)
  is: '0x465cac4d5e507d57d1f84c56a5ff94d55d3d6ad3'
  says: the stored signing key at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x465cac4d5e507d57d1f84c56a5ff94d55d3d6ad3'
  is: empty
  says: the signing key is an account with no code
  for:
  - notes
- id: signernonce
  nonce: '0x465cac4d5e507d57d1f84c56a5ff94d55d3d6ad3'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - notes
- id: role
  call: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  - '0xd0f401085ba8f68049dffab01194eb4aa86651c8'
  is: true
  says: 0xd0f4...51c8 holds the admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminnonce
  nonce: '0xd0f401085ba8f68049dffab01194eb4aa86651c8'
  min: 1
  says: the admin role's holder is a live account
  for:
  - evidence-2
- id: setfromadmin
  call: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  fn: setAdminSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xd0f401085ba8f68049dffab01194eb4aa86651c8'
  is: ''
  says: the admin can install a new key today
  for:
  - action
  - evidence-2
  - what
- id: setfromother
  call: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  fn: setAdminSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: You are not authorized.
  says: anyone else is refused
  for:
  - evidence-2
- id: appaddr
  call: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  fn: app()(address)
  is: '0xc7e4d1dfb2ffda31f27c6047479dfa7998a07d47'
  says: the APP contract this one ends stakes in
  for:
  - notes
- id: stakemanage
  call: '0xc7e4d1dfb2ffda31f27c6047479dfa7998a07d47'
  fn: stakeManage()(address)
  is: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  says: the APP contract points back at this contract
  for:
  - what
- id: symbol
  call: '0xc7e4d1dfb2ffda31f27c6047479dfa7998a07d47'
  fn: symbol()(string)
  is: APP
  says: the stake-bearing NFT is APP
  for:
  - what
- id: no1271
  bytecode: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 path for a signer with code
  for:
  - notes
- id: txuse
  tx: '0x970d90b86411206e465958b4905daaefd3abc5cbb490e0758edd507eb4eb8685'
  to: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  ok: true
  says: a transaction to this contract succeeded at block 26,011,121
  for:
  - evidence-3
- id: digest
  source: '0x473f38ca2c7883e7346027e2aaadefe32b227a51'
  file: contracts/libs/CouponSet.sol
  lines:
  - 28
  - 34
  has: keccak256(abi.encode(_tokenId, _validInfo, msg.sender))
  says: the coupon is bound to the token, the expiry and the caller
  for:
  - notes
- id: locked
  call: '0xc7e4d1dfb2ffda31f27c6047479dfa7998a07d47'
  fn: isLocked()(bool)
  is: true
  says: the APP contract is locked at the block
  for:
  - notes
- id: lockedtransfer
  source: '0xc7e4d1dfb2ffda31f27c6047479dfa7998a07d47'
  file: contracts/AopandaParty.sol
  lines:
  - 262
  - 264
  has: require(stakeInfo[startTokenId].get128(0) == 0,"this tokenId is locked");
  says: while locked, a staked token cannot be transferred
  for:
  - notes
- id: admincode
  code: '0xd0f401085ba8f68049dffab01194eb4aa86651c8'
  is: empty
  says: the admin role's holder is an account that can send a transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-473f38ca, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: StakeManage checks each APP-stake-ending coupon against one stored ECDSA key (adminSigner 0x465c...,
    no code, nonce 0) through CouponSet, which returns signer == _adminSigner; setAdminSigner is onlyAdmin and the
    admin 0xd0f4... holds ADMIN at the block and can rotate it (the key was rotated once before). INFORMATIONAL,
    PQ-17: nothing fails unless that key''s account takes real code, and the admin can replace it first. Holders
    have no other exit: APP.setEndStake is this contract only and setEndStake_admin is the APP admin''s. The path
    is live and the contract holds nothing. Refuter agreed.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stake-ending coupons are accepted only when the signature recovers the stored adminSigner, which setAdminSigner replaces for a live admin; holders have no other exit. PQ-17 and INFORMATIONAL fit."
  claims: "ffcf04b40334e853f516afe9003d331172f2fd08c83fb122e6fb577a3b07fec7"
related: []
---

## What happens

APP NFT holders end a stake by sending this contract a coupon that must recover to one stored signing key. An admin can replace that key; if the key's account takes real code first, its coupons stop working and holders cannot end a stake.

## Evidence

- [The code](https://etherscan.io/address/0x473f38ca2c7883e7346027e2aaadefe32b227a51#code) recovers each coupon with ecrecover and requires the result to equal the stored adminSigner.
- [setAdminSigner](https://etherscan.io/address/0x473f38ca2c7883e7346027e2aaadefe32b227a51#code) installs a new key, and the admin role's holder can call it today.
- Still in use: [this call](https://etherscan.io/tx/0x970d90b86411206e465958b4905daaefd3abc5cbb490e0758edd507eb4eb8685) to the contract succeeded at block 26,011,121.

## Reviewer notes

### Mechanism

setEndStake (contracts/external/StakeManage.sol, lines 41-47) requires msg.sender to own the token in the APP contract, requires _validInfo to be in the future, and requires CouponSet._isVerifiedCoupon(_tokenId, _validInfo, adminSigner). That builds keccak256(abi.encode(tokenId, validInfo, msg.sender)), calls ecrecover and requires the result to be non-zero and equal to the stored adminSigner (contracts/libs/CouponSet.sol, lines 22-25). adminSigner() at the block is 0x465cac4d5e507d57d1f84c56a5ff94d55d3d6ad3, an account with no code and nonce 0, so it signs coupons off chain. setAdminSigner (lines 30-33, onlyAdmin) replaces it: hasRole(ADMIN, 0xd0f401085ba8f68049dffab01194eb4aa86651c8) is true, a call from that address succeeds and one from another address reverts. The APP contract ends a stake only for this contract (stakeManage() there returns this address), and its own setEndStake_admin is restricted to its admin, so a holder needs a coupon. The app is locked at the block, so a staked token cannot be transferred until its stake ends.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the signer: the contract calls ecrecover directly, and its runtime code has no 0x1626ba7e selector.
- Ruled out: Another way for a holder to end a stake: the APP contract's setEndStake requires msg.sender to be this contract, and setEndStake_admin is restricted to the APP admin, so a holder acting alone still needs a coupon.
- Ruled out: A gas amount fixed in the code: the source hands the precompile no gas limit; the recovery is a direct call that forwards gas.
- Ruled out: A signature another party holds and acted on: the coupon is presented and checked in the same call that uses it.
- Ruled out: A second copy of this code: the family has one address, so this card is about this address alone.
- Ruled out: A replay: the dossier holds no replay of this code, so nothing here rests on one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
