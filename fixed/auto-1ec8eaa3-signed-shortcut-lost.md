---
id: auto-1ec8eaa3-signed-shortcut-lost
format: 2
title: AUTO holders whose accounts take real code lose gasless permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ec8eaa3f68261e793c48486b12092336a03c479'
  name: AUTO
  code: verified
  code_url: https://etherscan.io/address/0x44d45bf45b3a55fb450901f2b12742d30878070b#code
  proxy_of: '0x44d45bf45b3a55fb450901f2b12742d30878070b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6782f8f035835d86d72191a480975d33d1a04510'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell AUTO holders that permit stops once their account takes real code; they approve with a direct call
  instead.
evidence_level: source
checks:
- id: permit-recover
  source: '0x44d45bf45b3a55fb450901f2b12742d30878070b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x44d45bf45b3a55fb450901f2b12742d30878070b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance on the owner's own tokens
  for:
  - what
  - whose
- id: ecrecover
  source: '0x44d45bf45b3a55fb450901f2b12742d30878070b'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x44d45bf45b3a55fb450901f2b12742d30878070b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x1ec8eaa3f68261e793c48486b12092336a03c479'
  fn: totalSupply()(uint256)
  is: '31244438098157977425611632'
  says: 'the token is in use: 31.2M AUTO are held by its holders'
  for:
  - whose
- id: not-paused
  call: '0x1ec8eaa3f68261e793c48486b12092336a03c479'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57-1ec8eaa3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AUTO token proxy running 0x44d45bf4 (OpenZeppelin): permit recovers with ecrecover only, no ERC-1271,
    beside a direct approve that pause does not block; not paused, supply 31,244,438 AUTO held by holders (whose:
    users). Re-rated LOW to INFORMATIONAL, PQ-19. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin permit ecrecover only, no 1271; approve direct, pause does not block it; not paused, supply 31,244,438 AUTO"
  claims: "569a7b8c740e20561ed96d5f6de9c89740761cb25751d48c0d20db7d4377fb1b"
related: []
---

## What happens

The AUTO token lets a holder approve a spender with an ECDSA-signed permit, or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x44d45bf45b3a55fb450901f2b12742d30878070b#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The proxy delegates to the AUTO implementation (OpenZeppelin ERC20PermitUpgradeable). permit (lines 47-70) builds the EIP-712 hash, calls ECDSA.recover (which calls the ecrecover precompile, ECDSA.sol line 190) and reverts unless the recovered address equals owner; it then calls _approve. There is no ERC-1271 branch. ERC20Upgradeable.approve (lines 143-145) sets the same allowance for msg.sender with no signature, so a holder whose account takes real code keeps the act by a direct call. The token is live at the block: not paused, supply about 31.2M AUTO.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable lines 47-70).
- Ruled out: a fixed gas amount: ECDSA.recover uses ecrecover with all gas forwarded (line 190).
- Ruled out: an unused address: totalSupply at the block is 31,244,438 AUTO and paused() is false, so the proxy is in use.
- Ruled out: a rechecked signature: a permit is used once, at the moment it is submitted; nothing later re-checks it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
