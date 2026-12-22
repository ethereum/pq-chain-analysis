---
id: l2nativesuperchainerc20-69b1516e-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit; approve works
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  name: L2NativeSuperchainERC20
  code: verified
  code_url: https://etherscan.io/address/0x69b1516ea37e0fb14542caf5cb433b4e3971c93e#code
  copies: 1
  admin: '0xa3c2c8ce6be1c55401b5f1efb6112a86f6374429'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve instead of permit from any holder account that takes real code; an EIP-7702 delegation keeps
  permit.
evidence_level: source
checks:
- id: inherit
  source: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  file: src/L2NativeSuperchainERC20.sol
  line: 7
  has: contract L2NativeSuperchainERC20 is SuperchainERC20, Ownable {
  says: the token builds on SuperchainERC20
  for:
  - what
- id: base
  source: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  file: src/SuperchainERC20.sol
  line: 17
  has: abstract contract SuperchainERC20 is ERC20, IERC7802 {
  says: SuperchainERC20 extends the ERC20 base that holds permit and approve
  for:
  - what
- id: ecdsa
  source: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit recovers the signer with the ecrecover precompile, forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 209
  has: mstore(0x00, caller())
  says: approve sets the allowance of the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  file: lib/solady/src/tokens/ERC20.sol
  line: 415
  has: if gt(timestamp(), deadline) {
  says: permit's time condition is the deadline the signer chose
  for:
  - what
- id: nonce
  source: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  file: lib/solady/src/tokens/ERC20.sol
  line: 459
  has: sstore(nonceSlot, add(nonceValue, t))
  says: permit increments the owner's own nonce
  for:
  - what
- id: permit2
  source: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 667
  - 668
  has: return true;
  says: the Permit2 rule on permit is a constant, not a setting
  for:
  - what
- id: code
  code: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  is: contract
  says: the token's code is at the address at the block
  for:
  - what
- id: sel-permit
  selector: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: sel-approve
  selector: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - what
- id: no1271
  bytecode: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  has: 1626ba7e
  absent: true
  says: the code never uses the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-shift
  bytecode: '0x69b1516ea37e0fb14542caf5cb433b4e3971c93e'
  has: 0b135d3f
  absent: true
  says: nor its one-bit-shifted form
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-69b1516e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): this L2NativeSuperchainERC20''s permit
    checks ECDSA only; approve stays open. Live. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady ERC20 permit (lines 389-469) accepts only an ecrecover match to owner, no ERC-1271 (bytecode absent); approve (186-209) sets the caller's allowance; only Permit2 rule, deadline, nonce gate permit"
  claims: "870f0760d56d8508e99bc1c8ccfaeab0b89568714613c1c0f0d28207c202ef3d"
related: []
---

## What happens

This token grants allowances by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; approve still works, as does permit under an EIP-7702 delegation. Permit is open at the block: it checks only the signer's deadline and nonce.

## Evidence

- [permit](https://etherscan.io/address/0x69b1516ea37e0fb14542caf5cb433b4e3971c93e#code) accepts only an ECDSA signature by the holder; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (the ERC20 base, lines 389-469) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts InvalidPermit unless the returned address equals the owner named in the call (lines 454-457); when the precompile returns nothing, the compared word is the digest, so it reverts. It then bumps the owner's nonce and stores the allowance. It never calls the owner, so a holder with real code has no ERC-1271 path. approve (lines 186-209) stores the same allowance for the caller. The only conditions on permit are the Permit2 rule (spender Permit2 must get the maximum, a constant at line 668), the deadline argument (line 415) and the nonce; no pause or owner setting touches it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares the recovered address with the owner and never calls it (lines 448-457); the code has neither 1626ba7e nor 0b135d3f.
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 448).
- Ruled out: a signature others relied on, or a stored key: the signature is used in the same call and the recovered address is compared with the holder named in the call, not a stored key.
- Ruled out: an implementation never used alone: its constructor sets its own owner, name and symbol (lines 12-18), so it is set up at its own address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
