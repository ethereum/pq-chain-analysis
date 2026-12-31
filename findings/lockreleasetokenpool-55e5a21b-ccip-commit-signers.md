---
id: lockreleasetokenpool-55e5a21b-ccip-commit-signers
format: 2
title: CCIP's rsETH pool releases rsETH on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the pool's owner can point it elsewhere.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  name: "LockReleaseTokenPool"
  project: kelp-dao
  label:
  code: verified
  code_url: https://etherscan.io/address/0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x49bd9989e31ad35b0a62c20be86335196a3135b1"
value:
  usd: 20147077
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Point the pool at a router whose off-ramps check post-quantum signatures, or move the rsETH to a pool that does.
evidence_level: source
checks:
- id: release
  source: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  file: LockReleaseTokenPool.sol
  line: 2476
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  file: LockReleaseTokenPool.sol
  line: 2467
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  file: LockReleaseTokenPool.sol
  line: 1354
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: getToken()(address)
  is: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  says: the pool pays out the token at 0xa1290d69
  for:
  - what
- id: symbol
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: symbol()(string)
  is: rsETH
  says: that token answers symbol rsETH
  for:
  - what
- id: balance
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  is: 12080155057037789794714
  says: the pool holds 12,080 rsETH
  for:
  - what
- id: chain
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '4627098889531055414'
  is: true
  says: the pool accepts transfers from source chain 4627098889531055414
  for:
  - what
  - evidence-1
- id: router
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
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
  - '4627098889531055414'
  - '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  is: true
  says: the router lists the off-ramp 0x418dcbcf for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: commit
  source: '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  line: 310
  has: uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);
  says: that off-ramp executes only messages under a root its commit store holds
  for:
  - what
  - evidence-1
- id: store
  call: '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  data: '0x06285c69'
  is: '0x0000000000000000000000009f592c28590595f3f78a8881e8dbb9984ed705cd00000000000000000000000000000000000000000000000045849994fc9c7b150000000000000000000000000000000000000000000000004036c1ecb31a5d3600000000000000000000000069abb6043bbea2467f41ccd0144d1b3b4ecd20f40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: its commit store is 0x9f592c28
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x00000000000000004036c1ecb31a5d36'
  is: false
  says: the RMN does not curse the lane, so a release can run at block
  for:
  - what
- id: recover
  source: '0x9f592c28590595f3f78a8881e8dbb9984ed705cd'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the commit store accepts roots on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  fn: owner()(address)
  is: '0x49bd9989e31ad35b0a62c20be86335196a3135b1'
  says: the pool's owner, who can set its router, is the timelock 0x49bd9989
  for:
  - evidence-3
  - action
- id: owner-delay
  call: '0x49bd9989e31ad35b0a62c20be86335196a3135b1'
  fn: getMinDelay()(uint256)
  is: '864000'
  says: that owner is a timelock that waits at least ten days
  for:
  - evidence-3
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for rsETH
  for:
  - notes
- id: kelp
  ref: https://github.com/Kelp-DAO/LRT-rsETH/blob/3dded885f6f797f5959aff449c3a30c5cbb6ce23/README.md
  says: "Kelp DAO's own repository lists rsETH and the timelock that owns this pool"
  for: [project]
- id: limit
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  data: '0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82'
  is: '0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000000000000000000000000000000000006b341ed7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000001b1ae4d6e2ef50000000000000000000000000000000000000000000000000000000148f478ee505ed'
  says: "its inbound limit for that chain lets out 500 rsETH now and refills 500 a day"
  for:
  - what
  - notes
- id: ramp-widest
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args: 
  - '15971525489660198786'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: "the router lists off-ramp 0x26d3681d for that chain, 15971525489660198786"
  for:
  - what
  - notes
- id: pays
  call: '0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25'
  data: '0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000a1290d69c65a6fe4df752f95823fae25cb99e5a70000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000aadf0bf985307b6830eaf68da6b4313a2a60fa6100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x00000000000000000000000000000000000000000000001b1ae4d6e2ef500000'
  says: "on the off-ramp's word the pool pays 500 rsETH to an account the message names"
  for:
  - what
  - notes
- id: fix-proposer
  call: "0x49bd9989e31ad35b0a62c20be86335196a3135b1"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xb3696a817d01c8623e66d156b6798291fa10a46d"]
  is: true
  says: "the Safe 0xb3696a81 holds the timelock's proposer role"
  for: [justification, action, evidence-3, notes]
- id: fix-open
  call: "0x49bd9989e31ad35b0a62c20be86335196a3135b1"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: true
  says: "anyone may execute an operation once its delay has passed"
  for: [notes]
