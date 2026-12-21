---
id: caterc20-b4357054-rotate-signer-before-migrating
format: 2
title: CAT token mints stop if Wormhole guardians take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch, and this token has no owner or verifier setter.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  name: CATERC20
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xb4357054c3da8d46ed642383f03139ac7f090343#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 951
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Deploy a successor token bridge before guardians migrate; this contract has no owner and no verifier setter.
evidence_level: source
sources:
- who: skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: third-party
checks:
- id: wormhole
  call: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: wormhole()(address)
  is: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the token verifies messages with Wormhole core
  for:
  - what
  - evidence-1
- id: verify
  source: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  file: CATERC20.sol
  line: 2261
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole().parseAndVerifyVM(
  says: bridgeIn requires a valid Wormhole message
  for:
  - what
  - evidence-1
- id: mint
  source: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  file: CATERC20.sol
  line: 2292
  has: function mint(address recipient, uint256 amount) public onlyOwner {
  says: the owner can mint, but the owner is the zero address
  for:
  - what
  - evidence-2
- id: owner
  call: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the token has no owner
  for:
  - what
  - evidence-2
  - justification
- id: no-setter
  selector: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: setWormhole(address)
  absent: true
  says: there is no external Wormhole setter
  for:
  - justification
  - evidence-2
- id: no-upgrade
  selector: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - justification
- id: no-upgrade2
  selector: '0xb4357054c3da8d46ed642383f03139ac7f090343'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgrade-and-call function
  for:
  - justification
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover
  for:
  - what
  - justification
  - evidence-1
- id: quorum
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: quorum(uint256)(uint256)
  args:
  - '19'
  is: '13'
  says: 19 guardians need 13 signatures
  for:
  - what
  - justification
  - evidence-1
---

## What happens

This token mints bridged CAT only after the Wormhole core verifies a message. Relayers submit guardian signatures, so a guardian with real code cannot vouch and inbound minting stops. The token has no owner and no function that changes its Wormhole verifier.

## Evidence

- [bridgeIn](https://etherscan.io/address/0xb4357054c3da8d46ed642383f03139ac7f090343#code) mints only after the Wormhole core verifies a message.
- The [token](https://etherscan.io/address/0xb4357054c3da8d46ed642383f03139ac7f090343#code) has no owner and no external Wormhole setter or upgrade function.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 guardians form a quorum.

## Reviewer notes

### Mechanism

bridgeIn calls wormhole().parseAndVerifyVM, checks the emitter against the registered token contracts, then _mint to the recipient. setWormhole is internal and only called from initialize, which is onlyOwner; owner() is the zero address, so the verifier cannot be changed. The contract has no upgrade selector. Guardian signatures stop counting under EIP-8151 once a guardian account has real code, so bridgeIn reverts and inbound transfers cannot mint.

### Checks

- bridgeIn: parseAndVerifyVM at CATERC20.sol line 2261; mint at line 2292.
- setWormhole is internal at line 106 and called only in initialize at line 2197; owner() reads the zero address.
- No setWormhole(address), upgradeTo(address) or upgradeToAndCall(address,bytes) selector in the runtime code.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
