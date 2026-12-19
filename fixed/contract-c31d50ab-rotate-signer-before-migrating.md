---
id: contract-c31d50ab-rotate-signer-before-migrating
format: 2
title: Admin-quorum contract can drop a migrated admin before its threshold locks
status: candidate
severity: INFORMATIONAL
justification: Breaks once a fourth of six admins moves to real code; admins can remove one or lower the threshold
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc31d50abc481491a0b78ffb594a25322d2747792'
  code: decompiled
  code_url: code/0xe55bac87563faf1cbd97d7a0ea43c0b6ba67543a9b1e56b177403eaeeea2b185.sol
  copies: 1
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a fourth admin's account takes real code, have the quorum call the admin-update function to drop
  that admin or lower the threshold.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xc31d50abc481491a0b78ffb594a25322d2747792'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the runtime calls the ecrecover precompile (address 1) with the standard 128-byte-in/32-byte-out layout
  for:
  - evidence-1
  - justification
  - what
- id: admincount
  call: '0xc31d50abc481491a0b78ffb594a25322d2747792'
  fn: adminCount()(uint256)
  is: 6
  says: six admins are stored
  for:
  - action
  - justification
  - what
  - whose
- id: adminthresh
  call: '0xc31d50abc481491a0b78ffb594a25322d2747792'
  fn: adminThreshold()(uint256)
  is: 3
  says: three admin signatures are required
  for:
  - action
  - justification
  - what
- id: confignonce
  call: '0xc31d50abc481491a0b78ffb594a25322d2747792'
  fn: configNonce()(uint256)
  is: 3
  says: the shared config nonce used by the signed admin/config/withdraw functions
  for:
  - notes
- id: updatesel
  bytecode: '0xc31d50abc481491a0b78ffb594a25322d2747792'
  has: 8063f3bbde7514610a23
  says: selector 0xf3bbde75 is in the dispatcher
  for:
  - action
  - evidence-1
  - what
- id: withdrawsel
  bytecode: '0xc31d50abc481491a0b78ffb594a25322d2747792'
  has: 806305ebeeb014610308
  says: selector 0x05ebeeb0 (ETH withdrawal) is in the dispatcher
  for:
  - evidence-1
  - what
  - whose
- id: updatesstore
  bytecode: '0xc31d50abc481491a0b78ffb594a25322d2747792'
  has: '60028190556001859055600380549060'
  says: the admin-update path writes storage slot 2 then slot 1 and reads/increments slot 3
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminupdated
  bytecode: '0xc31d50abc481491a0b78ffb594a25322d2747792'
  has: 6a0619980e382609595b29038833ee03e1236850b99e19ed6a345861627234be
  says: a log with topic keccak256('AdminUpdated(address,bool,uint256)') is emitted on that path
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc31d50abc481491a0b78ffb594a25322d2747792'
  is: '1000000000000000'
  says: the contract holds 0.001 ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c31d50ab, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified admin-quorum contract: withdraw and admin-update both reach the same ECDSA quorum routine
    (3 of 6 admins); admin-update can drop an admin and lower the threshold at once, so admins rotate before migrating;
    a fourth admin with code would lock it. Moved to rotate-signer-before-migrating, PQ-17, INFORMATIONAL. Candidate:
    the admin list needs logs. Refuter agreed with no objection (traced control flow).'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the 3-of-6 admin quorum still reaches its threshold once a member''s account has code: whoever submits the update or withdrawal calls the signing admins'' wallets first, whose code vouches for their signatures, and the quorum can drop the member or lower the threshold; the withdrawal is a general call, so nothing else locks'
related: []
---

## What happens

This unverified contract is controlled by 6 admins who authorize config changes and a 0.001 ETH withdrawal with 3 ECDSA signatures. An admin whose account takes real code stops signing; the quorum can drop that admin or lower the threshold before 4 of 6 have real code and lock it.

## Evidence

- [The contract's bytecode](https://etherscan.io/address/0xc31d50abc481491a0b78ffb594a25322d2747792#code) runs the ecrecover precompile before its admin-update and withdrawal selectors.
- [The same bytecode](https://etherscan.io/address/0xc31d50abc481491a0b78ffb594a25322d2747792#code) shows the admin-update path overwriting the admin-count and threshold slots and emitting an AdminUpdated-style log.

## Reviewer notes

### Mechanism

Unverified code (heimdall decompiled.sol, used as a lead). adminCount()=6, adminThreshold()=3, configNonce()=3 at the block, matching a prior agent's note. The runtime contains the standard Solidity ecrecover precompile call (staticcall to address 1, 128-byte input, 32-byte output) ahead of the state-changing selectors. Selector 0xf3bbde75 (decompiler name Unresolved_f3bbde75) requires its address argument to be non-zero (custom error 0xe6c4247b), then, once the same signature check that the withdrawal (0x05ebeeb0) and feed-config (0x15730cad) selectors also use passes, writes storage slot 2 (adminCount) and slot 1 (adminThreshold) with new values, increments slot 3 (configNonce) and emits a log whose topic 0 equals keccak256('AdminUpdated(address,bool,uint256)'). So the current 3-of-6 admin quorum can itself drop a member or move the threshold down. Nothing else in the dispatcher writes slots 0, 1, 2 or 6/8/11 (the admin and nonce maps). Only ECDSA signatures recovered with ecrecover are checked; no ERC-1271 selector appears in the runtime. The contract holds 0.001 ETH and no priced tokens; withdrawal only succeeds through the same quorum-signed selector 0x05ebeeb0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-15 (a signature another party already acted on): the config/withdrawal signatures are checked and consumed in the same admin-update or withdrawal call that uses them, not recorded off-chain and redeemed later.
- Ruled out: an ERC-1271 path for an admin with code: neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) appears in the runtime.
- Ruled out: fixed-signer (no way to change the set): selector 0xf3bbde75 rewrites slots 1 and 2 under the same quorum, so the admins can rotate a migrated member out before the threshold is lost.

### Questions

- Which 6 addresses are flagged admins (the storage maps at slots 0x06/0x0b can't be enumerated without the AdminUpdated/role-grant event logs), and do any already hold real code today?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