- id: fix-owners
  call: "0xb3696a817d01c8623e66d156b6798291fa10a46d"
  fn: "getOwners()(address[])"
  is: ["0xa85b57bd7433dcc4679d638b87d80f155a689fc1", "0xf6715d31589672ea1adc2fe9aab31bd161f8ec03", "0x51c59785639cca31c09d0833749e76a5d945c9f3", "0xd4c9d49bbda1f074ba8363bfc5d72fd2a9dfc77f", "0xb93fc6823ef3ea58f20cb1d67e68ed46fd8bc2b1", "0x33307efcfb13fa15d5dcda4cf6adadf298175544", "0xb859dd2cb50f19a53ad25b279750ba5dec76d306", "0xfcc1c98f887c93c38deb5e38a6fb820ad3fb9dfd", "0x27f1f5ead369d989e339d6315122878c338cb051", "0x7da5a697980e53ecc137c0f7e96f4cb656130098"]
  says: "that Safe has ten owners"
  for: [evidence-3, notes]
- id: fix-threshold
  call: "0xb3696a817d01c8623e66d156b6798291fa10a46d"
  fn: "getThreshold()(uint256)"
  is: 6
  says: "six of them must sign"
  for: [evidence-3, notes]
- id: fix-owner-a85b57
  code: "0xa85b57bd7433dcc4679d638b87d80f155a689fc1"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-owner-f6715d
  code: "0xf6715d31589672ea1adc2fe9aab31bd161f8ec03"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-owner-51c597
  code: "0x51c59785639cca31c09d0833749e76a5d945c9f3"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-owner-d4c9d4
  code: "0xd4c9d49bbda1f074ba8363bfc5d72fd2a9dfc77f"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-owner-b93fc6
  code: "0xb93fc6823ef3ea58f20cb1d67e68ed46fd8bc2b1"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-owner-33307e
  code: "0x33307efcfb13fa15d5dcda4cf6adadf298175544"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-owner-b859dd
  code: "0xb859dd2cb50f19a53ad25b279750ba5dec76d306"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-owner-fcc1c9
  code: "0xfcc1c98f887c93c38deb5e38a6fb820ad3fb9dfd"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-owner-27f1f5
  code: "0x27f1f5ead369d989e339d6315122878c338cb051"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-owner-7da5a6
  code: "0x7da5a697980e53ecc137c0f7e96f4cb656130098"
  is: empty
  says: "this owner is a plain account"
  for: [notes]
- id: fix-schedule
  call: "0x49bd9989e31ad35b0a62c20be86335196a3135b1"
  data: "0x01d5062a00000000000000000000000055e5a21b4ccc7fa502434ab1109d4ede0397ab25000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d2f000000000000000000000000000000000000000000000000000000000000000024c0d78655000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000"
  from: "0xb3696a817d01c8623e66d156b6798291fa10a46d"
  is: "0x"
  says: "the Safe can schedule setRouter on this pool with the ten-day delay"
  for: [justification, action, evidence-3, notes]
- id: fix-schedule-stranger
  call: "0x49bd9989e31ad35b0a62c20be86335196a3135b1"
  data: "0x01d5062a00000000000000000000000055e5a21b4ccc7fa502434ab1109d4ede0397ab25000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d2f000000000000000000000000000000000000000000000000000000000000000024c0d78655000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "is missing role"
  says: "anyone else is refused"
  for: [notes]
- id: fix-wait
  call: "0x49bd9989e31ad35b0a62c20be86335196a3135b1"
  data: "0x134008d300000000000000000000000055e5a21b4ccc7fa502434ab1109d4ede0397ab25000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024c0d78655000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "operation is not ready"
  says: "it cannot run before it is scheduled and the delay has passed"
  for: [notes]
- id: fix-execute
  call: "0x49bd9989e31ad35b0a62c20be86335196a3135b1"
  data: "0x134008d300000000000000000000000055e5a21b4ccc7fa502434ab1109d4ede0397ab25000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024c0d78655000000000000000000000000cccccccccccccccccccccccccccccccccccccccc00000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  override:
    "0x49bd9989e31ad35b0a62c20be86335196a3135b1":
      stateDiff:
        "0x27922a4b90ed1328b41d69fffd834908a236735b8b4bfbc287d16893c83fff32": "0x000000000000000000000000000000000000000000000000000000006553f100"
  is: "0x"
  says: "with the delay passed (its timestamp overridden), anyone executes it and the pool takes the new router"
  for: [justification, action, evidence-3, notes]
