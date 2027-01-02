---
id: lockreleasetokenpool-e26d9c68-ccip-commit-signers
format: 2
title: CCIP PIXEL pool releases tokens on quantum-forgeable Ronin commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move CCIP commit reports to post-quantum signatures, or point the pool at a router whose off-ramps check them.
evidence_level: bytecode
checks:
- id: release
  source: "0x0beb0e87661a15ceea56d8b7ed99e583459f48ba"
  file: LockReleaseTokenPool.sol
  line: 74
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: "0x0beb0e87661a15ceea56d8b7ed99e583459f48ba"
  file: LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: "0x0beb0e87661a15ceea56d8b7ed99e583459f48ba"
  file: TokenPool.sol
  line: 228
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: ronin
  call: '0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '6916147374840168594'
  is: true
  says: the pool accepts transfers from Ronin
  for:
  - what
  - evidence-1
- id: router
  call: '0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c'
  fn: getRouter()(address)
  is: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  says: the pool trusts the CCIP router at 0x80226fc0
  for:
  - what
  - evidence-1
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '6916147374840168594'
  - '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  is: true
  says: the router lists off-ramp 0x9a3ed700 for Ronin
  for:
  - what
  - evidence-1
- id: commit
  source: '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  line: 310
  has: uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);
  says: that off-ramp executes only messages under a root its commit store holds
  for:
  - what
  - evidence-1
- id: store
  call: '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  data: '0x06285c69'
  is: '0x000000000000000000000000e41677500b425999cb4133950ca3ab79ea7470a600000000000000000000000000000000000000000000000045849994fc9c7b150000000000000000000000000000000000000000000000005ffb1764e399409200000000000000000000000002b60267bceeafdc45005e0fa0dd783efebc9f1b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: its commit store is 0xe4167750
  for:
  - what
  - evidence-1
- id: recover
  source: '0xe41677500b425999cb4133950ca3ab79ea7470a6'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the commit store accepts roots on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner, who can set its router, is 0x44835bbb
  for:
  - evidence-3
  - action
- id: held
  call: '0x3429d03c6f7521aec737a0bbf2e5ddcef2c3ae31'
  fn: balanceOf(address)(uint256)
  args: 
  - '0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c'
  is: 2790546414093165050677682975
  says: "the pool holds 2,790,546,414 PIXEL"
  for:
  - what
  - notes
- id: limit
  call: '0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c'
  data: '0xaf58d59f0000000000000000000000000000000000000000000000005ffb1764e3994092'
  is: '0x000000000000000000000000000000000000000000f8277896582678ac000000000000000000000000000000000000000000000000000000000000006b1aa46b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000f8277896582678ac0000000000000000000000000000000000000000000000000000bc3ac34e4741578000'
  says: "its inbound limit for that chain lets out 300,000,000 PIXEL now and refills 299,999,998 a day"
  for:
  - what
  - notes
- id: pays
  call: '0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000005ffb1764e3994092000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000f8277896582678ac0000000000000000000000000000003429d03c6f7521aec737a0bbf2e5ddcef2c3ae310000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000d7ce1e7262ce471cc3db3bcd8c3edeee6d11411500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  is: '0x000000000000000000000000000000000000000000f8277896582678ac000000'
  says: "on the off-ramp's word the pool pays 300,000,000 PIXEL to an account the message names"
  for:
  - what
  - notes
- id: type
  call: '0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c'
  fn: typeAndVersion()(string)
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
  for:
  - name
  - notes
- id: tl-delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: 10800
  says: the timelock holds every change for three hours
  for:
  - notes
  - action
- id: tl-admin-self
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: true
  says: the timelock holds its own admin role
  for:
  - notes
- id: tl-proposer-a
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xe53289f32c8e690b7173aa33affe9b6b0cb0012f'
  is: true
  says: 0xe53289f3 holds the timelock's proposer role
  for:
  - notes
  - action
- id: tl-proposer-b
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  is: true
  says: 0xd9757aa5 holds the timelock's proposer role
  for:
  - notes
  - action
- id: tl-proposer-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  is: 2
  says: the timelock has exactly two proposers
  for:
  - notes
- id: tl-executor
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb'
  is: true
  says: the call proxy 0xf3e54a1f holds the executor role
  for:
  - notes
  - action
- id: tl-executor-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  is: 1
  says: the timelock has exactly one executor
  for:
  - notes
- id: tl-executor-target
  bytecode: '0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb'
  has: 44835bbba9d40deda9b64858095ecfb2693c9449
  says: the executor's code names the timelock as the target it forwards to
  for:
  - notes
  - action
- id: tl-bypasser
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  - '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  is: true
  says: 0x117ec8ad holds the timelock's bypasser role
  for:
  - notes
  - action
- id: tl-bypasser-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  is: 1
  says: the timelock has exactly one bypasser
  for:
  - notes
