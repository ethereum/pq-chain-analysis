---
id: sotokenbridge-1af9d26f-rotate-signer-before-migrating
format: 2
title: SO token bridge minting stops if Wormhole guardians take real code
status: confirmed
severity: HIGH
justification: "If seven guardians' accounts take real code, tokens sent here never arrive unless their admin admits another bridge."
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  name: SOTokenBridge
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x8d7efffc797aa721c52e783485dc04e2d08246f7'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: "SO's token admin: let a bridge that needs no guardian mint both tokens before seven guardians' accounts take real code."
evidence_level: source
sources:
- who: "skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42, Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bridgeIn has no caller check and is live, paused() false; wormhole is immutable and no upgrade selector exists"
  claims: "15e90f379769013e4ec25fb02cccea229c3532c7726d7f2d5e2666721556772e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH on reading: tokens burned on Solana can't be minted unless the tokens' admin admits another bridge; that grant passes for both tokens. Card corrected. Checks re-ran."
  claims: "2760b6a77ad5140bcfb04832297f7757201bb68942f3bd8d7e4fc36dcb393c64"
related: []
unfixed: third-party
checks:
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: the Wormhole core installs a new guardian set from a governance message
  for: [notes]
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for: [notes]
- id: immutable
  source: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  file: contracts/SOTokenBridge.sol
  line: 33
  has: IWormhole public immutable wormhole;
  says: the Wormhole verifier is immutable
  for:
  - what
  - evidence-1
  - justification
  - evidence-2
  - action
- id: verify
  source: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  file: contracts/SOTokenBridge.sol
  line: 164
  has: (IWormhole.VM memory vm, bool valid, string memory reason) = wormhole.parseAndVerifyVM(encodedVAA);
  says: bridgeIn requires a valid Wormhole message
  for:
  - what
  - evidence-1
- id: mint
  source: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  file: contracts/SOTokenBridge.sol
  line: 187
  has: ISOToken(token).bridgeMint(to, uint256(amount));
  says: bridgeIn mints the token to the recipient
  for:
  - what
  - evidence-2
- id: owner
  call: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  fn: owner()(address)
  is: '0x8d7efffc797aa721c52e783485dc04e2d08246f7'
  says: the bridge owner
  for:
  - action
  - admin
- id: no-upgrade
  selector: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - justification
  - evidence-2
  - action
- id: no-upgrade2
  selector: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: there is no upgrade-and-call function
  for:
  - justification
  - evidence-2
  - action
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
  - evidence-3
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
  - evidence-3
- id: not-paused
  call: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block, so bridgeIn runs
  for:
  - notes
- id: token-1
  call: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  fn: 'tokens(uint8)(address)'
  args: ['1']
  is: '0x53e6e80cee45e85846e0ea263be35210b8ed4e48'
  says: "the bridge mints this token as number 1"
  for: [what, notes]
- id: admit-1
  call: '0x53e6e80cee45e85846e0ea263be35210b8ed4e48'
  data: '0x2f2ff15d52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x8d7efffc797aa721c52e783485dc04e2d08246f7'
  is: '0x'
  says: "its admin can give another bridge the right to mint"
  for: [what, justification, action, notes]
- id: token-2
  call: '0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d'
  fn: 'tokens(uint8)(address)'
  args: ['2']
  is: '0xc0260061518e050dddcb03b852c9e60527f36352'
  says: "the bridge mints this token as number 2"
  for: [what, notes]
- id: admit-2
  call: '0xc0260061518e050dddcb03b852c9e60527f36352'
  data: '0x2f2ff15d52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x8d7efffc797aa721c52e783485dc04e2d08246f7'
  is: '0x'
  says: "its admin can give another bridge the right to mint"
  for: [what, justification, action, notes]
---

## What happens

This bridge mints SO tokens when a Wormhole message says they were burned on Solana. Nobody can make a guardian vouch, so once seven of the 19 guardians' accounts take real code, no message passes. Users who burned on Solana get nothing here unless the tokens' admin admits another bridge.

## Evidence

- [bridgeIn](https://etherscan.io/address/0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d#code) mints only after the immutable Wormhole core verifies a message.
- The [contract](https://etherscan.io/address/0x1af9d26f3ef9c6d0e8d787376af8da41e0e66d9d#code) has no upgrade function or Wormhole setter.
- [Wormhole core](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) recovers each guardian signature with ecrecover; 13 of 19 guardians form a quorum.

## Reviewer notes

### Mechanism

Users who burned on Solana lose. The verifier here is fixed; the account that owns the bridge is also the tokens' admin and can grant BRIDGE_ROLE to another bridge.

bridgeIn calls wormhole.parseAndVerifyVM, checks the Solana emitter, token id and target chain, then bridgeMint to the recipient. wormhole is immutable and set in the constructor; the contract has no upgrade selector. The owner can set token routes, pause and change the Solana emitter, but cannot replace the verifier. Under EIP-8151 a guardian with real code stops counting, so bridgeIn reverts. The update is a guardian-set upgrade in the Wormhole core (submitNewGuardianSet), signed by the current set's 13-of-19 quorum: one guardian migrating leaves 18 of 19, enough for 13.

### Checks

- bridgeIn: parseAndVerifyVM at contracts/SOTokenBridge.sol line 164; bridgeMint at line 187.
- wormhole is immutable at line 33; setToken is onlyOwner at line 105.
- No upgradeTo or upgradeToAndCall selector; owner() at block 26,660,000: 0x8d7efffc797aa721c52e783485dc04e2d08246f7.
- paused() is false at block 26,660,000: bridgeIn, which is whenNotPaused, is live.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: the guardians replace their keys by a 13-of-19 guardian-set upgrade.
- 2026-12-25: #5360 (second reader): "a guardian" corrected to seven of 19. The card now says who loses. HIGH stands without the guardians' own vote: the token admin's direct call admits another bridge.
