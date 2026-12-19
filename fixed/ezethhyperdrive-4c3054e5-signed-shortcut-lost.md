---
id: ezethhyperdrive-4c3054e5-signed-shortcut-lost
format: 2
title: Hyperdrive ezETH pool's signed approval stops for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed approval; setApprovalForAll still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  name: EzETHHyperdrive
  code: verified
  code_url: https://etherscan.io/address/0x4c3054e51b46be3191be9a05e73d73f1a2147854#code
  copies: 1
value:
  usd: 38
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell position holders to approve operators with setApprovalForAll once their accounts take real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 229
  has: address signer = ecrecover(structHash, v, r, s);
  says: permitForAll recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  lines:
  - 230
  - 232
  has: if (signer != owner) { revert IHyperdrive.InvalidSignature();
  says: the recovered address must be the owner named in the call, with no other way to accept
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 240
  has: _isApprovedForAll[owner][spender] = _approved;
  says: a valid signature sets the owner's approval for all positions
  for:
  - evidence-1
- id: direct
  source: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  file: contracts/src/external/HyperdriveTarget0.sol
  lines:
  - 157
  - 159
  has: _isApprovedForAll[msg.sender][operator] = approved;
  says: setApprovalForAll sets the same approval for the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-sel
  selector: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  fn: setApprovalForAll(address,bool)
  says: the pool's code exposes setApprovalForAll
  for:
  - action
- id: permit-sel
  selector: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  fn: permitForAll(address,address,bool,uint256,uint8,bytes32,bytes32)
  says: the pool's code exposes permitForAll
  for:
  - notes
- id: target0
  call: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  fn: target0()(address)
  is: '0x0e8d8c4ae326084cc9ddacc2e65f28b31089be2d'
  says: the pool's logic target0, where the recovery runs on the pool's storage
  for:
  - notes
- id: target0-const
  bytecode: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  has: 0e8d8c4ae326084cc9ddacc2e65f28b31089be2d
  says: target0 is an immutable in the pool's code
  for:
  - notes
- id: target0-permit
  selector: '0x0e8d8c4ae326084cc9ddacc2e65f28b31089be2d'
  fn: permitForAll(bytes32,bytes32,address,address,bool,uint256,uint8,bytes32,bytes32)
  says: target0 has the permitForAll the pool delegatecalls
  for:
  - notes
- id: no-pause
  source: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  lines:
  - 191
  - 201
  has: bytes32 s ) internal {
  says: _permitForAll carries no pause or other modifier
  for:
  - notes
- id: state
  call: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  fn: getMarketState()(uint128,uint128,uint128,uint128,int128,uint128,uint128,uint128,bool,bool,uint112,uint128)
  is:
  - '19505589651373078'
  - '11723013867854405'
  - '0'
  - '0'
  - '11867435751607006'
  - '0'
  - '0'
  - '0'
  - true
  - true
  - '20493068721248'
  - '19460935278093'
  says: the pool is initialized and paused at the block
  for:
  - notes
- id: lp-mint
  source: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  file: contracts/src/internal/HyperdriveLP.sol
  line: 325
  has: _mint(AssetId._LP_ASSET_ID, _options.destination, lpShares);
  says: liquidity providers receive LP shares, which are their claim on the pool
  for:
  - whose
- id: lp-supply
  call: '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  fn: getPoolInfo()(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256)
  is:
  - '19505589651373078'
  - '11867435751607006'
  - '20493068721248'
  - '19460935278093'
  - '11723013867854405'
  - '18482377463985122'
  - '1089412835861211171'
  - '0'
  - '0'
  - '0'
  says: LP shares are outstanding at the block
  for:
  - whose
- id: ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4c3054e51b46be3191be9a05e73d73f1a2147854'
  is: '19528239903944902'
  says: the pool holds 0.0195 ezETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4c3054e5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ezETH Hyperdrive pool: permitForAll raw ecrecover, setApprovalForAll stays; PQ-19 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. ezETH Hyperdrive pool: permitForAll raw ecrecover, setApprovalForAll stays; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "9d43a59a5c52557738d44522a77d423d87c850d3b14aa108249ce2aa08d1eccc"
related: []
---

## What happens

This Hyperdrive pool lets a holder approve an operator for all its positions by an ECDSA signature (permitForAll) or by calling setApprovalForAll. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps it.

## Evidence

- [permitForAll](https://etherscan.io/address/0x4c3054e51b46be3191be9a05e73d73f1a2147854#code) approves only if ecrecover returns the owner; setApprovalForAll sets the same approval for the caller.

## Reviewer notes

### Mechanism

permitForAll on the pool (Hyperdrive.sol 354-370) delegatecalls target0, an immutable logic address (0x0e8d8c4a...) that runs with the pool's storage. _permitForAll (HyperdriveMultiToken.sol 191-241) checks the deadline and a non-zero owner, builds the EIP-712 hash with the owner's nonce, requires ecrecover(hash) == owner, raises the nonce and sets _isApprovedForAll[owner][spender]. No ERC-1271 and no code-size branch. setApprovalForAll (HyperdriveTarget0.sol 157-162) sets _isApprovedForAll[msg.sender][operator] directly; _transferFrom (HyperdriveMultiToken.sol 89-92) lets the owner itself or an approved-for-all operator move positions. Neither path checks the pause flag. At the block the pool is initialized and paused (getMarketState), which stops opening trades and adding liquidity but not approvals or transfers, so the signed path is live. The pool holds 0.0195 ezETH and LP shares are outstanding.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first path: _permitForAll compares the raw ecrecover result with the owner only (lines 229-232); no signature checker library is used.
- Ruled out: a closed path: permitForAll has no pause, phase or cap guard (lines 191-241); the pool's pause does not reach it.
- Ruled out: the code living elsewhere: the recovery runs in target0, but only through this pool's delegatecall and on this pool's storage; target0 alone holds no positions (its row was removed as logic never used alone).
- Ruled out: a rated issue: the recovery forwards all gas (no fixed amount), and the signature is used in the same call, so nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
