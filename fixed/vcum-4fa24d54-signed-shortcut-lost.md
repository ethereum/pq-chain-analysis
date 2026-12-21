---
id: vcum-4fa24d54-signed-shortcut-lost
format: 2
title: VCUM token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  name: VCum
  code: verified
  code_url: https://etherscan.io/address/0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5#code
  copies: 2
  family: 63cf5edd8ae130a6264fe19a095e8062
  upgradeable: 'no'
  admin: '0x41a521a0c93d58f8a2de6d4bcb84077710c8085a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: symbol
  source: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  file: VCum.sol
  line: 265
  has: constructor() ERC20("VitalikBigDickCummies", "VCUM", 18) Owned(msg.sender) {}
  says: the token's symbol is VCUM
  for:
  - what
- id: permit-fn
  selector: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: deadline
  source: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  file: VCum.sol
  line: 174
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: the deadline is permit's only guard before the recovery
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  file: VCum.sol
  line: 179
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  file: VCum.sol
  line: 203
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  file: VCum.sol
  line: 205
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the holder's allowance
  for:
  - evidence-2
- id: approve-body
  source: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  file: VCum.sol
  lines:
  - 117
  - 123
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-proxy
  storage: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: supply
  call: '0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5'
  fn: totalSupply()(uint256)
  is: '0'
  says: the supply is zero at the block
  for:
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
- who: r-4fa24d54, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): VCum''s permit accepts only the holder''s
    ECDSA signature; approve sets the same allowance. Live (deadline and nonce only); supply is 0 but the owner
    can mint. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (VCum.sol:165-209) checks only deadline then ecrecover == owner with no ERC-1271 path; approve (117-123) sets the same allowance directly; no pause guard."
  claims: "0b2610cdd6ae9844ff111b8cdb6dc911e50c1c464562735823001332be091bdf"
related: []
---

## What happens

The VCUM token lets a holder approve a spender by calling approve or by a permit signature checked with ECDSA only. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Nothing pauses permit, so it is live; no tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5#code) checks only its deadline, recovers the signer with ecrecover and requires the holder, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x4fa24d5458b2711d398bbd75c8be7d8674d2bee5#code) sets the caller's own allowance with no signature, the same allowance permit sets.

## Reviewer notes

### Mechanism

permit (VCum.sol lines 165-209) requires deadline >= block.timestamp (line 174), recovers the EIP-712 Permit digest with ecrecover (line 179), requires the recovered address to be non-zero and equal to the named owner (line 203), and writes allowance[owner][spender] (line 205). The nonce is a per-owner counter incremented in the digest (line 192) with no cap. approve (lines 117-123) writes the same allowance mapping for msg.sender. The contract has no pause, phase or other state guard on either path. mint (lines 267-269) is owner-only and does not touch permit.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 165-209), and the code holds neither isValidSignature selector.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty and the token is deployed by its own constructor (line 265).
- Ruled out: a guard that could make permit dormant: the only checks are the per-call deadline (line 174) and the signer match (line 203).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
