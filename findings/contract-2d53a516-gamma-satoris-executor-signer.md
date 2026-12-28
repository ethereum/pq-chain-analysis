---
id: contract-2d53a516-gamma-satoris-executor-signer
format: 2
title: gamma.satoris.eth executor accepts trade orders signed by its owner's key
status: candidate
severity: MEDIUM
justification: "The owner's key signs every flash-loan trade. No post-quantum account can sign that check, so the fix is a new executor."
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
action: "Move trading to an executor that checks a post-quantum signature, and retire this one."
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
  for: [evidence-2, justification]
- id: setowner-gate
  bytecode: '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49'
  has: 5b60045473ffffffffffffffffffffffffffffffffffffffff163314610aa5575f5ffd5b
  says: setOwner's body requires CALLER == slot 4
  for:
  - action
  - justification
  - what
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
  for: [justification, action, notes]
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
- id: module-registry
  storage: "0x2d53a516ead19f9ff340bf30428a5a7abac7fa49"
  slot: "0x3736489be41070d8237eeeea6885ff19b0e2c09d2173346a4d0ec002a01a9c06"
  is: "0x0000000000000000000000009192f4d538d35e3d258e3289382fa99211bbc4d3"
  says: "the executor stores this module under the name Morpho (mapping slot 2), not taken from the caller"
  for: [what, evidence-3, notes]
- id: setowner-runs
  call: "0x2d53a516ead19f9ff340bf30428a5a7abac7fa49"
  data: "0x13af40350000000000000000000000002222222222222222222222222222222222222222"
  from: "0xef482680be137edba1f6fea4516d314282318819"
  is: "0x"
  says: "the owner can hand the executor to another account in one call"
  for: [what, evidence-2, justification, action, notes]
- id: setowner-stranger
  call: "0x2d53a516ead19f9ff340bf30428a5a7abac7fa49"
  data: "0x13af40350000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: module-signer
  bytecode: "0x9192f4d538d35e3d258e3289382fa99211bbc4d3"
  has: "60045490915073ffffffffffffffffffffffffffffffffffffffff80831691161461042e575f5ffd5b600160075f828254"
  says: "the module, run by delegatecall, requires the recovered address to equal slot 4, the executor's owner"
  for: [what, evidence-3, justification, action, notes]
- id: module-2-signer
  bytecode: "0x7ee2431369e76748b69703fc005fd40df6facc49"
  has: "60045490915073ffffffffffffffffffffffffffffffffffffffff8083169116146105c1575f5ffd5b600160075f828254"
  says: "a second flash-loan module makes the same comparison"
  for: [what, justification, action, notes]
- id: module-2-1271
  bytecode: "0x7ee2431369e76748b69703fc005fd40df6facc49"
  has: "1626ba7e"
  absent: true
  says: "and asks no contract signer either"
  for: [justification, action, notes]
- id: signed-ok
  call: "0x2d53a516ead19f9ff340bf30428a5a7abac7fa49"
  data: "0x41290f4300000000000000000000000026567cd520fed0d97a43d6cf7a95cb8c20b6c52300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000002f62d04e650000000000000000000000000000000000000000000000000000002f62d04e650000000000000000000000000000000000000000000000000000000001677024000000000000000000000000000000000000000000000000000000000000036000000000000000000000000000000000000000000000000000000000000ac02e000000000000000000000000000000000000000000000000000000000009275400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000667701e51b4d1ca244f17c78f7ab8744b4c99f9b000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005466c75696400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c08aa4e11cbdf30eedc92100f4c8a31ff748e201d44712cc8c90d189edaa8e4e47000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009556e6973776170563400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cccfc5ceebc8f36ea9bda212c76d6696e92782d3223d2f5468a6547b81c859423dd53bc5954e23c25cf267f31aad3e3bb3b58ab1f886835a5e600356c315b7271b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xef482680be137edba1f6fea4516d314282318819"
  is: "0x00000000000000000000000000000000000000000000000000002b63507a683f0000000000000000000000000000000000000000000000000000000000092754"
  at: 23556132
  says: "the trade 0xfe618aa4, called again one block before it was sent, is accepted"
  for: [what, evidence-1, notes]
