---
id: contract-9e7e1b53-signed-shortcut-lost
format: 2
title: Dtest token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; a direct approve call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  code: bytecode
  code_url: https://etherscan.io/address/0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088#code
  copies: 1
  upgradeable: 'no'
  admin: '0x495b9c253ef7d720d97b3f95e1c926751978b7fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - what
- id: ecrecover
  bytecode: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  has: 60208060805f60015afa93853d5103
  says: permit calls the ecrecover precompile (address 1) with all remaining gas and compares the returned address
    with the holder
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the EIP-2612 Permit type with the holder's nonce
  for:
  - notes
- id: invalid-revert
  bytecode: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  has: 63ddafbaef
  says: a mismatch reverts with InvalidPermit (0xddafbaef)
  for:
  - evidence-1
- id: expired
  bytecode: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  has: '421161097657'
  says: permit jumps to the PermitExpired revert when the block time is past the deadline
  for:
  - notes
- id: expired-revert
  bytecode: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  has: 631a15a3cc
  says: the code reverts with PermitExpired (0x1a15a3cc)
  for:
  - notes
- id: no-1271
  selector: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  has: 20c13b0b
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x495b9c253ef7d720d97b3f95e1c926751978b7fd'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0xddafbaef'
  says: with a future deadline, a wrong signature reaches the signature check and is refused with InvalidPermit
  for:
  - what
- id: approve-sel
  selector: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - what
- id: approve-call
  call: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x495b9c253ef7d720d97b3f95e1c926751978b7fd'
  is: true
  says: a holder's direct approve call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  fn: totalSupply()(uint256)
  is: '2001920'
  says: the supply is 2.00192 Dtest (6 decimals)
  for:
  - notes
- id: owner
  call: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  fn: owner()(address)
  is: '0x495b9c253ef7d720d97b3f95e1c926751978b7fd'
  says: the owner is 0x495b...b7fd
  for:
  - notes
- id: owner-bal
  call: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  fn: balanceOf(address)(uint256)
  args:
  - '0x495b9c253ef7d720d97b3f95e1c926751978b7fd'
  is: '2001920'
  says: the owner holds the whole supply
  for:
  - notes
- id: owner-code
  code: '0x495b9c253ef7d720d97b3f95e1c926751978b7fd'
  is: delegation
  target: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  says: the owner's account has an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - notes
- id: owner-nonce
  call: '0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088'
  fn: nonces(address)(uint256)
  args:
  - '0x495b9c253ef7d720d97b3f95e1c926751978b7fd'
  is: '0'
  says: the owner's permit nonce is 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9e7e1b53, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit with no ERC-1271, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-live reverts InvalidPermit at the block (path live), ecrecover bytes present with no 1271 selector, and approve-call from the holder returns true: a PQ-19 notice"
  claims: "6a1a1e704be5485bfd02b593b4d6c702bd1b82c90818f40a714ada6776be12ca"
related: []
---

## What happens

Dtest lets a holder approve a spender by a permit checked with ECDSA alone, or by calling approve directly. Permit is live at the block: a wrong signature reaches the check and is refused. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088#code) recovers the signer with ecrecover and reverts unless it is the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x9e7e1b53bc84e38d69bc73e1d56ce25f43160088#code) sets an allowance by a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

Unverified code. permit (0xd505accf) reverts with PermitExpired (0x1a15a3cc) when the block time is past the deadline, builds the EIP-712 digest with the holder's nonce, calls the ecrecover precompile with all remaining gas, and reverts with InvalidPermit (0xddafbaef) unless the returned address equals the holder. Neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code. approve (0x095ea7b3) sets the caller's allowance and returns true for the owner at the block. The owner, 0x495b...b7fd, holds the whole supply of 2.00192 Dtest, its account has an EIP-7702 delegation, and its permit nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither isValidSignature selector is in the code.
- Ruled out: a pause or closed permit: a call with a wrong signature for the owner and a future deadline reaches the signature check and reverts with InvalidPermit at the block.
- Ruled out: a direct path missing: approve called by the owner returns true at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
