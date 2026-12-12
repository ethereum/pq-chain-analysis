---
id: testwallet-adf54eda-rotate-signer-before-migrating
format: 2
title: P4SD holder wallet stops signing once its owner account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner key's account takes real code; the operator can rotate that key or upgrade
  the wallet first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  name: TestWallet
  project: p4sd-labs
  code: verified
  code_url: https://etherscan.io/address/0x302deb2867fc79f7de261c8caef706149cfd1aae#code
  proxy_of: '0x302deb2867fc79f7de261c8caef706149cfd1aae'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcce704fb892a61cb87caebcc4b7378d4142ff5d9'
value:
  usd: 8
  basis: held
activity: {}
impact: liveness
action: Upgrade the wallet to ask the owner account through ERC-1271, or replace that key with setOwnerAddress,
  before the account takes real code.
evidence_level: source
checks:
- id: proxycode
  code: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  is: contract
  bytes: 2112
  says: the address runs the 2,112-byte transparent proxy at the block
  for:
  - notes
- id: implcode
  code: '0x302deb2867fc79f7de261c8caef706149cfd1aae'
  is: contract
  bytes: 10324
  says: the implementation code the proxy runs at the block
  for:
  - notes
- id: checkflag
  call: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  fn: _checkSignature()(bool)
  is: true
  says: the wallet's signature check is switched on at the block
  for:
  - justification
  - what
- id: ownerkey
  call: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  fn: getOwnerAddress()(address)
  is: '0xba21594386b4f3999e01d3754b3a45b8a85b9d5f'
  says: the stored owner key the signature check compares against
  for:
  - evidence-1
  - what
- id: operatorkey
  call: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  fn: getOperatorAddress()(address)
  is: '0xa63f34fbcc27fe1a5ae7984a2f14f03f32eac997'
  says: the stored operator key that holds the wallet's settings and rotation powers
  for:
  - what
- id: ownercode
  code: '0xba21594386b4f3999e01d3754b3a45b8a85b9d5f'
  is: empty
  says: 'the owner key''s account holds no code at the block: the migration has not happened'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operatoralive
  nonce: '0xa63f34fbcc27fe1a5ae7984a2f14f03f32eac997'
  is: 9
  says: the operator key is a live account with nine transactions sent
  for:
  - action
- id: ownernonce
  nonce: '0xba21594386b4f3999e01d3754b3a45b8a85b9d5f'
  is: 53
  says: the owner key is a live account with 53 transactions sent
  for:
  - notes
- id: validsig
  source: '0x302deb2867fc79f7de261c8caef706149cfd1aae'
  file: contracts/TestWallet.sol
  lines:
  - 180
  - 189
  has: require(signer == _owner, 'Invalid signer');
  says: a signature counts as the wallet's only when it recovers to the stored owner key
  for:
  - evidence-1
  - justification
  - what
- id: zerorevert
  source: '0x302deb2867fc79f7de261c8caef706149cfd1aae'
  file: contracts/TestWallet.sol
  lines:
  - 222
  - 223
  has: 'require(recoveredAddress != address(0), ''Utils: ecrecover returned 0'');'
  says: 'an account with real code recovers to nothing, which the wallet refuses: the check reverts'
  for:
  - evidence-1
  - justification
  - what
- id: owneronly
  source: '0x302deb2867fc79f7de261c8caef706149cfd1aae'
  file: contracts/TestWallet.sol
  lines:
  - 39
  - 42
  has: require(_owner == msg.sender, 'Caller is not the owner');
  says: spending requires the caller to be the stored owner key, with no signature
  for:
  - what
