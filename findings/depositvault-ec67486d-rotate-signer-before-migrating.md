---
id: depositvault-ec67486d-rotate-signer-before-migrating
format: 2
title: DepositVault withdrawals stop if Wormhole guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and the owner cannot replace the verifier.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xec67486d91c81540aceeba95aeb197c044601d72"
  name: "DepositVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec67486d91c81540aceeba95aeb197c044601d72#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 14856
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy a successor before any Wormhole guardian account takes real code; the owner cannot change the verifier.
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the vault verifies withdrawals through the fixed Wormhole core, whose 13-of-19 guardian ECDSA quorum relayers submit, so seven migrated guardians stop it and users cannot make them vouch (third-party); the treasury role withdraws directly, so impact is liveness; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "914b76723ee41b66df7d6ec395c41c5f44ec0df98967a06b987cf602da9ac290"
related: []
unfixed: third-party
checks:
- id: core
  call: '0xec67486d91c81540aceeba95aeb197c044601d72'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: 'the contract reads Wormhole core as its verifier'
  for:
  - what
  - evidence-1
- id: verify
  source: '0xec67486d91c81540aceeba95aeb197c044601d72'
  file: src/DepositVault.sol
  line: 359
  has: '(IWormhole.VM memory vm_, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVAA);'
  says: 'the contract accepts a message only after Wormhole verifies its guardian signatures'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0xec67486d91c81540aceeba95aeb197c044601d72'
  file: src/DepositVault.sol
  line: 34
  has: 'IWormhole public immutable wormhole;'
  says: 'the Wormhole verifier is fixed at construction'
  for:
  - justification
  - evidence-3
  - action
- id: no-setter
  selector: '0xec67486d91c81540aceeba95aeb197c044601d72'
  fn: setWormhole(address)
  absent: true
  says: 'there is no external Wormhole setter'
  for:
  - justification
  - evidence-3
  - action
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: 'if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){'
  says: 'the core recovers each guardian signature with ecrecover'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: '19 guardians need 13 signatures'
  for:
  - what
  - justification
  - evidence-1
  - evidence-2
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: 'the current guardian set is set 8'
  for:
  - what
  - notes
- id: balance-0
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec67486d91c81540aceeba95aeb197c044601d72'
  is: '1587869720'
  says: 'the contract holds this USDC balance'
  for:
  - notes
  - whose
- id: balance-1
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xec67486d91c81540aceeba95aeb197c044601d72'
  is: '13282795000'
  says: 'the contract holds this USDT balance'
  for:
  - notes
  - whose
- id: treasury-withdraw
  source: '0xec67486d91c81540aceeba95aeb197c044601d72'
  file: src/DepositVault.sol
  line: 609
  has: 'function emergencyTreasuryWithdraw(address token, uint256 amount) external onlyRole(TREASURY_ROLE) {'
  says: 'the treasury role moves any token out to the treasury by a direct call'
  for:
  - notes
- id: treasury-role
  call: '0xec67486d91c81540aceeba95aeb197c044601d72'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe1dcbdb91df27212a29bc27177c840cf2f819ecf2187432e1fac86c2dd5dfca9'
  - '0x2ce8f1cdc84e2110aa44ab45ef5580a42ff30b85'
  is: true
  says: 'the treasury address holds the treasury role at the block'
  for:
  - notes
---

## What happens

This contract verifies Wormhole messages before it acts. Relayers submit the guardians' signatures, so once seven of the 19 guardians' accounts have real code, which cannot vouch there, the path stops. The Wormhole verifier is fixed in the code.

## Evidence

- [Contract](https://etherscan.io/address/0xec67486d91c81540aceeba95aeb197c044601d72#code) verifies messages with Wormhole core before acting.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers guardian signatures with ecrecover; 13 of 19 guardians form a quorum.
- [Verifier setting](https://etherscan.io/address/0xec67486d91c81540aceeba95aeb197c044601d72#code) has no function that replaces Wormhole core.

## Reviewer notes

### Mechanism

The message path calls the Wormhole core's parseAndVerifyVM before changing state. Relayers supply the guardian signatures. The Wormhole verifier is fixed in the code. Under EIP-8151 a guardian whose account has real code recovers nothing here and cannot vouch, so once seven of the 19 have migrated the 13-signature quorum fails and the path stops for users; with six or fewer, the rest can still rotate the set. The check set reads the verifier, the verification path, the fixed setting and the guardian quorum.

### Checks

- Not locked: the treasury 0x2ce8f1cd holds TREASURY_ROLE and emergencyTreasuryWithdraw (line 609) sends any token to it
  without a message, so the stopped path costs users time, not their deposits (impact liveness).
- The verifier and verification path are read on chain.
- The Wormhole core's ecrecover path and 13-of-19 quorum are read from the core implementation.
- The verifier setting is checked for a replacement path: The Wormhole verifier is fixed in the code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py.
- 2026-12-20: #4017 (second reader): confirmed; quorum wording corrected, and impact liveness, since the treasury role withdraws without a message.