- id: own-sets-router
  call: '0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c'
  fn: setRouter(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: []
  says: the owner can point the pool at another router by a direct call
  for:
  - notes
  - action
- id: own-router-stranger
  call: '0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c'
  fn: setRouter(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x2b5c74de'
  says: the same call from another account is refused
  for:
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000e26d9c68cf6d284367c5e90ec834c6ec0051f73c00000000000000000000000000000000000000000000000000000000000002e90000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000033e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000005d2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000007ad0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000087f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000097300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001c4e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001d1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f4f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000033460000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5fc7fd9b995f0d966ae3abfd8e73321c58c8c0fcbd6ade8a136ceba97037280c"
  says: "this contract's code, its 10 immutable words zeroed, hashes to this"
  for: [evidence-1, evidence-2, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000000beb0e87661a15ceea56d8b7ed99e583459f48ba00000000000000000000000000000000000000000000000000000000000002e90000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000033e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000005d2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000007ad0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000087f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000097300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001c4e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001d1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f4f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000033460000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5fc7fd9b995f0d966ae3abfd8e73321c58c8c0fcbd6ade8a136ceba97037280c"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [evidence-1, evidence-2, justification, what, whose]
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: "Chainlink's own CCIP token list names this address as the Ethereum pool for PIXEL"
  for: [project]
- id: no-rebalancer
  call: "0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c"
  fn: "getRebalancer()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no account is named that may take the pool's tokens out"
  for: [notes]
- id: ronin-in
  logs: "0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c"
  topic: "0xc17cea59c2955cb181b03393209566960365771dbba9dc3d510180e7cb312088"
  from: 22338104
  to: 22338104
  topics: ["0x00000000000000000000000064192819ac13ef72bf6b5ae239ac672b43a9af08"]
  count: 1
  says: "Ronin's gateway 0x64192819 put tokens in as the pool's rebalancer"
  for: [notes]
- id: owner-out
  logs: "0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c"
  topic: "0xc2c3f06e49b9f15e7b4af9055e183b0d73362e033ad82a07dec9bf9840171719"
  from: 26386857
  to: 26386857
  topics: ["0x00000000000000000000000044835bbba9d40deda9b64858095ecfb2693c9449"]
  count: 1
  says: "the timelock took one unit of the token out of the pool"
  for: [notes]
- id: registry-admin
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getTokenConfig(address)((address,address,address))"
  args: ["0x3429d03c6f7521aec737a0bbf2e5ddcef2c3ae31"]
  is: ["0x44835bbba9d40deda9b64858095ecfb2693c9449", "0x0000000000000000000000000000000000000000", "0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c"]
  says: "CCIP's token registry has the same timelock as the token's administrator, and names the pool"
  for: [project, notes]
sources:
- who: "skylenet:T-01a26074-f07d-72b8-b09c-487647808bac"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays the receiver (LockReleaseTokenPool.sol:74) only for a router-listed Ronin off-ramp whose CommitStore 0xe4167750 takes roots on f+1 ecrecover signers (OCR2Base.sol:256)"
  claims: "39f157bcc2b9246aeda03f2155caea0bd0ead39b76c6715c7d9c7b8c61d1d582"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-side backed: timelock (3h, 2 MCMS proposers, CallProxy executor, bypasser) and owner's setRouter pass, stranger refused; 300M + 300M/day matches; MEDIUM holds"
  claims: "8cb9bfb6cb54e43206e8d27ee3fcdef05e569fe6f1c8f22855933e9cfb09fe53"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this code has no verified source of its own. The hashes match the verified twin the source lines are read at; the issue, rating and other claims hold as the checks show."
  claims: "bd728293ed3c95a5d76d43248ed06d6f7478fbbfd091a8d7035a41d8e488b6af"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Timelock 0x44835bbb owns it and is registry admin; Chainlink's token list names it for PIXEL; rebalancer zero; Ronin put in 2,265,973,647 PIXEL; the timelock took 1 unit at 26,386,857."
  claims: "89843d896866a9715f384cb04079d21bab98d8a6646124b01a0bb54b6d7b4ace"
related:
- commitstore-e4167750-ocr-don-ecdsa-signers
---

## What happens

This pool holds the PIXEL that CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. The limit lets out 300 million at once and 300 million more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x0beb0e87661a15ceea56d8b7ed99e583459f48ba#code) pays only for an off-ramp the router lists, such as [Ronin's](https://etherscan.io/address/0x9a3ed7007809cfd666999e439076b4ce4120528d#code), whose [commit store](https://etherscan.io/address/0xe41677500b425999cb4133950ca3ab79ea7470a6#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x0beb0e87661a15ceea56d8b7ed99e583459f48ba#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. The Ronin off-ramp 0x9a3ed700 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0xe4167750 holds; that store accepts a root on f+1 ECDSA signatures of its signers.

Who can change it: the timelock 0x44835bbb, which owns the pool and runs CCIP for Chainlink. It is the contract's own administration, so the fix is its to make: MEDIUM. PIXEL's own team can't take the tokens out: besides a delivered message, only the rebalancer can withdraw them, and only the owner names one. None is named (no-rebalancer). Ronin's gateway 0x64192819, the rebalancer at block 22,338,104, put 2,265,973,647 PIXEL in then (ronin-in). The timelock can: it took one unit out at block 26,386,857 (owner-out).

### Checks

- Etherscan shows source for 0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c only as a Similar Match of 0x0beb0e87661a15ceea56d8b7ed99e583459f48ba (LockReleaseTokenPool), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- eth_getCode at block 26,600,000: 19,319 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify/Blockscout for 0xe26d9c68cf6d284367c5e90ec834c6ec0051f73c: no verified source of its own today; Etherscan shows a Similar Match, whose code the source checks read
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found by listing the token admin registry's pools that support Ronin. Inbound limits by source chain (most at once, a day), read at the block on the 1 the router lists an off-ramp for: 300,000,000, 299,999,998. The pool holds 2,790,546,414 PIXEL; the release on the widest lane, 6916147374840168594, was simulated.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
- 2027-01-02: #7479: the card names CCIP's timelock as the pool's own administration, and who can take the tokens out. MEDIUM stays (the census).