- id: signed-other-owner
  call: "0x2d53a516ead19f9ff340bf30428a5a7abac7fa49"
  data: "0x41290f4300000000000000000000000026567cd520fed0d97a43d6cf7a95cb8c20b6c52300000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000002f62d04e650000000000000000000000000000000000000000000000000000002f62d04e650000000000000000000000000000000000000000000000000000000001677024000000000000000000000000000000000000000000000000000000000000036000000000000000000000000000000000000000000000000000000000000ac02e000000000000000000000000000000000000000000000000000000000009275400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000667701e51b4d1ca244f17c78f7ab8744b4c99f9b000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005466c75696400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c08aa4e11cbdf30eedc92100f4c8a31ff748e201d44712cc8c90d189edaa8e4e47000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009556e6973776170563400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cccfc5ceebc8f36ea9bda212c76d6696e92782d3223d2f5468a6547b81c859423dd53bc5954e23c25cf267f31aad3e3bb3b58ab1f886835a5e600356c315b7271b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xef482680be137edba1f6fea4516d314282318819"
  reverts: true
  at: 23556132
  override:
    '0x2d53a516ead19f9ff340bf30428a5a7abac7fa49':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000002222222222222222222222222222222222222222'
  says: "with another account stored as owner, the same call by the same sender is refused, because the signature is not the owner's"
  for: [what, evidence-3, justification, notes]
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
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixes landed: module-registry slot ties the executor to module 0x9192f4d5, signed-ok/other-owner runs ok, setowner-runs ok; owner also signs, so a PQ owner can't sign: MEDIUM (new executor) holds"
  claims: "20e8cea7b71bdc24d5ad7130f4fb0516d58b5246713d7800b1f47483326f070a"
related: []
---

## What happens

One account without code owns this trading executor, sends its trades and signs them with ECDSA: the flash-loan modules refuse a trade its owner did not sign. A quantum attacker who recovers that key can trade as the owner. A post-quantum account named by setOwner could not produce this signature.

## Evidence

- [A trade](https://etherscan.io/tx/0xfe618aa411739f7010a7fd76db5a7d77060450e215910e1d41127caa21377ff7) sent and signed by the owner.
- [setOwner](https://etherscan.io/address/0x2d53a516ead19f9ff340bf30428a5a7abac7fa49#code) is in the code and getOwner returns the owner.
- [The flash-loan module](https://etherscan.io/address/0x9192f4d538d35e3d258e3289382fa99211bbc4d3#code) accepts only a signature that recovers to the owner.

## Reviewer notes

### Mechanism

Unverified code. Trade entry 41290f43 admits an allowlisted caller (slot-8 mapping; the owner is on it). For a flash loan the executor delegatecalls the module it stores under the lender's name; for Morpho that is 0x9192f4d5 (module-registry). The module recovers a signer and requires it to equal slot 4 of the executor, its owner (module-signer), then raises the nonce in slot 7. A second module, 0x7ee24313, makes the same comparison (module-2-signer). setOwner (0x13af4035) requires CALLER == slot 4.

Rated MEDIUM (exposure rubric, step 3; census on #5908, 2026-12-28). setOwner can name an account, but here the owner also signs. A post-quantum owner would end the forgeries and the trades with them, because neither module asks a contract signer. The fix is a new executor, or new modules with another check. The executor holds no ETH or WETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed signer: the recovered address is not a constant in the runtime.
- Ruled out: ERC-1271 path: selector 0x1626ba7e absent from the executor and the module.
- Fork replay of trade 0xfe618aa4 at its parent block: the one ecrecover runs in the Morpho module and returns the owner.

### Questions

- Which tokens does any account approve to 0x2d53a516 (Approval logs with this address as spender up to block 26,438,999)? That is what a forged order could reach beyond the executor's own balance.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW to MEDIUM (#5908), step 3: LOW had cited the balance. setOwner can name an account, but the owner also signs the trades.