- id: fix-works
  call: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000001b1ae4d6e2ef500000000000000000000000000000a1290d69c65a6fe4df752f95823fae25cb99e5a70000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000aadf0bf985307b6830eaf68da6b4313a2a60fa6100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  override:
    "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000004": "0x000000000000000000000000cccccccccccccccccccccccccccccccccccccccc"
    "0xcccccccccccccccccccccccccccccccccccccccc":
      code: "0x600060005260206000f3"
  reverts_with: "0x728fe07b"
  says: "with a router that does not list today's off-ramp, the pool refuses the same release"
  for: [justification, action, evidence-3, notes]
- id: fix-move
  call: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  data: "0x0a861f2a00000000000000000000000000000000000000000000028eddd41cf8a822919a"
  from: "0x49bd9989e31ad35b0a62c20be86335196a3135b1"
  is: "0x"
  says: "the timelock is also the pool's rebalancer: it can take out all 12,080 rsETH, to put them in a new pool"
  for: [justification, action, evidence-3, notes]
- id: fix-move-stranger
  call: "0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25"
  data: "0x0a861f2a00000000000000000000000000000000000000000000028eddd41cf8a822919a"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x8e4a23d6"
  says: "anyone else is refused"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: release runs only under a CommitStore root on f+1 ECDSA signers, the lane is uncursed at block, and the owner can change the router, so MEDIUM fits."
  claims: "5aa7551bf3d7d9ca51735db5780804c1553e05075c706813b30a8b1081d1e4f9"
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the value re-run (#2076): all checks still pass, the balance check still backs the held rsETH behind value.usd, and release still needs the router-listed off-ramp's f+1 ECDSA commit quorum with the lane uncursed."
  claims: "535a49c86f9c6f469ed03a1bf589686569b10863634176e4a121f3e29629503e"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays on an off-ramp the router lists, whose messages rest on the commit store's ECDSA signers; limit, ramp-widest and pays read the widest lane and simulate its release at the block"
  claims: "f7632bf0c52e9f54fa397215d81b8489c71825bee9623cd598909f91dd798d1a"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Step 7 closed: the proposer Safe (6 of 10 plain accounts) schedules setRouter, strangers are refused, anyone executes after ten days, and the timelock moves all 12,080 rsETH. MEDIUM rests on the owner"
  claims: "2784b760dc658262014ed61ec8f3c2072452829033f28882d1404492ace7bbe2"
related:
- commitstore-9f592c28-rotate-signer-before-migrating
---

## What happens

This pool holds the rsETH CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures, so a quantum attacker who derives enough signer keys invents them. The widest limit lets out 500 at once and 500 more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x418dcbcf229897d0ccf1b8b464db06c23879fbb4#code), whose [commit store](https://etherscan.io/address/0x9f592c28590595f3f78a8881e8dbb9984ed705cd#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x49bd9989e31ad35b0a62c20be86335196a3135b1#code), a timelock with a ten-day wait that six of a Safe's ten owners direct, can set another router or take the rsETH to a new pool.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0x418dcbcf (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0x9f592c28 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,738,500: 18,717 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() at block 26,738,500: 0x49bd9989e31ad35b0a62c20be86335196a3135b1, a TimelockController; until block 26,629,369 it was 0xb3696a817d01c8623e66d156b6798291fa10a46d, a Safe
- Sourcify/Blockscout for 0x55e5a21b4ccc7fa502434ab1109d4ede0397ab25: verified, name LockReleaseTokenPool
- value at block 26,738,500: 0.00 ETH + 1 priced token = $20,147,077
- The pool holds 12,080 rsETH (the balance check), priced by tools/tokens.json's rsETH entry (#2076).
- Inbound limits by source chain (most at once, a day), read at block 26,590,000 on the 5 the router lists an off-ramp for: 300, 300 (on 3 chains); 42.00, 9e-14; 500, 500. The pool holds 12,080 rsETH; the release on the widest lane, 15971525489660198786, was simulated.
- Rated MEDIUM: one known owner can end the forgery alone, but a post-quantum router or pool must be deployed first. The Safe schedules, anyone executes after ten days (fix-schedule, fix-execute); the old off-ramp is then refused (fix-works). CCIP changing its own signatures would also do, but this owner cannot bring that about.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-12: value re-run at the block with tokens.json's rsETH entry (#2076): $18,538,797, was 0.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-29: read again at block 26,738,500 (#209): the pool's owner is now a timelock; balance and limit re-read. The rating stands.
- 2026-12-30: who can make the fix added (the Safe behind the timelock, six of ten) with runs of it; the action no longer asks CCIP for it. The team is Kelp DAO, whose timelock owns the pool, in place of Chainlink.
