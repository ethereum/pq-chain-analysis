---
id: lockreleasetokenpool-04790065-ccip-commit-signers
format: 2
title: CCIP's PT-sUSDE pool releases PT-sUSDE on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: "Forged commit signatures release the pool's tokens once its limit is raised; the fix needs new commit verification."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x04790065826123136eb50d9df1276f98376a6e91"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x04790065826123136eb50d9df1276f98376a6e91#code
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
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: contracts/pools/LockReleaseTokenPool.sol
  line: 74
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: contracts/pools/LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: contracts/pools/TokenPool.sol
  line: 231
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: getToken()(address)
  is: '0xe8483517077afa11a9b07f849cee2552f040d7b2'
  says: the pool pays out the token at 0xe8483517
  for:
  - what
- id: symbol
  call: '0xe8483517077afa11a9b07f849cee2552f040d7b2'
  fn: symbol()(string)
  is: PT-sUSDE-5FEB2026
  says: that token answers symbol PT-sUSDE-5FEB2026
  for:
  - what
- id: balance
  call: '0xe8483517077afa11a9b07f849cee2552f040d7b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04790065826123136eb50d9df1276f98376a6e91'
  is: 1110808971828009604226252
  says: the pool holds 1,110,809 PT-sUSDE-5FEB2026 at block 26,590,000
  for:
  - what
- id: chain
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '124615329519749607'
  is: true
  says: the pool accepts transfers from source chain 124615329519749607
  for:
  - what
  - evidence-1
- id: router
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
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
  - '124615329519749607'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: the router lists the off-ramp 0x26d3681d for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x000000000000000001bab8fb6197c9e7'
  is: false
  says: the RMN does not curse the lane, so a release can run at block
  for:
  - what
- id: recover
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 318
  has: address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: that off-ramp accepts commit reports on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner, who can set its router, is 0x44835bbb
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for PTsUSDE
  for:
  - project
- id: limit
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  data: '0xaf58d59f00000000000000000000000000000000000000000000000001bab8fb6197c9e7'
  is: '0x0000000000000000000000000000000000000000000000000004928509d37000000000000000000000000000000000000000000000000000000000006b18cd6b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000004928509d370000000000000000000000000000000000000000000000000000000000377dc60ee'
  says: "its inbound limit for that chain lets out 0.001 PT-sUSDE-5FEB2026 now and refills 0.001 a day"
  for:
  - what
  - notes
- id: pays
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  data: '0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000001bab8fb6197c9e7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000004928509d37000000000000000000000000000e8483517077afa11a9b07f849cee2552f040d7b20000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020062cdddebdc046e2df1fa1065e512a9f2536d959bfab7df1d264ef55aa5a696800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x0000000000000000000000000000000000000000000000000004928509d37000'
  says: "on the off-ramp's word the pool pays 0.001 PT-sUSDE-5FEB2026 to an account the message names"
  for:
  - what
  - notes
