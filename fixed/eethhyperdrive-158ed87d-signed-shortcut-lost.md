---
id: eethhyperdrive-158ed87d-signed-shortcut-lost
format: 2
title: Hyperdrive eETH pool users lose permitForAll once their account has real code
status: confirmed
severity: INFORMATIONAL
justification: An account with real code loses the permitForAll shortcut; setApprovalForAll sets the same approval
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  name: EETHHyperdrive
  code: verified
  code_url: https://etherscan.io/address/0x158ed87d7e529cfe274f3036ade49975fb10f030#code
  copies: 2
  family: c1696ed3c624c6e3e5a8d0aa331e6b47
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to set approvals with setApprovalForAll; permitForAll stops working
  for them.
evidence_level: source
checks:
- id: kind
  call: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  fn: kind()(string)
  is: EETHHyperdrive
  says: the contract identifies as an EETHHyperdrive instance
  for:
  - what
- id: market
  call: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  fn: getMarketState()((uint128,uint128,uint128,uint128,int128,uint128,uint128,uint128,bool,bool,uint112,uint128))
  is:
  - 3059884213565011237
  - 1818191729464813997
  - 2052833976262706
  - 2052833976262706
  - 1864438297903841121
  - 0
  - 1757548799999999999999999512
  - 0
  - true
  - true
  - 3
  - 3
  says: the pool is initialized and paused at the block
  for:
  - evidence-3
  - what
- id: permit-entry
  source: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  file: contracts/src/external/Hyperdrive.sol
  line: 343
  has: function permitForAll(
  says: permitForAll is an external entry point on this contract
  for:
  - evidence-1
  - what
- id: permit-delegate
  source: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  file: contracts/src/external/Hyperdrive.sol
  lines:
  - 352
  - 367
  has: target0.delegatecall(
  says: permitForAll runs the target0 logic in this contract's storage
  for:
  - what
- id: ecdsa
  source: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 226
  has: address signer = ecrecover(structHash, v, r, s);
  says: permitForAll recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-check
  source: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  lines:
  - 227
  - 229
  has: if (signer != owner) {
  says: the recovered address must equal the owner named in the call or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  line: 237
  has: _isApprovedForAll[owner][spender] = _approved;
  says: on success the signed call sets the owner's approval for the spender
  for:
  - evidence-1
  - what
- id: permit-nonce
  source: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  file: contracts/src/internal/HyperdriveMultiToken.sol
  lines:
  - 231
  - 234
  has: ++_nonces[owner];
  says: the signed call consumes the owner's permit nonce
  for:
  - notes
- id: direct-entry
  source: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  file: contracts/src/external/Hyperdrive.sol
  line: 307
  has: function setApprovalForAll(address, bool) external {
  says: setApprovalForAll is an external entry point on this contract
  for:
  - action
  - evidence-2
  - what
- id: direct-sets
  source: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  file: contracts/src/external/HyperdriveTarget0.sol
  line: 148
  has: _isApprovedForAll[msg.sender][operator] = approved;
  says: the direct call sets the caller's own approval for an operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  selector: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: total-shares
  call: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  fn: totalShares()(uint256)
  is: 3391701600834404931
  says: the pool holds eETH vault shares, so this address is in use
  for:
  - notes
- id: lp-supply
  call: '0x158ed87d7e529cfe274f3036ade49975fb10f030'
  fn: totalSupply(uint256)(uint256)
  args:
  - 0
  is: 3056805321541809589
  says: the LP token has a nonzero supply at the block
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
- who: r-158ed87d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: EETHHyperdrive pool permitForAll recovers the signer with ecrecover
    and compares it to the named owner with no ERC-1271 path; direct setApprovalForAll sets the same approval while
    paused; pool holds 3.39 eETH shares and LP supply is nonzero'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks reproduce; the card states permitForAll uses ecrecover with no ERC-1271 path, setApprovalForAll is a direct equivalent, and the pool is paused with eETH shares at the block; INFORMATIONAL migration notice fits PQ-19."
  claims: "8ff6f48ff89cd01b61c268301cc1b6493aef4433a6fc9f1cc02340b1ee6f77cd"
related: []
---

## What happens

The eETH Hyperdrive pool is paused at the block. An owner sets an all-token approval by calling setApprovalForAll, or by an ECDSA permitForAll signature recovering to the owner. An owner whose account takes real code loses permitForAll but keeps the direct call; an EIP-7702 delegation still works.

## Evidence

- permitForAll in the [verified source](https://etherscan.io/address/0x158ed87d7e529cfe274f3036ade49975fb10f030#code) recovers the signer with ecrecover and requires it to equal the named owner.
- [setApprovalForAll](https://etherscan.io/address/0x158ed87d7e529cfe274f3036ade49975fb10f030#code) sets the same approval directly for the caller, with no signature.
- [The pool](https://etherscan.io/address/0x158ed87d7e529cfe274f3036ade49975fb10f030#readContract) is initialized and paused at this block.

## Reviewer notes

### Mechanism

permitForAll is external on Hyperdrive (Hyperdrive.sol lines 343-375) and delegatecalls target0.permitForAll (HyperdriveTarget0.sol lines 202-224), which calls _permitForAll (HyperdriveMultiToken.sol lines 188-241). _permitForAll checks the deadline and non-zero owner, hashes the EIP-712 PermitForAll struct with _nonces[owner], recovers the signer with ecrecover (line 226) and reverts InvalidSignature when signer != owner (lines 227-229); on success it increments the nonce (lines 231-234) and sets _isApprovedForAll[owner][spender] = _approved (line 237). The direct path is setApprovalForAll (Hyperdrive.sol line 307 -> target0 lines 146-151), which sets _isApprovedForAll[msg.sender][operator] = approved for the caller without a signature. No ERC-1271 call exists on the permit path. Under EIP-8151 ecrecover returns nothing when the recovered address has real code (an EIP-7702 delegation still recovers), so permitForAll reverts; the direct call remains open. At the block the pool is initialized and paused (getMarketState), LP supply is 3,056,805,321,541,809,589 (totalSupply(0)) and totalShares is 3,391,701,600,834,404,931 eETH shares, so the address is in use.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for owners with real code: the permit path calls no ERC-1271, and neither isValidSignature selector is in the runtime code (checks no-1271, no-1271-legacy).
- Ruled out: A fixed gas cap on the way to ecrecover: the code uses Solidity's ecrecover builtin, which forwards the remaining gas; no literal gas amount is set (line 226).
- Ruled out: A failure with nobody migrating: no fixed gas amount, and the dossier holds no replay; the change bites only when an owner's account takes real code.
- Ruled out: A signature checked again after others relied on it: permitForAll verifies and uses the signature in the same call to set the approval.
- Ruled out: An implementation never used on its own: this address is the pool contract itself, initialized (isInitialized true), paused at the block, holding eETH vault shares (totalShares) with LP token supply 3,056,805,321,541,809,589 (totalSupply(0)).
- Ruled out: Other copies: the header records 2 addresses in one code family; this card and its checks are this address's own.
- Ruled out: The pool is paused at the block, but neither permitForAll nor setApprovalForAll checks the pause flag (no isNotPaused on either path).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
