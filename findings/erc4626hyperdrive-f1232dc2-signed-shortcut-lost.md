---
id: erc4626hyperdrive-f1232dc2-signed-shortcut-lost
format: 2
title: Hyperdrive pool owners whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: An owner loses only the signed approval path, and only by moving its account to real code; the direct
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  name: ERC4626Hyperdrive
  code: verified
  code_url: https://etherscan.io/address/0xf1232dc21eadaf503d82f1e1361cff2bbf40394d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell position owners whose accounts take real code to call setApprovalForAll directly; signed permitForAll
  stops for them.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  fn: permitForAll(address,address,bool,uint256,uint8,bytes32,bytes32)
  says: the pool code has the permitForAll function
  for:
  - what
- id: set-approval-fn
  selector: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  fn: setApprovalForAll(address,bool)
  says: the pool code has the direct setApprovalForAll function
  for:
  - action
  - evidence-2
  - what
- id: permit-entry
  source: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  file: contracts/src/external/Hyperdrive.sol
  lines:
  - 343
  - 367
  has: function permitForAll(
  says: the pool's permitForAll passes the owner's signature to the target0 code
  for:
  - evidence-1
  - what
- id: target0
  call: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  fn: target0()(address)
  is: '0x12a860db0b8928da0c0b64b5ce51a524c3a40e13'
  says: the pool runs target0 code at 0x12a860db0b8928da0c0b64b5ce51a524c3a40e13
  for:
  - evidence-1
  - what
- id: permit-call
  source: '0x12a860db0b8928da0c0b64b5ce51a524c3a40e13'
  file: contracts/src/external/HyperdriveTarget0.sol
  lines:
  - 202
  - 224
  has: function permitForAll(
  says: target0's permitForAll calls _permitForAll
  for:
  - evidence-1
  - what
- id: target-permit-fn
  selector: '0x12a860db0b8928da0c0b64b5ce51a524c3a40e13'
  fn: permitForAll(bytes32,bytes32,address,address,bool,uint256,uint8,bytes32,bytes32)
  says: target0 code has the internal permitForAll entry point
  for:
  - notes
- id: recover
  source: '0x12a860db0b8928da0c0b64b5ce51a524c3a40e13'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 226
  has: address signer = ecrecover(structHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x12a860db0b8928da0c0b64b5ce51a524c3a40e13'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 227
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x12a860db0b8928da0c0b64b5ce51a524c3a40e13'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 237
  has: _isApprovedForAll[owner][spender] = _approved;
  says: permitForAll sets the owner's approval for all
  for:
  - what
- id: direct
  source: '0x12a860db0b8928da0c0b64b5ce51a524c3a40e13'
  file: contracts/src/external/HyperdriveTarget0.sol
  lines:
  - 146
  - 151
  has: _isApprovedForAll[msg.sender][operator] = approved;
  says: setApprovalForAll sets the caller's own approval with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-entry
  source: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  file: contracts/src/external/Hyperdrive.sol
  lines:
  - 307
  - 309
  has: function setApprovalForAll(address, bool) external {
  says: the pool has a direct setApprovalForAll entry point
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x12a860db0b8928da0c0b64b5ce51a524c3a40e13'
  has: 1626ba7e
  absent: true
  says: target0 code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x12a860db0b8928da0c0b64b5ce51a524c3a40e13'
  has: 20c13b0b
  absent: true
  says: target0 code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; a delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: initialized
  call: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  fn: getMarketState()((uint128,uint128,uint128,uint128,int128,uint128,uint128,uint128,bool,bool,uint112,uint128))
  is:
  - 1129308838696550
  - 57417570831454654
  - 0
  - 0
  - -8269366379204320
  - 0
  - 0
  - 0
  - true
  - false
  - 608069267733411954
  - 355687296643483129
  says: the pool is initialized and not paused at the block
  for:
  - what
- id: shares
  call: '0xea50f402653c41cadbafd1f788341db7b7f37816'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  is: '1152834581167640523'
  says: the pool holds 1.15 sGYD in vault shares at the block
  for:
  - what
- id: permit-live
  call: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  fn: permitForAll(address,address,bool,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x03c6fac75634babeaacde1c0950f339e4c90a20c'
  - '0x000000000000000000000000000000000000dead'
  - true
  - 2000000000
  - 28
  - '0x95a6f280abfe957303199447daef6951aded90fa9b51d36199c7041a93042cbd'
  - '0x19c91cdd8ca67ca9650a1abed4f571a604b8744a3c33569e13e98306483f2e89'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  says: a permitForAll call with a valid EIP-712 signature from a code-less owner succeeds at the block
  for:
  - what
- id: owner-code
  code: '0x03c6fac75634babeaacde1c0950f339e4c90a20c'
  is: empty
  says: the test owner account has no code or delegation at the block
  for:
  - notes
- id: pool-name
  call: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  fn: name()(string)
  is: ElementDAO 182 Day sGYD Hyperdrive
  says: the pool's on-chain name is ElementDAO 182 Day sGYD Hyperdrive
  for:
  - notes
- id: immutable-targets
  source: '0xf1232dc21eadaf503d82f1e1361cff2bbf40394d'
  file: contracts/src/external/Hyperdrive.sol
  lines:
  - 71
  - 90
  has: address public immutable target0;
  says: the pool's logic targets are immutable, so its code cannot be upgraded
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-f1232dc2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 INFORMATIONAL notice: initialized ERC4626Hyperdrive pool (not paused, holds
    1.15 sGYD, immutable target0 0x12a860db) permitForAll recovers ECDSA and compares to owner with no ERC-1271
    path; direct setApprovalForAll sets the same approval; owner whose account takes real code loses signed path;
    EIP-7702 delegation still works. No correction to the draft.'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks reproduce at block 26438999: ERC4626Hyperdrive is initialized and live with 1.15 sGYD, permitForAll recovers ECDSA against owner with no ERC-1271 path, direct setApprovalForAll works, and target0 is immutable; PQ-19 INFORMATIONAL notice is right."
  claims: "b8c3994265e26f0148cfcb4b66fe251ad8174a6b93c14f09b0d64a369adf1c33"
related: []
---

## What happens

This pool lets an owner approve an operator for all positions with an ECDSA-signed permitForAll, or call setApprovalForAll directly. An owner whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. The pool is initialized, not paused, and holds 1.15 sGYD.

## Evidence

- [permitForAll](https://etherscan.io/address/0xf1232dc21eadaf503d82f1e1361cff2bbf40394d#code) recovers the signer with ECDSA and requires it to equal the owner; the code never asks the owner's account.
- [setApprovalForAll](https://etherscan.io/address/0xf1232dc21eadaf503d82f1e1361cff2bbf40394d#code) sets the caller's own approval for all with no signature.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) makes ecrecover return nothing for an account with real code; a delegation still recovers.

## Reviewer notes

### Mechanism

Hyperdrive.permitForAll (Hyperdrive.sol, lines 343-367) delegatecalls target0 at 0x12a860db0b8928da0c0b64b5ce51a524c3a40e13 with HyperdriveTarget0.permitForAll (HyperdriveTarget0.sol, lines 202-224), which calls _permitForAll (HyperdriveMultiToken.sol, lines 188-241). _permitForAll checks the deadline and that owner is not zero, builds the EIP-712 PermitForAll hash with the owner's nonce, recovers the signer with ecrecover (line 226), reverts InvalidSignature unless the signer equals owner (lines 227-229), increments the nonce and sets _isApprovedForAll[owner][spender] (line 237). The pool's setApprovalForAll entry (Hyperdrive.sol, lines 307-309) delegatecalls target0, whose setApprovalForAll (HyperdriveTarget0.sol, lines 146-151) sets _isApprovedForAll[msg.sender][operator] = approved with no signature. At block 26,438,999 the pool is initialized, not paused, holds 1.15 sGYD in vault shares, and a permitForAll call with a valid EIP-712 signature from a code-less owner succeeds. Under EIP-8151 ecrecover returns nothing for an account with real code, so signer != owner and permitForAll reverts for such an owner; an EIP-7702 delegation still recovers. Neither ERC-1271 selector is present in the target0 code, and the source has no other recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for owners with code: the target0 code has neither isValidSignature selector, and _permitForAll calls no account.
- Ruled out: another signed function left out: the only ecrecover in the source is _permitForAll (HyperdriveMultiToken.sol, line 226); the other pool and MultiToken functions take no signature.
- Ruled out: a fixed gas amount or a rated issue: the recovery is Solidity's ecrecover builtin, and the signature is checked in the same call that sets the approval, not rechecked later.
- Ruled out: a closed path: permitForAll has no pause or initialization guard; the pool is initialized and not paused, and a call with a valid signature succeeds at the block (check permit-live).
- Ruled out: an unused implementation: this address is the initialized pool itself, named ElementDAO 182 Day sGYD Hyperdrive, running target0 0x12a860db by delegatecall, and holds 1.15 sGYD in vault shares.
- Ruled out: a funds-locking impact: the same approval stays open by a direct setApprovalForAll call from the owner's account.
- Ruled out: copies: the row records this address alone running this code; this card states this address's own state.
- Ruled out: recent signed use: the dossier is a fresh node read with no study activity leads, so this card cites no transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
