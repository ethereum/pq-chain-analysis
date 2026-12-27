---
id: deviumbridgevault-9066a2ab-validator-signatures
format: 2
title: Devium vault releases locked tokens on two of three validators' signatures
status: confirmed
severity: CRITICAL
justification: "Two forged validator keys release whatever users lock; only other ECDSA keys can replace them, and locking is open."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff"
  name: DeviumBridgeVault
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff#code
  proxy_of:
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
action: "Lock no tokens here; deploy a vault that checks post-quantum validator signatures and send users to it."
evidence_level: bytecode
checks:
- id: unlocksel
  selector: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: unlock(bytes32,address,address,uint256,uint256,bytes[])
  says: the vault has the signed unlock function
  for:
  - what
- id: threshold
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: SIGNATURE_THRESHOLD()(uint256)
  is: 2
  says: two signatures are required
  for:
  - what
  - evidence-1
  - justification
- id: validators
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: validators()(address[3])
  is:
  - '0x389c95530a6a663c12e221298e35deee1cf1731b'
  - '0x541417de330b4fc54b7fa6076b13bbe9f324fed7'
  - '0x384b26a5415750ef2940cafa5577efb6430f0141'
  says: three validators are stored
  for:
  - what
- id: ecrec
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
  - evidence-1
  - justification
- id: isval
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 81165f9081526008602052604090205490915060ff166116055760405163de8e9f3b
  says: the recovered address must be marked in the validator mapping (slot 8), else UnauthorizedValidator
  for:
  - what
  - evidence-1
- id: locksel
  selector: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: lock(address,uint256,address,uint256)
  says: users lock tokens through lock
  for:
  - whose
  - what
- id: lockopen
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 5b5f80610e54610689565b610e5c6106af56
  says: lock checks only the pause flag and re-entry, no role, so any user can lock
  for:
  - evidence-2
  - whose
  - what
- id: setsel
  selector: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: setValidators(address[3])
  says: the vault has a function that sets the validators
  for:
  - justification
- id: setguard
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 5b5f61092a8161125a565b61093261126456
  says: setValidators checks role 0 (DEFAULT_ADMIN_ROLE) for the caller, then the paused requirement
  for:
  - evidence-3
  - justification
  - notes
- id: pausedreq
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 5b60015460ff166106ad57604051638dfc202b
  says: that requirement reverts with ExpectedPause unless the vault is paused
  for:
  - evidence-3
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  is: 0
  says: the vault holds no ETH
  for:
  - notes
- id: eth
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: isTokenEnabled(address)(bool)
  args:
  - '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  is: false
  says: ETH deposits are not enabled
  for:
  - notes
- id: domain
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - DeviumBridgeVault
  - '1'
  - 1
  - '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract names itself DeviumBridgeVault
  for:
  - name
- id: no-proxy
  storage: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
  - action
- id: no-upgrade
  selector: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - action
- id: order
  bytecode: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  has: 5b826001600160a01b0316816001600160a01b03161161163757604051632c27
  says: each recovered validator must be above the previous one, else revert 0x2c27d7a3, so two signatures need two distinct validators
  for:
  - what
  - evidence-1
- id: govrole
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  is: true
  says: the governance contract 0x2aa2...fadf holds DEFAULT_ADMIN_ROLE
  for:
  - what
  - notes
- id: govaddr
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: governance()(address)
  is: '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  says: the vault names this address its governance
  for:
  - notes
- id: govsig
  call: '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  fn: SIGNATURE_THRESHOLD()(uint256)
  is: 2
  says: governance acts on two signatures
  for:
  - what
  - notes
- id: govsigners
  call: '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  fn: signers()(address[3])
  is:
  - '0x52a47a79a50497de18354a40ece89c90a865a5d3'
  - '0xa99048eebc5a6a84abf97d7aabb27c5f4936098e'
  - '0x16f983db9f39466f710b9f1ddcb3cde8dccf019b'
  says: governance has three signers
  for:
  - what
  - notes
- id: govecrec
  bytecode: '0x2aa2839c0258dde8a43b7b4eb55e6d3f10c4fadf'
  has: 60019060a0016020604051602081039080840390855afa
  says: governance checks its signatures with the ecrecover precompile (ECDSA)
  for:
  - what
  - notes
