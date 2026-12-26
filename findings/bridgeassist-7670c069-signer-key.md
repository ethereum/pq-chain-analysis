---
id: bridgeassist-7670c069-signer-key
format: 2
title: "CREO bridge clone pays out on one relayer's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key pays out the CREO held; a timelock with a two-day delay runs the manager role."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7670c0690372d5a9b869370938a7e812cbe17a59"
  name: "BridgeAssist"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7670c0690372d5a9b869370938a7e812cbe17a59#code
  proxy_of: "0xbfc88418abb3054c16c21ba404387751a114847d"
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the CREO to a bridge that checks a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xbfc88418abb3054c16c21ba404387751a114847d"
  file: "contracts/BridgeAssist.sol"
  line: 565
  has: "return ECDSAUpgradeable.recover(data, signature);"
  says: "each relayer signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0xbfc88418abb3054c16c21ba404387751a114847d"
  file: "contracts/BridgeAssist.sol"
  line: 265
  has: "if (_verify(hashedData, signatures[i]) != relayers[i]) {"
  says: "fulfill reverts unless the recovered address equals the stored relayer"
  for:
  - evidence-1
  - what
- id: "relayers"
  call: "0x7670c0690372d5a9b869370938a7e812cbe17a59"
  fn: "relayersLength()(uint256)"
  is: "1"
  says: "one relayer is stored"
  for:
  - evidence-1
- id: "threshold"
  call: "0x7670c0690372d5a9b869370938a7e812cbe17a59"
  fn: "relayerConsensusThreshold()(uint256)"
  is: "1"
  says: "one relayer signature suffices"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0xbfc88418abb3054c16c21ba404387751a114847d"
  file: "contracts/BridgeAssist.sol"
  lines: [340, 368]
  has: "relayers = relayers_;"
  says: "setRelayers replaces the relayer list and threshold"
  for:
  - evidence-2
- id: "setter-role"
  source: "0xbfc88418abb3054c16c21ba404387751a114847d"
  file: "contracts/BridgeAssist.sol"
  line: 343
  has: ") external onlyRole(MANAGER_ROLE) {"
  says: "only MANAGER_ROLE can call setRelayers"
  for:
  - evidence-2
  - justification
  - action
- id: "mgr"
  call: "0x7670c0690372d5a9b869370938a7e812cbe17a59"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", "0x3d84ca08cc22c506cdc19e2decc9f00fd3bae8a6"]
  is: "true"
  says: "the timelock holds MANAGER_ROLE"
  for:
  - evidence-2
  - justification
  - action
- id: "delay"
  call: "0x3d84ca08cc22c506cdc19e2decc9f00fd3bae8a6"
  fn: "getMinDelay()(uint256)"
  is: "172800"
  says: "the timelock's minimum delay is 172,800 seconds, two days"
  for:
  - evidence-2
  - justification
  - action
- id: "payout"
  tx: "0x9fc5cc5f68675c5c32406a1b7cbbfc7c1310bba08a913e45256884f42d1b4ff4"
  to: "0x7670c0690372d5a9b869370938a7e812cbe17a59"
  ok: true
  says: "a fulfill call to this bridge succeeded at block 26,433,270"
  for:
  - evidence-3
- id: "held"
  call: "0xe636f94a71ec52cc61ef21787ae351ad832347b7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7670c0690372d5a9b869370938a7e812cbe17a59"]
  is: "560147573797196917138479312"
  says: "it holds 560,147,573.8 CreoEngine at the block"
  for:
  - what
  - whose
- id: "not-paused"
  call: "0x7670c0690372d5a9b869370938a7e812cbe17a59"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfill compares the ECDSA-recovered address with relayers[i] (line 265), one relayer and threshold 1; MANAGER_ROLE is a 2-day timelock; holds 560M CREO; not paused"
  claims: "02629b19ba7f23cc39ccab622784591d843c625a523f5de01da8f3c0cb550a1b"
related:
- bridgeassist-7670c069-rotate-signer-before-migrating
---

## What happens

This bridge pays CREO to users who moved it from another chain, on the signature of one relayer key, checked with ECDSA. A quantum attacker who derives that key can pay itself all the CREO the bridge holds.

## Evidence

- [fulfill](https://etherscan.io/address/0xbfc88418abb3054c16c21ba404387751a114847d#code) recovers each signature with ECDSA and compares it with the stored relayer; one relayer is set and one signature suffices.
- setRelayers replaces the relayers; the manager role is held by a [timelock](https://etherscan.io/address/0x3d84ca08cc22c506cdc19e2decc9f00fd3bae8a6) with a two-day delay.
- A recent [payout](https://etherscan.io/tx/0x9fc5cc5f68675c5c32406a1b7cbbfc7c1310bba08a913e45256884f42d1b4ff4) through this bridge succeeded.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the verified BridgeAssist code at 0xbfc88418. fulfill (lines 239-309) requires one signature slot per stored relayer, recovers each non-empty one with OpenZeppelin ECDSA (_verify, line 565, Solidity ecrecover with all gas) and reverts unless it equals relayers[i] (line 265); it then needs relayerConsensusThreshold matches (line 280) and transfers the token to the recipient. setRelayers (lines 340-368) is MANAGER_ROLE only; MANAGER_ROLE and DEFAULT_ADMIN_ROLE are held by an OpenZeppelin TimelockController 0x3d84ca08 with a 172,800-second minimum delay, whose proposer is a 2-of-3 Safe 0x739cbe8a. The manager can also withdraw tokens (lines 426-432) and pause. The contract is not paused. Rated MEDIUM (exposure rubric, step 3): a new deployment that the managers move users to.

### Checks

- eth_getCode at block 26,700,000: 45 bytes
- EIP-1167 clone of 0xbfc88418abb3054c16c21ba404387751a114847d (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x7670c0690372d5a9b869370938a7e812cbe17a59: verified, name BridgeAssist
- Sourcify for 0xbfc88418abb3054c16c21ba404387751a114847d: verified, name BridgeAssist
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause backed by a check.
