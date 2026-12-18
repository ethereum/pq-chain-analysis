---
id: validator-93746538-rotate-signer-before-migrating
format: 2
title: 'Validator: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Unlock is shut at the block (bridge stopped). Its manager can restart it; then a signer with real code breaks unlocks.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  name: Validator
  code: verified
  code_url: https://etherscan.io/address/0x93746538d4519c809827205bd1c2c7a0e15bd74b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4be5ef97b7cfd37f536324c7f18a2ffde5892074'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 114
impact: liveness
action: Replace the signer with setOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  file: Validator.sol
  line: 194
  has: 'require(recoverSigner(prefixed(hash), signature) == oracle, "Validator: invalid signature");'
  says: createUnlock recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  file: Validator.sol
  line: 202
  has: function setOracle
  says: setOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xd513b05905cdd1d5595b384a97ebea15d1e79f97'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - notes
  - justification
  - what
- id: signed-tx
  tx: '0xc57cc3ab3cd79b75026336a5ede496e6cef1b561de83a20833c7f6b6e38d070f'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - notes
- id: only-bridge
  source: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  file: Validator.sol
  line: 138
  has: 'require(msg.sender == bridge, "Validator: caller is not the bridge");'
  says: createUnlock (onlyBridge) runs only when its bridge calls it
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: bridge-fixed
  source: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  file: Validator.sol
  line: 150
  has: bridge = _bridge;
  says: the bridge is written in the constructor; no other line writes it
  for:
  - notes
- id: bridge
  call: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  fn: bridge()(address)
  is: '0xbbbd1bbb4f9b936c3604906d7592a644071de884'
  says: the bridge at the block
  for:
  - what
  - evidence-3
  - notes
- id: bridge-validator
  call: '0xbbbd1bbb4f9b936c3604906d7592a644071de884'
  fn: validator()(address)
  is: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  says: the bridge still points at this validator
  for:
  - evidence-3
  - notes
- id: unlock-active
  source: '0xbbbd1bbb4f9b936c3604906d7592a644071de884'
  file: Bridge.sol
  lines:
  - 1582
  - 1584
  has: bytes calldata signature) external isActive { // Create message hash and validate the signature IValidator(validator).createUnlock(
  says: the bridge's unlock, which calls createUnlock, carries the isActive modifier
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: active-condition
  source: '0xbbbd1bbb4f9b936c3604906d7592a644071de884'
  file: Bridge.sol
  line: 1490
  has: 'require(active, "Bridge: is not active");'
  says: isActive reverts unless the bridge is active
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: active-now
  storage: '0xbbbd1bbb4f9b936c3604906d7592a644071de884'
  slot: '0x1'
  is: '0x000000000000000000000093746538d4519c809827205bd1c2c7a0e15bd74b00'
  says: slot 1 packs active (lowest byte, 0) with the validator address, so the bridge is stopped at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: active-before
  storage: '0xbbbd1bbb4f9b936c3604906d7592a644071de884'
  slot: '0x1'
  is: '0x000000000000000000000093746538d4519c809827205bd1c2c7a0e15bd74b01'
  at: 26330000
  says: the bridge was active at block 26,330,000
  for:
  - notes
- id: start
  source: '0xbbbd1bbb4f9b936c3604906d7592a644071de884'
  file: Bridge.sol
  lines:
  - 1708
  - 1709
  has: function startBridge() external onlyRole(BRIDGE_MANAGER) { active = true;
  says: a holder of the bridge manager role can restart the bridge
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: manager
  call: '0xbbbd1bbb4f9b936c3604906d7592a644071de884'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x77eacfcb6207f26b72edc4f15c48e5518843e7e98ccfd7e0d6c16f92ed1fef8d', '0x4be5ef97b7cfd37f536324c7f18a2ffde5892074']
  is: true
  says: the validator's owner holds the bridge manager role on the bridge
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0x93746538d4519c809827205bd1c2c7a0e15bd74b'
  fn: owner()(address)
  is: '0x4be5ef97b7cfd37f536324c7f18a2ffde5892074'
  says: the validator's owner at the block
  for:
  - action
  - evidence-2
  - notes
- id: owner-code
  code: '0x4be5ef97b7cfd37f536324c7f18a2ffde5892074'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x4be5ef97b7cfd37f536324c7f18a2ffde5892074'
  min: 1
  says: the owner's account has sent transactions, so it can restart the bridge
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createUnlock (Validator.sol:194) accepts only the stored oracle (slot 3 = 0xd513\u20269f97, no code); bridge stopped (slot 1 active=0), owner holds BRIDGE_MANAGER for startBridge; setOracle:202"
  claims: "3bc6cd624015124fd9919bb87cecd1eab5c07ff1184de367a6cf677f86e147d6"
related: []
---

## What happens

Validator checks the oracle's ECDSA signature in createUnlock, which only its bridge may call, but the bridge is stopped at the block, so it is shut. The bridge manager can restart it; then an oracle that takes real code breaks unlocks. EIP-7702 delegations still work. setOracle replaces it first.

## Evidence

- [createUnlock](https://etherscan.io/address/0x93746538d4519c809827205bd1c2c7a0e15bd74b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracle](https://etherscan.io/address/0x93746538d4519c809827205bd1c2c7a0e15bd74b#code) replaces the signer (owner only); [startBridge](https://etherscan.io/address/0xbbbd1bbb4f9b936c3604906d7592a644071de884#code) restarts the bridge (bridge manager only).
- Only the [bridge](https://etherscan.io/address/0xbbbd1bbb4f9b936c3604906d7592a644071de884) calls createUnlock, from unlock, which needs it active; it is stopped at the block. The owner, an account without code, is its manager.

## Reviewer notes

### Mechanism

createUnlock (Validator.sol, line 177) recovers a signer on line 194 and tests it on line 194 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setOracle (Validator.sol, line 202) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). It last recovered a signature on record on 2026-11-04, recovering 0xd513…9f97; 114 transactions called the address in the 90 days before the block.
- The signature path is dormant: createUnlock is onlyBridge (line 138), and the bridge, fixed in the constructor (line 150), is 0xbbbd1bbb4f9b936c3604906d7592a644071de884, whose unlock (Bridge.sol line 1582) needs isActive (line 1490); storage slot 1 of the bridge has active = 0 at the block (it was 1 at block 26,330,000). The validator's owner 0x4be5ef97b7cfd37f536324c7f18a2ffde5892074, an account without code that has sent transactions, holds BRIDGE_MANAGER and can call startBridge (line 1708); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#518) states the stopped bridge and the bridge manager's way to restart it; migration notice and rating stand.