- id: notpaused
  call: '0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block, so unlock is live
  for:
  - what
  - notes
sources:
- who: "skylenet:T-01a261e8-8d20-7160-bd8c-beb54c5406ad"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2617d-053f-7132-a702-957a7ced904a, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: unlock recovers via ecrecover, requires mapped validators in ascending order (distinct), threshold 2; lock open; no proxy or upgrade"
  claims: "193a76d085e797bcc14767703ce3522e30f6b845a67da6425f7160abfb8d626a"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock ecrecovers ascending mapped validators, threshold 2, vault unpaused (checks threshold, isval, order, notpaused); no proxy/upgrade; ETH 0 stated, tokens unread"
  claims: "ca2fc7760cb30e81e4c6d0d07a520cc29b982bae790f5f2eb844fc26372a7951"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 22 checks re-ran ok at block 26,600,000: unlock needs 2 of 3 validator ECDSA signatures; setValidators installs other ECDSA keys while paused, and locking stays open."
  claims: "c1a8476019201286db9567e5eaea639c11b487c67ab0f60364a878fae8ac98d5"
related: []
---

## What happens

The vault takes users' token deposits and releases them on two of its three validators' ECDSA signatures. It is unpaused, so unlock is live. It holds no ETH; tokens were not read. Forging two validator keys releases whatever is locked; its governance, 2-of-3 ECDSA, can replace them while paused.

## Evidence

- [unlock](https://etherscan.io/address/0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff#code) recovers each signature with the ecrecover precompile, two of three counting only mapped validators.
- [lock](https://etherscan.io/address/0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff#code) takes any user's tokens in, gated only by the pause flag.
- [setValidators](https://etherscan.io/address/0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff#code) needs the deploy-time admin role and a paused vault, and only installs three new ECDSA keys.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. unlock (selector 0x7570bbc6) requires the vault unpaused and not re-entered, builds an EIP-712 digest, and for each signature calls the ecrecover precompile (offset 0x1c22); the recovered address must be marked in the isValidator mapping (slot 8), else UnauthorizedValidator, and must be above the previous signer, else revert 0x2c27d7a3, so each validator counts once. SIGNATURE_THRESHOLD is 2 and VALIDATOR_COUNT 3; the validators sit in slots 5 to 7 (0x389c9553, 0x541417de, 0x384b26a5). lock (selector 0x8f1a92a1 shape, address,uint256,address,uint256) checks only the pause flag and re-entry, so any user can lock tokens. setValidators (0x2f29d581) checks DEFAULT_ADMIN_ROLE, then requires the paused flag (ExpectedPause otherwise), and writes three new addresses; grantRole, revokeRole and renounceRole revert with RoleChangesDisabled, so the role holders set at deployment stay: the governance address 0x2aa2...fadf (checks govaddr, govrole) holds DEFAULT_ADMIN_ROLE; it acts on two of three signers' ECDSA signatures (govsig, govsigners, govecrec). The vault is not paused at the block (notpaused), so the signed unlock path is live. At block 26,600,000 the vault holds no ETH (the balance is 0), ETH deposits are disabled. Token balances and other fund-moving functions were not read (source unverified). The code is immutable: no proxy, no upgrade selector. Rated CRITICAL (step 3; the owner's census session, 2026-12-26): a contract that can still take in or release value is rated as if it does. The governance that can replace the validators acts on ECDSA signatures too.

### Checks

- eth_getCode at block 26,600,000: 8,632 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x9066a2abe2c7f2fc698b9b95f378ae0af02206ff: not verified
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Holds no ETH at block 26,600,000; token balances were not read, and tokens locked later are exposed the same way.
- setValidators installs other ECDSA keys; it does not end the exposure.
- Evidence is bytecode: the source is unverified; a second reader read the unlock loop's validator and ordering checks in the runtime code.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked for #1638 from the runtime bytecode: signers must be strictly ascending, so the quorum counts distinct validators; backed immutability with checks and tied the evidence and action to their checks.
- 2026-12-26: MEDIUM to CRITICAL (the owner's census session, 2026-12-26): rated by design, not by what it holds.
