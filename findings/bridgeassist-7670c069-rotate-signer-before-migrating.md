---
id: bridgeassist-7670c069-rotate-signer-before-migrating
format: 2
title: CREO bridge relayer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Payouts stop only if the relayer moves to real code; the manager can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7670c0690372d5a9b869370938a7e812cbe17a59'
  name: BridgeAssist
  code: verified
  code_url: https://etherscan.io/address/0xbfc88418abb3054c16c21ba404387751a114847d#code
  proxy_of: '0xbfc88418abb3054c16c21ba404387751a114847d'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the relayer with setRelayers through the timelock, two days ahead, before moving its account to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xbfc88418abb3054c16c21ba404387751a114847d'
  file: contracts/BridgeAssist.sol
  line: 565
  has: return ECDSAUpgradeable.recover(data, signature);
  says: each relayer signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbfc88418abb3054c16c21ba404387751a114847d'
  file: contracts/BridgeAssist.sol
  line: 265
  has: if (_verify(hashedData, signatures[i]) != relayers[i]) {
  says: fulfill reverts unless the recovered address equals the stored relayer
  for:
  - evidence-1
  - justification
  - what
- id: relayers
  call: '0x7670c0690372d5a9b869370938a7e812cbe17a59'
  fn: relayersLength()(uint256)
  is: '1'
  says: one relayer is stored
  for:
  - evidence-1
  - what
- id: relayer0
  call: '0x7670c0690372d5a9b869370938a7e812cbe17a59'
  fn: relayers(uint256)(address)
  args:
  - '0'
  is: '0x1f45b92a6225eaddcc5bacd9ae1f6d43110d7fe7'
  says: the stored relayer is 0x1f45b92a
  for:
  - what
- id: threshold
  call: '0x7670c0690372d5a9b869370938a7e812cbe17a59'
  fn: relayerConsensusThreshold()(uint256)
  is: '1'
  says: one relayer signature suffices
  for:
  - evidence-1
  - what
- id: relayer-eoa
  code: '0x1f45b92a6225eaddcc5bacd9ae1f6d43110d7fe7'
  is: empty
  says: the relayer account has no code at the block
  for:
  - notes
- id: token
  call: '0x7670c0690372d5a9b869370938a7e812cbe17a59'
  fn: TOKEN()(address)
  is: '0xe636f94a71eC52Cc61eF21787aE351AD832347B7'
  says: the bridged token
  for:
  - what
- id: token-sym
  call: '0xe636f94a71ec52cc61ef21787ae351ad832347b7'
  fn: symbol()(string)
  is: CREO
  says: the bridged token is CREO
  for:
  - what
- id: held
  call: '0xe636f94a71ec52cc61ef21787ae351ad832347b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7670c0690372d5a9b869370938a7e812cbe17a59'
  is: '561535697681246768277891826'
  says: the bridge holds about 561.5 million CREO
  for:
  - notes
- id: setter
  source: '0xbfc88418abb3054c16c21ba404387751a114847d'
  file: contracts/BridgeAssist.sol
  lines:
  - 340
  - 368
  has: relayers = relayers_;
  says: setRelayers replaces the relayer list and threshold
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-role
  source: '0xbfc88418abb3054c16c21ba404387751a114847d'
  file: contracts/BridgeAssist.sol
  line: 343
  has: ) external onlyRole(MANAGER_ROLE) {
  says: only MANAGER_ROLE can call setRelayers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mgr
  call: '0x7670c0690372d5a9b869370938a7e812cbe17a59'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x3d84ca08cc22c506cdc19e2decc9f00fd3bae8a6'
  is: 'true'
  says: the timelock holds MANAGER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delay
  call: '0x3d84ca08cc22c506cdc19e2decc9f00fd3bae8a6'
  fn: getMinDelay()(uint256)
  is: '172800'
  says: the timelock's minimum delay is 172,800 seconds, two days
  for:
  - action
  - evidence-2
- id: proposer
  call: '0x3d84ca08cc22c506cdc19e2decc9f00fd3bae8a6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x739cbe8a132ad472975f5b569bcd25d4bdf13b4f'
  is: 'true'
  says: a Safe is the timelock's proposer
  for:
  - justification
  - what
- id: safe-threshold
  call: '0x739cbe8a132ad472975f5b569bcd25d4bdf13b4f'
  fn: getThreshold()(uint256)
  is: '2'
  says: the proposer Safe needs 2 signatures
  for:
  - notes
- id: backend
  source: '0xbfc88418abb3054c16c21ba404387751a114847d'
  file: contracts/BridgeAssist.sol
  line: 112
  has: '@param relayers_ Backend signers'
  says: the relayers are the team's backend signers
  for:
  - action
- id: unpaused
  call: '0x7670c0690372d5a9b869370938a7e812cbe17a59'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - what
- id: payout
  tx: '0x9fc5cc5f68675c5c32406a1b7cbbfc7c1310bba08a913e45256884f42d1b4ff4'
  to: '0x7670c0690372d5a9b869370938a7e812cbe17a59'
  ok: true
  says: a fulfill call to this bridge succeeded at block 26,433,270
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7670c069, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeAssist clone for CREO: payouts need an ECDSA signature from one stored relayer (threshold 1,
    codeless); the manager role, held by a two-day TimelockController proposed by a 2-of-3 Safe, can replace it
    with setRelayers. Holds about 561.5M CREO (unpriced). INFORMATIONAL PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fulfill (BridgeAssist.sol:239-309) requires the one stored relayer's ECDSA signature (line 265, threshold 1); setRelayers (340-368) is MANAGER_ROLE, held by a 2-day timelock; not paused"
  claims: "cc3bf2a263d61ea49a914912c27a30b7c63f247dd69845dfde3bcff58f32326b"
related: []
---

## What happens

This bridge pays out CREO tokens sent from other chains when its one stored relayer signs the transfer with ECDSA. If the relayer moves its account to real code, payouts stop until the manager replaces it; an EIP-7702 delegation keeps working.

## Evidence

- [fulfill](https://etherscan.io/address/0xbfc88418abb3054c16c21ba404387751a114847d#code) recovers each signature with ECDSA and compares it with the stored relayer; one relayer is set and one signature suffices.
- setRelayers replaces the relayers; the manager role is held by a [timelock](https://etherscan.io/address/0x3d84ca08cc22c506cdc19e2decc9f00fd3bae8a6) with a two-day delay.
- A recent [payout](https://etherscan.io/tx/0x9fc5cc5f68675c5c32406a1b7cbbfc7c1310bba08a913e45256884f42d1b4ff4) through this bridge succeeded.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the verified BridgeAssist code at 0xbfc88418. fulfill (lines 239-309) requires one signature slot per stored relayer, recovers each non-empty one with OpenZeppelin ECDSA (_verify, line 565, Solidity ecrecover with all gas) and reverts unless it equals relayers[i] (line 265); it then needs relayerConsensusThreshold matches (line 280) and transfers the token to the recipient. At the block the relayer list is one EOA, 0x1f45b92a (no code, nonce 0), and the threshold is 1, so a relayer account with real code would make every payout revert. setRelayers (lines 340-368) is MANAGER_ROLE only; MANAGER_ROLE and DEFAULT_ADMIN_ROLE are held by an OpenZeppelin TimelockController 0x3d84ca08 with a 172,800-second minimum delay, whose proposer is a 2-of-3 Safe 0x739cbe8a. The manager can also withdraw tokens (lines 426-432) and pause. The bridge holds 561,535,697.68 CREO (unpriced, so value 0). The contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a relayer with code: _verify only calls ECDSA recover (line 565) and fulfill compares the result directly (line 265).
- Ruled out: a fixed gas amount: the recovery is Solidity ecrecover, which forwards all gas.
- Ruled out: an unused clone: a fulfill transaction to this address succeeded at block 26,433,270 and the contract is not paused.
- Ruled out: a dead manager: the timelock holding MANAGER_ROLE has a proposer, a 2-of-3 Safe; the original deployer 0x15371272 no longer holds either role.
- Ruled out: the implementation 0xbfc88418 itself is a separate row and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
