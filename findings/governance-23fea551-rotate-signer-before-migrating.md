---
id: governance-23fea551-rotate-signer-before-migrating
format: 2
title: Wormhole's governance executor stops acting if seven guardians take real code
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit guardian signatures; guardians with code cannot vouch there, and only guardians change the
  set.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  name: Governance
  project: wormhole
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: third-party
action: Install a new Wormhole guardian set, signed by 13 guardians, before any guardian's account takes real code.
evidence_level: source
checks:
- id: core
  bytecode: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  has: 98f3c9e6e3face36baad05fe09d375ef1464288b
  says: the contract's code embeds the Wormhole core contract 0x98f3c9e6 as the verifier it calls
  for:
  - what
  - evidence-1
- id: verify
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 119
  has: wormhole.parseAndVerifyVM(encodedVM);
  says: performGovernance accepts a message only on the core contract's guardian signature check
  for:
  - what
  - evidence-1
- id: emitter
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 125
  has: if (vm.emitterChainId != wormhole.governanceChainId()) {
  says: the message must come from the guardians' governance emitter, a check on the signed VAA's own fields
  for:
  - what
  - evidence-1
- id: anycall
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 100
  has: (bool success, bytes memory returnData) = message.governedContract.call(message.callData);
  says: a valid message makes the contract call any contract with any calldata, with no delay
  for:
  - what
  - evidence-1
- id: owner-aave
  call: '0x197a0364267e48b9d46c5ff0e14d0a89c2d9fc1b'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: this contract owns the AAVE NTT manager
  for:
  - what
  - evidence-2
- id: owner-pepe
  call: '0x12e068ae92b4cf4b945cc87a33f890f01c72fdd1'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: this contract owns the PEPE NTT manager
  for:
  - what
  - evidence-2
- id: owner-morpho
  call: '0x1e0fe9dd7256f0950c6c1b69d16235fa7756fa3a'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: this contract owns the MORPHO NTT manager
  for:
  - what
  - evidence-2
- id: owner-bill
  call: '0x53a9bfbbac6d4918c55d5a1580f0470572eabbb7'
  fn: owner()(address)
  is: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  says: this contract owns the BILL NTT manager
  for:
  - what
  - evidence-2
- id: w-admin
  call: '0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  is: true
  says: this contract holds the default admin role of the W token, which grants every other role
  for:
  - notes
- id: team-source
  source: '0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'
  file: src/wormhole/Governance.sol
  line: 59
  has: https://github.com/wormhole-foundation/wormhole
  says: the verified source follows the Wormhole governance packet standard of the wormhole-foundation repository
  for:
  - project
- id: ecdsa
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 93
  has: if(ecrecover(hash, sig.v, sig.r, sig.s) != guardianSet.keys[sig.guardianIndex]){
  says: the Wormhole core recovers each guardian signature with ecrecover and compares it with the guardian at its index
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
  - action
- id: idx
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: '8'
  says: the current guardian set is set 8
  for:
  - what
  - action
- id: rotate
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a new guardian set is installed only from a governance message
  for:
  - justification
  - action
  - evidence-2
- id: current-only
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  lines:
  - 197
  - 199
  has: if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {
  says: a governance message must be signed by the current guardian set
  for:
  - justification
  - action
  - evidence-2
- id: set8tx
  tx: '0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc'
  to: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  ok: true
  says: set 8 was installed by a submitNewGuardianSet in block 26,653,327 sent by an account that is not a guardian
  for:
  - justification
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account vouches in the same transaction
  for:
  - what
  - justification
sources:
- who: skylenet:T-01a28e35-9d4c-7749-beea-2f6fe8802d31, Anthropic Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (Governance.sol 119), anycall (100), owner-* reads of four NTT managers and no other external entry settle it"
  claims: "b57b1058224c3d799b6591f31cfba91e46f471b52233f022ba9d7536aecc998f"
related:
- governance-23fea551-governance-executor
- implementation-98f3c9e6-rotate-signer-before-migrating
---

## What happens

This contract makes any call a guardian governance message names, once the Wormhole core verifies 13 of 19 guardians' ECDSA signatures; relayers submit it. It owns four NTT token managers and cannot change, so seven guardians with real code leave those managers with an owner that can no longer act.

## Evidence

- [performGovernance](https://etherscan.io/address/0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf#code) calls the named contract only after the Wormhole core, fixed in its code, verifies 13 of 19 guardians' ECDSA signatures.
- It owns the NTT managers for AAVE, PEPE, MORPHO and BILL; new guardian sets need the current set's signatures, and [set 8](https://etherscan.io/tx/0x52e03cb81a19a89e816e383eaf228d664c80080cd172815fbac234af2ba50ebc) was sent by a relayer.

## Reviewer notes

### Mechanism

performGovernance (Governance.sol 119-131) has the Wormhole core, whose address is in its code, verify the message, requires the guardians' governance emitter, marks it consumed and calls governedContract with the given data (100). It has no owner, upgrade or other entry. The core needs 13 of the 19 guardians of set 8 (Messages.sol 93) with no code branch, and new guardian sets need the current set (Governance.sol 79, 197-199). Relayers submit, so a guardian's code never runs to vouch. With seven guardians holding code, 12 remain, below 13: the four managers it owns can no longer change transceivers, pause or upgrade, and the W token's admin role is idle.

### Checks

- eth_getCode at block 26,660,000: 3,408 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf: verified, name Governance
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- It is not a proxy and its verifier is in its code.
- Each of the four managers' owner() is this contract at the block; each manager has its own entry.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed for the bridge-consumer discovery task, as a rotate notice the amended EIP-8151 does not cover (relayers submit).
