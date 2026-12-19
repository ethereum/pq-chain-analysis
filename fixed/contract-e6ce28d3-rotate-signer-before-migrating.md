---
id: contract-e6ce28d3-rotate-signer-before-migrating
format: 2
title: Round claims stop if the claim signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims break only if the signer moves to real code, and the admin can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  code: bytecode
  code_url: https://etherscan.io/address/0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8#code
  copies: 1
  admin: '0x0e95775aa9440c47846514addd942e95bb438f02'
value:
  usd: 725
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with setMemeSigner (pause a market first) before that key's account moves to real
  code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  has: 5b600060018787878760405160008152602001604052604051613a519493929190615d94565b6020604051602081039080840390855afa15
  says: the code recovers a signer through the ecrecover precompile (OpenZeppelin ECDSA), forwarding all gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  has: 0560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1661245a828a612902565b73ffffffffffffffffffffffffffffffffffffffff161461
  says: the claim compares the recovered address with the signer in slot 5
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  slot: '0x5'
  is: '0x000000000000000000000000d1b358dd0f0d7b17d78051e6f4acab1aa973bcb4'
  says: slot 5 holds the claim signer
  for:
  - what
- id: signer-key
  code: '0xd1b358dd0f0d7b17d78051e6f4acab1aa973bcb4'
  is: empty
  says: the claim signer is a plain key with no code
  for:
  - justification
- id: no-1271
  bytecode: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: setter
  bytecode: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  has: 5b600660009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614610e19576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610e1090614cd4565b60405180910390fd5b82600560006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: the setter requires the caller to be the admin in slot 6, then writes the new signer to slot 5
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-sel
  selector: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  fn: setMemeSigner(address,uint256)
  says: the signer setter is in the code
  for:
  - action
- id: setter-paused
  call: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  fn: setMemeSigner(address,uint256)()
  args:
  - '0x0e95775aa9440c47846514addd942e95bb438f02'
  - '100'
  from: '0x0e95775aa9440c47846514addd942e95bb438f02'
  reverts_with: 'Pausable: not paused'
  says: the setter needs the market named in its second argument to be paused
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause
  call: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  fn: pause(uint256)()
  args:
  - '100'
  from: '0x0e95775aa9440c47846514addd942e95bb438f02'
  is: 0x
  says: the admin can pause market 100
  for:
  - action
  - justification
  - what
- id: admin
  storage: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  slot: '0x6'
  is: '0x0000000000000000000000000e95775aa9440c47846514addd942e95bb438f02'
  says: slot 6 holds the admin
  for:
  - action
  - what
- id: admin-live
  nonce: '0x0e95775aa9440c47846514addd942e95bb438f02'
  min: 101
  says: the admin is a live key
  for:
  - action
  - justification
- id: claim-tx
  tx: '0x30f64ed5f9f3d802a2a4a9c1f990c2345a7f071f87bed2ebf750b641ac014f0b'
  to: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  ok: true
  says: a signed claim to this contract succeeded
  for:
  - evidence-2
  - what
- id: treasury-admin
  call: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  fn: claimTreasury(uint256)()
  args:
  - '1'
  from: '0x0e95775aa9440c47846514addd942e95bb438f02'
  is: 0x
  says: the admin can move the contract's ETH out
  for:
  - notes
- id: treasury-other
  call: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  fn: claimTreasury(uint256)()
  args:
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: AE:00
  says: anyone else is refused
  for:
  - notes
- id: claim-log
  logs: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  topic: '0x34fcbac0073d7c3d388e51312faf357774904998eeb8fca628b9e6f65ee1cbf7'
  from: 18103461
  to: 18103461
  count: 1
  says: that block holds one Claim event of this contract
  for:
  - evidence-2
  - what
- id: last-claim
  logs: '0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8'
  topic: '0x34fcbac0073d7c3d388e51312faf357774904998eeb8fca628b9e6f65ee1cbf7'
  from: 18459418
  to: 18459418
  count: 1
  says: the last signed claim the dossier records (its 14th) is in block 18,459,418, 30 Oct 2023
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e6ce28d3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card speaks as if claims were running; it must state the dormancy: the last of its
    14 signed claims was on 30 Oct 2023 (block 18,459,418), nothing called it in the 90 days to the block, and the
    live admin could restart it (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified prediction-market contract (read from the bytecode): claims are paid only when
    ECDSA recovers the signer in storage slot 5 (an account with no code); no ERC-1271 path. The admin (no code,
    nonce 101) can replace the signer with setMemeSigner while a market is paused, and can pause one. A signer that
    takes real code stops claims until then: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL,
    impact liveness. The refuter objected only that the card did not state dormancy (the latest of 14 signed claims
    is in block 18,459,418, October 2023; no call in 90 days); the reader agreed and added that sentence with the
    refuter''s log check. A candidate: unverified code; whose stays empty.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim (0xcadf1f47) compares the ECDSA signer with slot 5, an EOA, read once in the code; setMemeSigner, the only slot-5 write, opens to the live admin after pause(100)."
  claims: "e50c16d4e4c16c49ce42443d717c445cbbfb0707ac0206b2f5cb25dd37fb21e0"
related: []
---

## What happens

Users claim from its rounds only with an ECDSA signature from the signer it stores. If that signer takes real code, claims fail; an EIP-7702 delegation keeps working. The admin can set a new signer after pausing a market. Its latest known claim was in October 2023.

## Evidence

- [Bytecode](https://etherscan.io/address/0xe6ce28d343d472d74ce03b0b8ff7edf090d66bc8#code) checks each claim's signer against the stored one; only the admin replaces it, while a market is paused.
- [A signed claim](https://etherscan.io/tx/0x30f64ed5f9f3d802a2a4a9c1f990c2345a7f071f87bed2ebf750b641ac014f0b) to this contract that succeeded and logged a Claim.

## Reviewer notes

### Mechanism

Unverified code; the decompiled reading is a lead. The claim function (selector 0xcadf1f47) builds a message hash (0x17a0), recovers it with OpenZeppelin ECDSA (tryRecover at 0x39f1: the precompile 0x01 through STATICCALL with all gas) and requires the result to equal slot 5 (bytecode at 0x2419), the signer 0xd1b358dd0f0d7b17d78051e6f4acab1aa973bcb4, an account with no code and nonce 0. On a match it pays the user ETH (the cited claim sent 0.0186 ETH to its caller and logged Claim). setMemeSigner (0x41924683, the only write of slot 5 in the runtime code) first requires paused(id) for its second argument, then msg.sender == slot 6 (the admin, 0x0e95775aa9440c47846514addd942e95bb438f02, also owner(), nonce 101), then stores the new signer. pause(uint256) is admin-only and succeeds from the admin for market 100. No ERC-1271 selector (final or legacy) is in the code, so a signer with real code has no other way to approve. claimTreasury lets the admin send the contract's ETH to the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount: the recovery's STATICCALL forwards GAS, not a constant, so nothing breaks with no one migrating.
- Ruled out: a setter nobody can call: the admin (slot 6) is a key with nonce 101, and pause(100) succeeds from it, which opens setMemeSigner.
- Ruled out: funds locked: claimTreasury moves ETH out for the admin and reverts AE:00 for anyone else, so the ETH is not stuck if claims stop.
- Ruled out: a dormant contract: no calls in the 90 days to the block (public explorer: last claim at block 18,459,418, October 2023); the signer and admin are still set, so it can resume.
- Ruled out: copies: the code family has this one address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
