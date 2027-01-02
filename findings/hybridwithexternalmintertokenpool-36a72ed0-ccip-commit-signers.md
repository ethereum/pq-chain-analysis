---
id: hybridwithexternalmintertokenpool-36a72ed0-ccip-commit-signers
format: 2
title: CCIP's USD1 pool releases USD1 on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"
  name: "HybridWithExternalMinterTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0x36a72ed0096b414521c45e3ddc9ed657d1d9c141#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 20881033
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move CCIP commit reports to post-quantum signatures, or point the pool at a router whose off-ramps check them.
evidence_level: source
checks:
- id: release
  source: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  file: contracts/stablecoin-governor/HybridTokenPoolAbstract.sol
  line: 225
  has: IERC20(getToken()).safeTransfer(receiver, amount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  file: contracts/stablecoin-governor/HybridTokenPoolAbstract.sol
  line: 193
  has: _validateReleaseOrMint(releaseOrMintIn, localAmount);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  file: node_modules/@chainlink/contracts-ccip/chains/evm/contracts/pools/TokenPool.sol
  line: 303
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  fn: getToken()(address)
  is: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  says: the pool pays out the token at 0x8d0d000e
  for:
  - what
- id: symbol
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: symbol()(string)
  is: USD1
  says: that token answers symbol USD1
  for:
  - what
- id: balance
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  is: 20902766212844577446692059
  says: the pool holds 20,902,766 USD1 at block 26,590,000
  for:
  - what
- id: chain
  call: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '3016212468291539606'
  is: true
  says: the pool accepts transfers from source chain 3016212468291539606
  for:
  - what
  - evidence-1
- id: router
  call: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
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
  - '3016212468291539606'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: the router lists the off-ramp 0x26d3681d for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x000000000000000029dbbd42639f1296'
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
- id: group
  call: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  data: '0x319ac10100000000000000000000000000000000000000000000000029dbbd42639f1296'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'for this source chain the pool is in group 0, lock-and-release: a release pays from the pool''s balance'
  for:
  - what
- id: group-enum
  source: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  file: contracts/stablecoin-governor/HybridTokenPoolAbstract.sol
  lines: [31, 33]
  has: 'LOCK_AND_RELEASE, // 0: Lock tokens on source, release on destination'
  says: the pool's code names group 0 lock-and-release
  for:
  - what
- id: owner
  call: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner, who can set its router, is 0x44835bbb
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for USD1
  for:
  - project
- id: limit
  call: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  data: '0xaf58d59f00000000000000000000000000000000000000000000000015980d8672ad338a'
  is: '0x0000000000000000000000000000000000000000001232ae63c59c6d00000000000000000000000000000000000000000000000000000000000000006b18cd6b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000001232ae63c59c6d0000000000000000000000000000000000000000000000000000000dc6588bb872c28000'
  says: "its inbound limit for that chain lets out 22,000,000 USD1 now and refills 21,954,240 a day"
  for:
  - what
  - notes
- id: ramp-widest
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args: 
  - '1556008542357238666'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: "the router lists off-ramp 0x26d3681d for that chain, 1556008542357238666"
  for:
  - what
  - notes
- id: pays
  call: '0x36a72ed0096b414521c45e3ddc9ed657d1d9c141'
  data: '0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000015980d8672ad338a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000114a553a192451d00c04db0000000000000000000000008d0d000ee44948fc98c9b98a4fa4921476f08b0d0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f58a2e303e519f6a1b772137995871967e30391a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x000000000000000000000000000000000000000000114a553a192451d00c04db'
  says: "on the off-ramp's word the pool pays 20,902,766 USD1 to an account the message names"
  for:
  - what
  - notes
- id: tl-proposers
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1"]
  is: 2
  says: "two contracts may propose in the timelock"
  for: [notes]
- id: tl-proposer-1
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", 0]
  is: "0xe53289f32c8e690b7173aa33affe9b6b0cb0012f"
  says: "the first, a contract of many signers"
  for: [notes]
- id: tl-proposer-2
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", 1]
  is: "0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e"
  says: "the second, of the same kind"
  for: [notes]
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
- id: tl-executor
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", 0]
  is: "0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb"
  says: "the one executor is a forwarder"
  for: [notes]
- id: tl-execute-open
  call: "0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb"
  data: "0x6ceef4800000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "operation is not ready"
  says: "anyone may execute through it: an unrelated account passes the role check and stops only at an operation nobody proposed"
  for: [notes]
- id: tl-bypasser
  call: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d", 0]
  is: "0x117ec8ad107976e1dbcc21717ff78407bc36aadc"
  says: "one more such contract may act without the delay"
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
  call: "0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"
  fn: "getRebalancer()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no account is named that may take the pool's tokens out"
  for: [notes]
- id: registry-admin
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getTokenConfig(address)((address,address,address))"
  args: ["0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d"]
  is: ["0x44835bbba9d40deda9b64858095ecfb2693c9449", "0x0000000000000000000000000000000000000000", "0x36a72ed0096b414521c45e3ddc9ed657d1d9c141"]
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: the pool releases USD1 from its balance for the checked lock-and-release lane after the router-listed off-ramp validates, the lane is uncursed, and the commit quorum recovers ECDSA signatures; owner can change the router, so MEDIUM fits."
  claims: "fdaa9379ca80077924fc7f72558ba05303eef9722c5786fcf861f926d1ec4ba9"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays on an off-ramp the router lists, whose messages rest on the commit store's ECDSA signers; limit, ramp-widest and pays read the widest lane and simulate its release at the block"
  claims: "cdae64a9f25a82d210e35de061aacb73ad621c49397cce14e966f85f80acdcf9"
- who: "skylenet:T-01a2c9ee-3c75-7756-ba29-ea5588636223, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold; timelock 0x44835bbb has two many-signer proposers (2 of 3 groups, 2 keys each), a three-hour delay, and a bypasser contract needing three groups."
  claims: "2d0d9f0882053eba7b2acfb9d9bd9cb0543186e49e71ec6b2291143851a19799"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Project chainlink is backed by registry-admin (timelock admin, this pool) and the docs ref; owner is the timelock; getRebalancer is zero at the block; rating, value, whose unchanged."
  claims: "3c2f633a8bc87d3bdf2e91aa89122e867c45d8f040409ddee7a294ab3715eca8"
related:
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This pool holds the USD1 that CCIP users send from Ethereum and pays it out when an off-ramp the router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. One such message can take all of it: the widest limit is above what the pool holds.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x36a72ed0096b414521c45e3ddc9ed657d1d9c141#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which checks commit signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x36a72ed0096b414521c45e3ddc9ed657d1d9c141#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain (_onlyOffRamp, router.isOffRamp), the risk-management proxy must not curse the chain, and the inbound rate limit must allow the amount; it then safeTransfers the amount to the receiver. The CCIP OffRamp 0x26d3681d (one of the off-ramps the router lists for this pool's lanes) executes messages from roots committed by MultiOCR3Base, which recovers each commit signature with ecrecover and needs F+1 distinct signers. The router's owner (Chainlink's timelock) sets which off-ramps count; the pool's owner sets its router and rate limits. The pool is a hybrid: for the checked lane it is in the lock-and-release group, so a release pays the receiver from the pool's balance; for lanes in its burn-and-mint group an external minter mints instead.

Who can change it: the timelock 0x44835bbb, which owns the pool and runs CCIP for Chainlink. It is the contract's own administration, so the fix is its to make: MEDIUM. USD1's own team can't take the tokens out: besides a delivered message, only the rebalancer can withdraw them, and only the owner names one. None is named (no-rebalancer).

### Checks

- eth_getCode at block 26,590,000: 20,955 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify/Blockscout for 0x36a72ed0096b414521c45e3ddc9ed657d1d9c141: verified, name HybridWithExternalMinterTokenPool
- value at block 26,590,000: 0.00 ETH + 1 priced token = $20,881,033
- No card or review row on this address before.
- Inbound limits by source chain (most at once, a day), read at the block on the 13 the router lists an off-ramp for: 8,800,000, 8,743,680 (on 5 chains); 55,000,000, 54,933,120 (on 2 chains); 20,000,000, 19,999,872; 2,200,000, 2,185,920; 22,000,000, 21,954,240; 2e-18, 9e-14; and 2 other settings. The pool holds 20,902,766 USD1; the release on the widest lane, 1556008542357238666, was simulated.
- Who acts for the owner, timelock 0x44835bbb: two many-signer contracts propose, each with four signatures, two from each of two groups, and anyone runs the call three hours later. A third contract skips the wait with three of its groups (tl-).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-31: who can start the timelock, with checks (#209).
- 2027-01-02: #7479: the card names CCIP's timelock as the pool's own administration, and who can take the tokens out. MEDIUM stays (the census).
