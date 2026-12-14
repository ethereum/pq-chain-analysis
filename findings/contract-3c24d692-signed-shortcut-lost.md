---
id: contract-3c24d692-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: 'Only a signing shortcut is lost: holders keep the direct approve call, and an EIP-7702 delegation
  keeps permit.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  code: bytecode
  code_url: https://etherscan.io/address/0x3c24d6923d472a3eaa5bab76237220080759a6bd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9a2ee1edfe5e53284cd41befc76af173cf05cff1'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 47
impact: liveness
action: Tell holders to approve directly instead of by permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the ERC-2612 permit function
  for:
  - what
- id: permit-ok
  call: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  data: '0xd505accf0000000000000000000000007db967bcf885c8ae4bbfdb5ffff5d9ebf96aa0ed000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c2dae9ea5647a40990adad45b7cce8d467727b2c449514c8d406772fa7a301dd670df8791f24d602c93f6d7d6216f856b6410e9d55461d33996d625de1bc5dcff'
  is: 0x
  says: a permit signed by a fresh key with no code (0x7db9…a0ed, nonce 0) for spender 0xdead passes at the block
  for:
  - justification
  - what
- id: bad-signer
  call: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c2dae9ea5647a40990adad45b7cce8d467727b2c449514c8d406772fa7a301dd670df8791f24d602c93f6d7d6216f856b6410e9d55461d33996d625de1bc5dcff'
  reverts_with: '0x4b800e46'
  says: permit reverts with ERC2612InvalidSigner when the recovered address is not the named holder
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  data: '0x095ea7b3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8'
  from: '0x7db967bcf885c8ae4bbfdb5ffff5d9ebf96aa0ed'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a holder's direct approve call returns true with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with STATICCALL, forwarding all remaining gas
  for:
  - evidence-1
- id: paused
  call: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: owner
  call: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  fn: owner()(address)
  is: '0x9a2ee1edfe5e53284cd41befc76af173cf05cff1'
  says: the token's owner is 0x9a2e…cff1
  for:
  - whose
- id: owner-balance
  call: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9a2ee1edfe5e53284cd41befc76af173cf05cff1'
  is: '981109426006976799245214322'
  says: the owner holds about 98.1% of the supply; other holders hold the rest
  for:
  - whose
- id: supply
  call: '0x3c24d6923d472a3eaa5bab76237220080759a6bd'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1,000,000,000 tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c24d692, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WW token (unverified): permit ECDSA-only and live; approve works; owner holds about 98% (whose
    mixed). PQ-19 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WW token (unverified): permit ECDSA-only and live; approve works; whose mixed (owner holds ~98%). Call checks back each part; stays candidate. PQ-19 INFORMATIONAL."
  claims: "db54e1a44124cecdaedb328c16a3f18e456c78fabf61e4790b575cc9c329d482"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. Permit is live: it is not paused, and a fresh holder's signed permit passes. A holder whose account takes real code loses permit and keeps approve.

## Evidence

- [permit](https://etherscan.io/address/0x3c24d6923d472a3eaa5bab76237220080759a6bd#code) requires the ECDSA-recovered address to be the holder, with no ERC-1271 path.
- A direct [approve](https://etherscan.io/address/0x3c24d6923d472a3eaa5bab76237220080759a6bd#code) call by the holder sets the allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code (name() 'www', symbol 'WW'), read from the bytecode and a decompiler's output as leads, and confirmed by calls at block 26,438,999. permit(owner, spender, value, deadline, v, r, s) (selector 0xd505accf) builds the EIP-712 digest, recovers the signer with the ecrecover precompile (one STATICCALL to address 1 that forwards all remaining gas), and reverts with ERC2612InvalidSigner when the recovered address is not owner; a past deadline reverts with ERC2612ExpiredSignature. It then sets the allowance as approve does. A permit signed by a fresh key with no code passes in a call at the block; the same signature for another owner reverts with ERC2612InvalidSigner. approve(spender, value) called by the holder returns true with no signature. The code has no ERC-1271 selector, so a holder with real code has no signed path under EIP-8151; an EIP-7702 delegation still recovers. The owner (an EOA) can pause, freeze, block users and mint, but cannot approve for a holder, so nobody routes around permit for another holder; the holder itself calls approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the only STATICCALL is to the precompile and forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an ERC-1271 path for holders with code: the bytes 0x1626ba7e are absent from the code.
- Ruled out: a closed path: paused() is false at the block, and a fresh permit passes in a call at the block.
- Ruled out: a replay showing a break under EIP-8151 alone: the dossier lists no replays and no recoveries in its trace window.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