- id: type
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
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
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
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
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: setRouter(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x2b5c74de'
  says: the same call from another account is refused
  for:
  - notes
- id: own-sets-limit
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: setChainRateLimiterConfig(uint64,(bool,uint128,uint128),(bool,uint128,uint128))()
  args:
  - '124615329519749607'
  - - false
    - '0'
    - '0'
  - - true
    - '1000000000000000000000000'
    - '1000000000000000000000'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: []
  says: the owner can raise the pool's inbound limit for the lane by a direct call
  for:
  - what
  - notes
- id: own-limit-stranger
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: setChainRateLimiterConfig(uint64,(bool,uint128,uint128),(bool,uint128,uint128))()
  args:
  - '124615329519749607'
  - - false
    - '0'
    - '0'
  - - true
    - '1000000000000000000000000'
    - '1000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: the same call from another account is refused
  for:
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000004790065826123136eb50d9df1276f98376a6e9100000000000000000000000000000000000000000000000000000000000002d100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000363000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000012ae00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019f70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000258300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002766000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000029e800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002a6000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002b570000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x291e52accc3d4218a94b9e6ec901487243c39d8828ddd13217bc72e4c588f5db"
  says: "this contract's code, its 10 immutable words zeroed, hashes to this"
  for: [evidence-1, evidence-2, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000e48d935e6c9e735463cccf29a7f11e32bc09136e00000000000000000000000000000000000000000000000000000000000002d100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000363000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000012ae00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019f70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000258300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002766000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000029e800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002a6000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002b570000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x291e52accc3d4218a94b9e6ec901487243c39d8828ddd13217bc72e4c588f5db"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [evidence-1, evidence-2, justification, what, whose]
- id: tl-signers-src
  source: "0xe53289f32c8e690b7173aa33affe9b6b0cb0012f"
  file: ManyChainMultiSig.sol
  lines: [235, 254]
  has: "if (groupVoteCounts[0] < s_config.groupQuorums[0]) {"
  says: "such a contract acts when enough groups of its signers reach their quorum"
  for: [notes]
- id: tl-quorum-1
  logs: "0xe53289f32c8e690b7173aa33affe9b6b0cb0012f"
  topic: "0x0a4974ad206b9c736f9ab2feac1c9b1d043fe4ef377c70ae45659f2ef089f03e"
  from: 25802911
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"
  says: "the first proposer's last configuration: two of its three groups must sign, each with two signatures"
  for: [notes]
- id: tl-quorum-2
  logs: "0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e"
  topic: "0x0a4974ad206b9c736f9ab2feac1c9b1d043fe4ef377c70ae45659f2ef089f03e"
  from: 26551997
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"
  says: "the second proposer's last configuration sets the same quorums"
  for: [notes]
- id: tl-execute-open
  call: "0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb"
  data: "0x6ceef4800000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "operation is not ready"
  says: "anyone may execute through it: an unrelated account passes the role check and stops only at an operation nobody proposed"
  for: [notes]
- id: tl-quorum-3
  logs: "0x117ec8ad107976e1dbcc21717ff78407bc36aadc"
  topic: "0x0a4974ad206b9c736f9ab2feac1c9b1d043fe4ef377c70ae45659f2ef089f03e"
  from: 26552002
  count: 1
  has: "000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000001"
  says: "in its last configuration three of its groups must approve"
  for: [notes]
- id: no-rebalancer
  call: "0x04790065826123136eb50d9df1276f98376a6e91"
  fn: "getRebalancer()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no account is named that may take the pool's tokens out"
  for: [notes]
- id: registry-admin
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getTokenConfig(address)((address,address,address))"
  args: ["0xe8483517077afa11a9b07f849cee2552f040d7b2"]
  is: ["0x44835bbba9d40deda9b64858095ecfb2693c9449", "0x0000000000000000000000000000000000000000", "0x04790065826123136eb50d9df1276f98376a6e91"]
  says: "CCIP's token registry has the same timelock as the token's administrator, and names the pool"
  for: [project, notes]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: releaseOrMint pays out after the router-listed off-ramp validates, the lane is uncursed at block, and the off-ramp's commit quorum recovers ECDSA signatures with ecrecover; the owner can change the router, so MEDIUM fits."
  claims: "107b7560bcce4e96acca738b6c1d3dfc1fbcadb2f51a490aa62a426bd1c6ea6a"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-side backed: timelock (3h, 2 MCMS proposers, CallProxy executor, bypasser) and owner's setRouter pass, stranger refused; 0.0013/day lane matches; MEDIUM holds"
  claims: "966fb10fdf74f983ae2ec9c702f1181b1ecb10cefefc5f6f7df6d1602a07cccd"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on name and code; Etherscan's page shows a Similar Match, which settles code: bytecode."
  claims: "0bd88e944351aca0acaf5bdf4ef60e29ff1fe976295edb3eed55b9e9359cc94c"
- who: "skylenet:T-01a2c9ee-3c75-7756-ba29-ea5588636223, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: forged commit signatures release PT-sUSDE once the limit is raised; timelock 0x44835bbb has two many-signer proposers, a three-hour wait and a bypasser; source is only a similar match."
  claims: "f6d787103a8439ece8b479eb2905fc58b723f1736deb93cb616e1a0a60d24eee"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Project chainlink is backed by registry-admin (timelock admin, this pool) and the docs ref; owner is the timelock; getRebalancer is zero at the block; rating, value, whose unchanged."
  claims: "2661dfa7edf3904a6c2d6a904ffd3e6746df580a5c44fda0d79f06a99758fbd7"
related:
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This pool holds the PT-sUSDE-5FEB2026 that CCIP users send from Ethereum and pays it out when an off-ramp the router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. The limit lets out only 0.001 a day; its owner can raise it.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xe48d935e6c9e735463cccf29a7f11e32bc09136e#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which checks commit signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0xe48d935e6c9e735463cccf29a7f11e32bc09136e#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain (_onlyOffRamp, router.isOffRamp), the risk-management proxy must not curse the chain, and the inbound rate limit must allow the amount; it then safeTransfers the amount to the receiver. The CCIP OffRamp 0x26d3681d (one of the off-ramps the router lists for this pool's lanes) executes messages from roots committed by MultiOCR3Base, which recovers each commit signature with ecrecover and needs F+1 distinct signers. The router's owner (Chainlink's timelock) sets which off-ramps count; the pool's owner sets its router and rate limits.

Who can change it: the timelock 0x44835bbb, which owns the pool and runs CCIP for Chainlink. It is the contract's own administration, so the fix is its to make: MEDIUM. PT-sUSDE-5FEB2026's own team can't take the tokens out: besides a delivered message, only the rebalancer can withdraw them, and only the owner names one. None is named (no-rebalancer).

### Checks

- Etherscan shows source for 0x04790065826123136eb50d9df1276f98376a6e91 only as a Similar Match of 0xe48d935e6c9e735463cccf29a7f11e32bc09136e (LockReleaseTokenPool), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- eth_getCode at block 26,590,000: 19,030 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify/Blockscout for 0x04790065826123136eb50d9df1276f98376a6e91: no verified source of its own today; Etherscan shows a Similar Match, whose code the source checks read
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The header's $0 counts priced tokens only.
- Inbound limits by source chain (most at once, a day), read at the block on the 1 the router lists an off-ramp for: 0.001, 0.001. The pool holds 1,110,809 PT-sUSDE-5FEB2026; the release on the widest lane, 124615329519749607, was simulated.
- Who acts for the owner, timelock 0x44835bbb: two many-signer contracts propose, each with four signatures, two from each of two groups, and anyone runs the call three hours later. A third contract skips the wait with three of its groups (tl-).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
- 2026-12-31: who can start the timelock, with checks (#209).
- 2027-01-02: #7479: the card names CCIP's timelock as the pool's own administration, and who can take the tokens out. MEDIUM stays (the census).
