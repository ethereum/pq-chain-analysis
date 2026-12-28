---
id: contract-2d53a516-gamma-satoris-executor-signer
format: 2
title: gamma.satoris.eth executor accepts trade orders signed by its owner's key
status: candidate
severity: LOW
justification: "One key both signs and sends orders; its owner can hand over to a post-quantum account by one setOwner call."
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  code: decompiled
  code_url: code/0xaa68b5728a487fc1b74cbeaad7f5d33ef59b20ec11d5c70989a20a14220cec54.sol
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11201
impact: funds-loss
action: Move ownership with setOwner to a post-quantum account, or retire this executor.
evidence_level: bytecode
checks:
- id: owner
  call: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  fn: getOwner()(address)
  is: '0xef482680be137edba1f6fea4516d314282318819'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot4
  storage: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  slot: '0x4'
  is: '0x000000000000000000000000ef482680be137edba1f6fea4516d314282318819'
  says: slot 4, which the CALLER gates read, holds the owner
  for:
  - notes
- id: slot5
  storage: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the fallback's delegatecall target (slot 5) is unset
  for:
  - notes
- id: ownercode
  code: '0xef482680be137edba1f6fea4516d314282318819'
  is: empty
  says: the owner has no code
  for:
  - what
- id: ownernonce
  nonce: '0xef482680be137edba1f6fea4516d314282318819'
  min: 32401
  says: the owner is a live account
  for:
  - justification
- id: setowner
  selector: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  fn: setOwner(address)
  says: setOwner is in the code
  for:
  - justification
  - evidence-2
- id: setowner-gate
  bytecode: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  has: 5b60045473ffffffffffffffffffffffffffffffffffffffff163314610aa5575f5ffd5b
  says: setOwner's body requires CALLER == slot 4
  for:
  - action
  - justification
  - what
- id: e3a9-gate
  bytecode: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  has: 5b60045473ffffffffffffffffffffffffffffffffffffffff163314611d88575f5ffd5b
  says: e3a9b573, the recent trade selector, is owner-only
  for:
  - notes
- id: allow
  bytecode: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  has: 5b335f90815260086020526040812054819060ff16610b08575f5ffd5b
  says: 41290f43 first requires the caller to be on the slot-8 allowlist
  for:
  - what
- id: allow-owner
  storage: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  slot: '0x264e941ce42459ab50cebd472e5a00818f14784512d3440dff9f5a69bb745a11'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner is on the caller allowlist
  for:
  - what
- id: no1271
  bytecode: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  has: 1626ba7e
  absent: true
  says: no ERC-1271
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  is: '0'
  says: no ETH held
  for:
  - justification
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  is: '0'
  says: no WETH held
  for:
  - what
- id: weth-allow
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: allowance(address,address)(uint256)
  args:
  - '0xef482680be137edba1f6fea4516d314282318819'
  - '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  is: '0'
  says: the owner has not approved WETH to it
  for:
  - notes
- id: tx
  tx: '0xcd0dde1c5f129940cdb9d04e2a02d92a01297b7707a96fd793aae45a93a3ee74'
  to: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  ok: true
  says: a trade the owner sent
  for:
  - evidence-1
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review08 (bytecode selectors, sampled trace, on-chain reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): trade entry 41290f43 admits only callers on the slot-8 allowlist (the
    owner is on it) before checking an order signature from the owner 0xef48...8819, which can replace itself with
    setOwner; holds no ETH; third-party approvals and the recovery call site (the trade functions do not decompile)
    stay open: candidate. LOW. Re-rated MEDIUM to LOW. The first refuter''s objections were applied; the second
    round was unsure only on the call site it could not check.'
related: []
---

## What happens

Its trade function admits only allowlisted callers (the owner is one), then checks an ECDSA signature that recovers to the owner, an account without code. An attacker needs an allowlisted caller's key too; the owner's key suffices and can call setOwner. It holds no ETH or WETH.

## Evidence

- [A trade](https://etherscan.io/tx/0xcd0dde1c5f129940cdb9d04e2a02d92a01297b7707a96fd793aae45a93a3ee74) sent by the owner to the executor.
- [setOwner](https://etherscan.io/address/0x2d53a516ead19f9ff340bf30428a5a7abac7fa49#code) is in the code and getOwner returns the owner.

## Reviewer notes

### Mechanism

Unverified code. Trade entry 41290f43 first requires CALLER to be on the allowlist in the slot-8 mapping (the owner is on it), then runs the order. The study's traces show 9,134 recoveries to block 24,000,476, all of 0xef48…8819, which getOwner() returns and slot 4 stores; it is not a constant in the code. setOwner (0x13af4035) requires CALLER == slot 4 and rewrites slot 4. The recent trade selector e3a9b573 is owner-only. No ERC-1271 selector. The executor holds no ETH or WETH and the owner gives it no WETH allowance. Rated LOW: setOwner names any account, so a post-quantum one (the census rule on #209, 2026-12-26). Signed orders then stop, because a signature must recover to the owner; the owner-only entry stays. The allowlist is no second lock: the owner's key opens both.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed signer: the recovered address is not a constant in the runtime.
- Ruled out: ERC-1271 path: selector 0x1626ba7e absent.

### Questions

- Which tokens does any account approve to 0x2d53a516 (Approval logs with this address as spender up to block 26,438,999)? That is what a forged order could reach beyond the executor's own balance.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: reason line corrected (#5908): it had cited the balance. LOW kept: a setting that can name an account.
