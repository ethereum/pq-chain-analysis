---
id: trustedsignerfeecalculator-1fc65a1d-rotate-signer-before-migrating
format: 2
title: 'This contract: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No pool requires a signature at the block. A role holder can gate one; then a signer with real code blocks its swaps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  name: TrustedSignerFeeCalculator
  code: verified
  code_url: https://etherscan.io/address/0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Before a signer's account moves to real code, use addTrustedSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 205
  has: (address recoveredSigner,,) = messageHash.tryRecover(signature);
  says: trackSwap recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 208
  has: if (recoveredSigner != poolSigner.signer) {
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 269
  has: function addTrustedSigner
  says: addTrustedSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: gate-condition
  source: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 153
  has: if (!settings.enabled) {
  says: trackSwap returns before any signature check unless the pool's fair-launch gate is on
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: gate-write
  source: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 117
  has: emit PoolKeyAccessUpdated(_poolId, fairLaunchSettings[_poolId]);
  says: setFlaunchParams, the only writer of a pool's gate, emits PoolKeyAccessUpdated every time
  for:
  - evidence-3
  - notes
- id: gate-never-on
  logs: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  topic: '0x2125a0d7e7007a78d53264fa9f2682396f53ef16d49325d2e44d9648be3f9e14'
  from: 25953548
  count: 0
  says: from its creation block to the block, no PoolKeyAccessUpdated event, so no pool's gate was ever turned on
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: gate-setter
  source: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 99
  has: if (!hasRole(ProtocolRoles.POSITION_MANAGER, msg.sender)) {
  says: only a holder of the PositionManager role can call setFlaunchParams
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: gate-setter-write
  source: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  file: src/contracts/fees/TrustedSignerFeeCalculator.sol
  line: 114
  has: 'fairLaunchSettings[_poolId] = FairLaunchSettings({enabled: enabled, walletCap: walletCap, txCap: txCap});'
  says: setFlaunchParams writes the gate it is given
  for:
  - what
  - evidence-2
  - notes
- id: role-holder
  call: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x00bc5c4f1504c55f3a73056b292d2d3722673d8a05aa5386b1fec45f9f47f0de'
  - '0xe753a351fb498051a09dc130fcc29aebc76525dc'
  is: true
  says: a contract holds the PositionManager role at the block
  for:
  - what
  - notes
- id: role-admin
  call: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x00bc5c4f1504c55f3a73056b292d2d3722673d8a05aa5386b1fec45f9f47f0de'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the PositionManager role
  for:
  - what
  - evidence-3
  - notes
- id: grant
  source: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a holder of a role's admin role can grant that role
  for:
  - what
  - evidence-3
  - notes
- id: admin-role
  call: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
  is: true
  says: the owner holds the default admin role
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565'
  fn: owner()(address)
  is: '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
  is: contract
  says: the owner is a contract
  for:
  - evidence-3
  - notes
- id: owner-threshold
  call: '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 of its owners
  for:
  - evidence-3
  - notes
- id: owner-live
  call: '0x0646441c3ec556c1994420c3f9b0f31279befb6e'
  fn: nonce()(uint256)
  is: 86
  says: the Safe has executed 86 transactions, so it can act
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
  note: "tools/verify_card.py, another model, from --prepare: trackSwap returns unless the pool gate is on (line 153), then needs tryRecover to match a trusted signer (205-212); no 1271 selector; 0 PoolKeyAccessUpdated logs; owner Safe holds admin role"
  claims: "724752f43c9f70ecf94f6190c6280e5e32f01a3e5fc9cfe36f994bee7bd6111a"
related: []
---

## What happens

This contract checks a trusted signer's ECDSA signature on swaps only in pools whose fair-launch gate is on, and no pool has it on at the block. A holder of the PositionManager role can turn it on; the owner can grant that role. Before a signer's account moves to real code, add another signer.

## Evidence

- [trackSwap](https://etherscan.io/address/0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565#code) returns before any signature check unless the pool's fair-launch gate is on; then it accepts only a trusted signer, recovered with ECDSA.
- [setFlaunchParams and addTrustedSigner](https://etherscan.io/address/0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565#code) turn a pool's gate on (PositionManager role only) and add a signer (owner only).
- No pool's gate was ever turned on: no [PoolKeyAccessUpdated](https://etherscan.io/address/0x1fc65a1d8d25c1b2f36c66999254c8681bbb5565#events) event. The owner, a Safe, holds the admin role that grants the PositionManager role.

## Reviewer notes

### Mechanism

trackSwap (src/contracts/fees/TrustedSignerFeeCalculator.sol, line 138) recovers a signer on line 205 and tests it on line 208 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addTrustedSigner (src/contracts/fees/TrustedSignerFeeCalculator.sol, line 269) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: trackSwap returns unless fairLaunchSettings[pool].enabled (line 153), and no pool's gate was ever set: setFlaunchParams, its only writer, emits PoolKeyAccessUpdated (line 117), and none was emitted from creation (block 25,953,548) to the block. setFlaunchParams (lines 99, 114) is callable by PositionManager role holders, which exist; the owner, a Safe needing 3 signatures with nonce 86, holds the default admin role that grants it. The path is not closed for good. No signature recovery by this address is on record; 7 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states that no pool's fair-launch gate is on and that a PositionManager role holder, granted by the owner, can turn it on; migration notice and rating stand.
