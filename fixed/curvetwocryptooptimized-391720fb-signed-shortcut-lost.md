---
id: curvetwocryptooptimized-391720fb-signed-shortcut-lost
format: 2
title: LP holders of this Curve pool whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell LP holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1'
  fn: totalSupply()(uint256)
  is: '0'
  says: the LP token's supply at this address is zero
  for:
  - what
- id: permit-body
  source: '0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1'
  file: CurveTwocryptoOptimized.vy
  line: 1366
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1352
  - 1362
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-391720fb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CurveTwocryptoOptimized pool: its LP permit is ECDSA only, beside approve for the caller; no
    LP tokens exist at the block. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The
    refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts only the ECDSA signer equal to the holder, no ERC-1271 selector (recover, no-1271); approve stays direct (approve-body); supply 0 read (supply)"
  claims: "b1cc4209b839cbed559c5e938eb86e03b1475a2ecd270f20ddd05d9fd17d6322"
related: []
---

## What happens

This Curve pool's LP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. No LP tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x391720fb1b3829271c1f77c0ae4f773f8bcc01b1#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (CurveTwocryptoOptimized.vy, line 1366) checks that the owner is not zero and the deadline has not passed, builds the EIP-712 digest with the owner's nonce, and on line 1406 requires ecrecover of the digest to equal the owner; it then bumps the nonce and sets the allowance (line 1409). approve (line 1352) sets the caller's own allowance (line 1362). permit has no state guard beyond the per-owner nonce: no pause, window or cap. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: permit (lines 1366-1410) has no such branch, and neither isValidSignature selector is in the runtime code.
- Ruled out: another signed function: line 1406 is the only ecrecover in the source.
- Ruled out: a fixed gas amount for the recovery: the source uses the ecrecover builtin, and the scanner records no constant gas for this code (a lead, not read from the bytecode).
- Ruled out: an unused address: the pool was called in 2 transactions in the 90 days to the block (a lead); totalSupply() reads 0 at the block, so no holder is affected at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
