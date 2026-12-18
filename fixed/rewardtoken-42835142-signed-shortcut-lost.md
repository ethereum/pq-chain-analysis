---
id: rewardtoken-42835142-signed-shortcut-lost
format: 2
title: URT holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and that holder can still delegate by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42835142ace9e7da64083de2265990531ccff778'
  name: RewardToken
  code: verified
  code_url: https://etherscan.io/address/0x42835142ace9e7da64083de2265990531ccff778#code
  copies: 2
  family: 170be0011ad18881cb07a4b81df0c35d
  upgradeable: 'no'
  admin: '0x7ce7e250faf3d974703493279725a6a1bf2fa478'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate by calling delegate from their own account once it takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x42835142ace9e7da64083de2265990531ccff778'
  file: RewardToken.sol
  line: 1333
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0x42835142ace9e7da64083de2265990531ccff778'
  file: RewardToken.sol
  line: 1337
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - what
- id: direct
  source: '0x42835142ace9e7da64083de2265990531ccff778'
  file: RewardToken.sol
  lines:
  - 1284
  - 1285
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noguard
  source: '0x42835142ace9e7da64083de2265990531ccff778'
  file: RewardToken.sol
  lines:
  - 1297
  - 1306
  has: external
  says: delegateBySig is external with no pause or owner modifier
  for:
  - what
- id: supply
  call: '0x42835142ace9e7da64083de2265990531ccff778'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply of URT is 0
  for:
  - what
- id: owner
  call: '0x42835142ace9e7da64083de2265990531ccff778'
  fn: owner()(address)
  is: '0x7ce7e250faf3d974703493279725a6a1bf2fa478'
  says: the owner is 0x7ce7e250faf3d974703493279725a6a1bf2fa478
  for:
  - notes
- id: staking
  call: '0x7ce7e250faf3d974703493279725a6a1bf2fa478'
  fn: rewardToken()(address)
  is: '0x42835142ace9e7da64083de2265990531ccff778'
  says: the owner contract names this address as its reward token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-42835142, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: no check on the card backs whose money it is (the owner and staking checks name no part);
    a confirmed card needs whose backed by a check, or the card stays a candidate'
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: RewardToken delegateBySig is ECDSA-only, direct delegate open. Refuter''s
    only objection was an empty whose; at value.usd 0 whose may stay empty (#2573), so it does not hold.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8e37e942a7427ebdf56e611d1c26398642dce6ad74d7696579d3574e4614f223"
related: []
---

## What happens

This reward token lets a holder delegate its votes with an ECDSA signature or by calling delegate itself. The signed path has no pause and stays live; no URT exists at this block. A holder whose account takes real code loses only the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x42835142ace9e7da64083de2265990531ccff778#code) recovers the signer with ecrecover and moves its votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (RewardToken.sol, lines 1297-1338) builds an EIP-712 digest, recovers the signatory with ecrecover (line 1333), requires a non-zero result and the signatory's nonce (lines 1334-1335), then calls _delegate(signatory, delegatee) (line 1337). delegate (lines 1284-1286) calls _delegate(msg.sender, delegatee), the same act without a signature. Under EIP-8151 a holder whose account has real code recovers to nothing and the signed call reverts; the direct call still works. The owner is the staking contract at 0x7ce7e250faf3d974703493279725a6a1bf2fa478, whose rewardToken() returns this address; it mints and burns URT. totalSupply is 0 at the block, so no votes exist to delegate today.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig only calls ecrecover (line 1333) and has no other signature check.
- Ruled out: a rated issue: delegateBySig forwards all gas to the recovery (no fixed gas amount in source), and no other party holds a signature that is checked later.
- Ruled out: a pause or kill switch on delegateBySig: the function is external with no modifier (lines 1297-1306).
- Ruled out: the address is not a proxy: the tool reads upgradeable no and the code hash matches the dossier (0x40cea54f...).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
