---
id: contract-2d53a516-gamma-satoris-executor-signer
format: 2
title: gamma.satoris.eth executor accepts trade orders signed by its owner's key
status: candidate
severity: MEDIUM
justification: "One key signs and sends the trades. No post-quantum account can sign this check, so the fix is a new executor."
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
action: Move trading to an executor that checks a post-quantum signature, and retire this one.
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
- id: module-signer
  bytecode: '0x9192f4d538d35e3d258e3289382fa99211bbc4d3'
  has: 60045490915073ffffffffffffffffffffffffffffffffffffffff80831691161461042e575f5ffd5b600160075f828254
  says: the module, run by delegatecall, requires the recovered address to equal slot 4, the executor's owner
  for:
  - what
  - evidence-3
  - justification
  - action
- id: module-recover
  bytecode: '0x9192f4d538d35e3d258e3289382fa99211bbc4d3'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the module recovers with ecrecover and refuses a high s value
  for:
  - what
- id: module-no1271
  bytecode: '0x9192f4d538d35e3d258e3289382fa99211bbc4d3'
  has: 1626ba7e
  absent: true
  says: the module asks no contract signer (no ERC-1271)
  for:
  - what
  - justification
  - action
- id: signed-trade
  tx: '0x70388812784ffcdff193e984e380b6a789106e67d4a049ba69de79380ccb6830'
  to: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  ok: true
  says: a trade that ran the module and recovered the owner
  for:
  - what
  - evidence-3
- id: tx
  tx: '0xcd0dde1c5f129940cdb9d04e2a02d92a01297b7707a96fd793aae45a93a3ee74'
  to: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  ok: true
  says: a trade the owner sent
  for:
  - evidence-1
  - what
- id: ens
  call: "0xf29100983e058b709f3d539b0c765937b804ac15"
  fn: "name(bytes32)(string)"
  args: ["0x16af07f98439eeec1089a583bfd3ce0edba3690db9c99f47d639d6428af78675"]
  is: "gamma.satoris.eth"
  says: "the owner's ENS reverse record reads gamma.satoris.eth"
  for: [what, notes]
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

Its trades can run a flash-loan module that requires an ECDSA signature by the executor's owner, an account without code. A quantum attacker who recovers that key can send and sign trades as the owner. setOwner can name a post-quantum account, but such an account cannot produce this signature.

## Evidence

- [A trade](https://etherscan.io/tx/0xcd0dde1c5f129940cdb9d04e2a02d92a01297b7707a96fd793aae45a93a3ee74) sent by the owner to the executor.
- [setOwner](https://etherscan.io/address/0x2d53a516ead19f9ff340bf30428a5a7abac7fa49#code) is in the code and getOwner returns the owner.
- [The flash-loan module](https://etherscan.io/address/0x9192f4d538d35e3d258e3289382fa99211bbc4d3#code) accepts only a signature that recovers to the owner.

## Reviewer notes

### Mechanism

Unverified code. Trade entry 41290f43 admits an allowlisted caller (slot-8 mapping; the owner is on it), then delegatecalls the Morpho flash-loan module 0x9192f4d5. In the flash-loan callback the module recovers a signer and requires it to equal slot 4 of the executor, its owner, then raises the nonce in slot 7. setOwner (0x13af4035) requires CALLER == slot 4 and rewrites slot 4. The trade selector e3a9b573 is owner-only. Rated MEDIUM (census on #5908, 2026-12-28): one forged key opens both locks, and naming a post-quantum account closes the signed trades, since neither contract asks a contract signer. The executor holds no ETH or WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed signer: the recovered address is not a constant in the runtime.
- Ruled out: ERC-1271 path: selector 0x1626ba7e absent from the executor and the module.
- Trade 0x70388812 replayed on a fork at its parent block: the one ecrecover runs in the module and returns the owner.

### Questions

- Which tokens does any account approve to 0x2d53a516 (Approval logs with this address as spender up to block 26,438,999)? That is what a forged order could reach beyond the executor's own balance.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW to MEDIUM (#5908), step 3: setOwner can name an account, but the owner also signs. The signature check sits in the flash-loan module.