- id: setowner
  source: '0x302deb2867fc79f7de261c8caef706149cfd1aae'
  file: contracts/TestWallet.sol
  lines:
  - 50
  - 52
  has: function setOwnerAddress(address ownerAddress) public onlyOperator {
  says: the operator can install a new owner key
  for:
  - action
  - justification
- id: adminowner
  call: '0xcce704fb892a61cb87caebcc4b7378d4142ff5d9'
  fn: owner()(address)
  is: '0xa63f34fbcc27fe1a5ae7984a2f14f03f32eac997'
  says: the wallet's upgrade admin is owned by the operator key
  for:
  - action
  - justification
- id: nolowgas
  bytecode: '0x302deb2867fc79f7de261c8caef706149cfd1aae'
  has: '0x5afa'
  says: 'the recovery''s precompile call takes the GAS opcode as its gas operand: no fixed gas amount applies'
  for:
  - notes
- id: probe
  call: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  data: '0x1626ba7e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004158a17b6a484958ff81955ad7ed8a8daf076f42c2f6df5aa35474a69c66ceb1b261bfc56e79be9293568f5b8218b303dd38381115d3db6695fee2ae2b24b1f5251b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signer
  says: with the check on, a signature recovering to another address is refused
  for:
  - what
- id: nftowner
  call: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  fn: ownerOf(uint256)(address)
  args:
  - 6611
  is: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  says: 'the wallet holds The Possessed #6611 at the block'
  for:
  - evidence-2
  - what
- id: apeowner
  call: '0x9fe9caa2c7551520ffae6b8fa126eebf99ab5f3b'
  fn: ownerOf(uint256)(address)
  args:
  - 5481
  is: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  says: 'the wallet also holds Mecha Ape Yacht Club #5481 at the block'
  for:
  - evidence-2
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  is: 4500000000000000
  says: the wallet holds 4,500,000,000,000,000 wei (0.0045 ETH) at the block
  for:
  - evidence-2
  - what
- id: spendallow
  call: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  fn: isAllowedTarget(address)(bool)
  args:
  - '0x8d609bd201beaea7dccbfbd9c22851e23da68691'
  is: true
  says: an operator-approved spend target is still live at the block
  for:
  - notes
- id: unlocked
  call: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  fn: _lockedTokens(address,uint256)(bool)
  args:
  - '0x3a2096754df385553c4252e5a82dc862e64169bb'
  - 6611
  is: false
  says: the wallet's Possessed token is not locked at the block
  for:
  - notes
- id: implunused
  call: '0x302deb2867fc79f7de261c8caef706149cfd1aae'
  fn: getOwnerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the implementation holds no state of its own: only the proxy runs it'
  for:
  - notes
- id: posscreator
  source: '0x3a2096754df385553c4252e5a82dc862e64169bb'
  file: contracts/ThePossessed.sol
  line: 2
  has: '// Creator: P4SD Labs'
  says: 'the collection''s own verified source names its creator: P4SD Labs'
  for:
  - project
- id: locklog
  logs: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  topic: '0xf3a2e4380a976e6ae943a6470ee10fd6c7ce9c7edb1d1b8a2d621a9ebe4591ea'
  from: 15672748
  to: 15672748
  count: 1
  says: the operator locked a token in the wallet the day it was deployed
  for:
  - project
- id: locktx
  tx: '0x7b834b42d91a88c061c05b3c5dc0298f4c93f44510f3afd6d9f7eeb1d1e9ea29'
  to: '0xadf54eda8fdbc1777b7651fe955a37d28c964302'
  ok: true
  says: the transaction that set that lock was sent to this wallet and succeeded
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-adf54eda, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TestWallet proxy (TransparentUpgradeableProxy over verified TestWallet 0x302deb28): the signature
    check recovers and compares against the stored owner key, so once that owner account takes real code the check
    reverts and the wallet stops signing; the owner-only spend paths and an EIP-7702 delegation keep working. INFORMATIONAL
    PQ-17 notice, not LOW; the wallet holds two NFTs and 0.0045 ETH, state-read at the block. Bytecode-adjacent
    candidate: one open question (which protocols, if any, call this wallet''s signature check) keeps it a candidate.
    project p4sd-labs rests on the collection''s verified creator line and the operator''s lock of a collection
    NFT in this wallet; the refuter checked the wiring and did not object. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the signature check recovers with the precompile and requires the stored owner key, that account holds no code, and the operator can rotate the key or upgrade the wallet before it does"
  claims: "64d299d649ea5487e2ce7ad305ed6dad630a01aa55738834eb4fd744efaf598c"
related: []
---

## What happens

The operator-run wallet holds two NFTs and spare ETH, moved by its stored owner key. Its signature check is on: a signature counts as the wallet's only when it recovers to that stored key. Once that account takes real code the recovery fails and the check reverts; a 7702 delegation still recovers.

## Evidence

- [The wallet's signature check](https://etherscan.io/address/0x302deb2867fc79f7de261c8caef706149cfd1aae#code) recovers the signature with the precompile and requires it to match the stored owner key.
- [The wallet](https://etherscan.io/address/0xadf54eda8fdbc1777b7651fe955a37d28c964302) holds The Possessed #6611 and Mecha Ape Yacht Club #5481 and 0.0045 ETH; the owner key holds no code yet.

## Reviewer notes

### Mechanism

Slot 0 packs the owner key with the initialization and signature-check flags; slot 1 holds the operator key. initialize(operator, owner) set both keys when the proxy was deployed on 2022-10-04 by the operator key, together with a ProxyAdmin the same key owns. The operator key then configured the wallet: it locked The Possessed #6611 inside and unlocked it the same day, and approved two spend targets, the Dour Darcels collection and an NFT market. The owner key used the wallet once, on 2022-10-07: execute() sent a 0.0055 WETH bid through the approved market, the wallet came back with Mecha Ape Yacht Club #5481 and 0.0045 ETH of change, and nothing has moved since. isValidSignature, with the check on, recovers the signature with the precompile given all remaining gas and requires the recovered address to equal the stored owner key; a signature recovering elsewhere is refused (a call today reverts with 'Invalid signer'). Spending needs only the caller to be the stored owner: execute() to approved targets, transferToken() to any token, transferNFT() unless the operator locked that token. The operator key can install a new owner key (setOwnerAddress), switch the check off (setCheckSignature(false), which accepts any input), and upgrade the wallet through its ProxyAdmin. The implementation behind the proxy holds no state of its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No second signed path: the spend functions gate only on the caller being the stored owner, execute's signature argument is never verified, and the runtime code holds one staticcall, the recovery itself.
- Ruled out: Fixed gas on the recovery: its precompile call takes the GAS opcode as its gas operand, so the price rise cannot fail it by itself.
- Ruled out: An ERC-1271 ask of the owner's own account: the wallet never calls the owner address; the only precompile call is its own recovery, compared with the stored key.
- Ruled out: The migration has not happened: the owner key's account holds no code at the block, and the operator key is a live account, so the rotation and upgrade paths are callable.
- Ruled out: setCheckSignature(false) would stop the reverts by accepting any input; that removes the check rather than fixing it, so it is not the action.
- Ruled out: Not-affected shapes: the address is the proxy in use (initialized, configured, holding two NFTs and ETH, used once by its owner key); the study's tables list no other copy of this code.
- Ruled out: Rechecked-signature shape: the wallet produces endorsements for third parties; it does not check a signature another party acted on, so this is a notice, not a rated finding.

### Questions

- Nothing I can read shows which protocols, if any, ask this wallet's signature; that decides how much its loss would be missed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
