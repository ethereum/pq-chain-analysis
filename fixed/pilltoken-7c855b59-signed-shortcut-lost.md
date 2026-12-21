---
id: pilltoken-7c855b59-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve stays open to it by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  name: PillToken
  code: verified
  code_url: https://etherscan.io/address/0x7c855b59200561ca1bf85f026933be66603e24ed#code
  copies: 2
  family: c2fab678223f68e7c94f6df338bc0443
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: permitfn
  source: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 389
  - 397
  has: function permit(
  says: permit takes the owner, spender, value, deadline and v, r, s
  for:
  - what
- id: deadline
  source: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  file: lib/solady/src/tokens/ERC20.sol
  line: 415
  has: if gt(timestamp(), deadline) {
  says: permit reverts after its deadline
  for:
  - what
- id: nonce
  source: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  file: lib/solady/src/tokens/ERC20.sol
  line: 459
  has: sstore(nonceSlot, add(nonceValue, t))
  says: each accepted permit bumps the owner's nonce
  for:
  - what
- id: recover
  source: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 455
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts with InvalidPermit unless the recovered address is the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  file: lib/solady/src/tokens/ERC20.sol
  line: 186
  has: function approve(address spender, uint256 amount) public virtual returns (bool) {
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: code
  code: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  is: contract
  says: the token's code is in place at the block
  for:
  - what
- id: selector
  selector: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code dispatches permit
  for:
  - what
- id: no1271
  bytecode: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 selector
  for:
  - notes
- id: supply
  call: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has its full 1,000,000,000 supply at the block
  for:
  - what
- id: hook
  call: '0x7c855b59200561ca1bf85f026933be66603e24ed'
  fn: hook()(address)
  is: '0xc4f9fe39898343d728c067b7d202e62649088044'
  says: the hook every transfer between holders notifies
  for:
  - notes
- id: hookcode
  code: '0xc4f9fe39898343d728c067b7d202e62649088044'
  is: contract
  says: the hook has code, so transfers between holders can run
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
- who: r-7c855b59, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): PillToken''s Solady permit checks ECDSA
    only against the named holder; approve does the same directly. Live: no pause or owner, with the full 1,000,000,000
    supply minted. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit compares ecrecover with the owner only (ERC20.sol 448-457, no 1626ba7e) and approve (186) keeps the direct path; PillToken adds no pause or permit override"
  claims: "99fdfd466338d40100d6fbfe97992a90bd3cbc66c107fe60fe30d05c4f632022"
related: []
---

## What happens

Permit lets a holder grant an allowance by signature: ecrecover must return the holder named in the call. It checks a deadline and a nonce, has no pause, and is live at the block. A holder whose account takes real code loses permit but keeps approve; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x7c855b59200561ca1bf85f026933be66603e24ed#code) recovers the signer with ecrecover and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0x7c855b59200561ca1bf85f026933be66603e24ed#code) sets the caller's own allowance by a direct call, with no signature.

## Reviewer notes

### Mechanism

permit (Solady ERC20.sol, lines 389-469) rejects a Permit2 spender with a value below the maximum (398-407), reverts after the deadline (415-418), reads the owner's nonce (424-427), builds the EIP-712 digest, calls ecrecover with all remaining gas (448) and reverts with InvalidPermit unless the result equals the owner argument (454-457). It then bumps the nonce and writes the allowance. approve (186-209) writes the caller's allowance with no signature. PillToken (PillToken.sol) overrides name, symbol and _beforeTokenTransfer only, adds burnFromHook for its immutable hook, and has no owner, pause or permit override. At the block the supply is the full 1,000,000,000 and the hook, which every transfer between holders notifies, has code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit compares the ecrecover result with the owner only (ERC20.sol 448-457), and the runtime code holds no 0x1626ba7e.
- Ruled out: a fixed gas amount: the ecrecover call forwards gas() (ERC20.sol 448), so the higher price breaks nothing with nobody migrating.
- Ruled out: a later re-check of a signature another party relied on: the permit is checked in the same call that sets the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
