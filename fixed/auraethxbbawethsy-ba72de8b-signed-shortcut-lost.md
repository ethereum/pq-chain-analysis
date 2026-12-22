---
id: auraethxbbawethsy-ba72de8b-signed-shortcut-lost
format: 2
title: SY ETHx-BbAWeth token permit stops working for holders with real account code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba72de8b5b56552e537994dddfe82e7ce43409f5'
  name: AuraEthxBbAWethSY
  code: verified
  code_url: https://etherscan.io/address/0xba72de8b5b56552e537994dddfe82e7ce43409f5#code
  copies: 3
  family: d27b4bd677b2caa9044836e1cc5e48a3
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that move their accounts to real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: recover
  source: '0xba72de8b5b56552e537994dddfe82e7ce43409f5'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20Permit.sol'
  lines:
  - 53
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xba72de8b5b56552e537994dddfe82e7ce43409f5'
  file: '@pendle/core-v2/contracts/core/erc20/PendleERC20.sol'
  lines:
  - 135
  - 139
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: permit-sel
  selector: '0xba72de8b5b56552e537994dddfe82e7ce43409f5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: supply
  call: '0xba72de8b5b56552e537994dddfe82e7ce43409f5'
  fn: totalSupply()(uint256)
  is: '194963949234039543061'
  says: holders hold a non-zero supply of the token at the block
  for:
  - whose
- id: unpaused
  call: '0xba72de8b5b56552e537994dddfe82e7ce43409f5'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba72de8b, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle-style ERC-20 (Aura ETHx-BB-aWETH SY): permit accepts only an ECDSA signature of the holder,
    with no ERC-1271 path; approve sets the caller''s allowance directly and pausing does not block it. A migration
    notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). whose users backed. Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6608333187e910a5319f32e92868cf032b82fb4d280e00962025d71f26331170"
related: []
---

## What happens

This token lets a holder grant an allowance by an ECDSA-signed permit, and accepts it only when the recovered address is the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0xba72de8b5b56552e537994dddfe82e7ce43409f5#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0xba72de8b5b56552e537994dddfe82e7ce43409f5#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) builds the EIP-712 hash, calls ECDSA.recover(hash, v, r, s) and requires the result to equal owner, then calls _approve. There is no isValidSignature call anywhere in the source. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the require fails and that owner's permits revert. approve (PendleERC20.sol, lines 135-139) sets the allowance of msg.sender directly, so the holder keeps the same right by a direct call. At the block the token is not paused and has a non-zero supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the source has no isValidSignature call; permit compares the recovered address with owner only (line 54).
- Ruled out: a fixed gas amount: ECDSA.recover uses the Solidity ecrecover builtin, which forwards all gas; no replay of this family is listed and the dossier shows no real recovery to test.
- Ruled out: a signature another party relies on later: permit is checked in the same call that sets the allowance, so nothing is rechecked later.
- Ruled out: a closed path: paused() is false at the block and totalSupply is non-zero, so permit is in use for holders.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
