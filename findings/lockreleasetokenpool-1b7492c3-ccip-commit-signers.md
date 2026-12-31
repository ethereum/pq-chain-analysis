---
id: lockreleasetokenpool-1b7492c3-ccip-commit-signers
format: 2
title: Chainlink's CCIP LINK pool releases LINK on keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x1b7492c3bd23a4adb448710e4275ff14a5288932"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b7492c3bd23a4adb448710e4275ff14a5288932#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 2407653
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
  source: '0x1b7492c3bd23a4adb448710e4275ff14a5288932'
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
  source: '0x1b7492c3bd23a4adb448710e4275ff14a5288932'
  file: LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x1b7492c3bd23a4adb448710e4275ff14a5288932'
  file: TokenPool.sol
  line: 228
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: router
  call: '0x1b7492c3bd23a4adb448710e4275ff14a5288932'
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
  - '15971525489660198786'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: 'true'
  says: the router lists the off-ramp 0x26d3681d for one of this pool's source chains
  for:
  - what
  - evidence-1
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
  call: '0x1b7492c3bd23a4adb448710e4275ff14a5288932'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner, who can set its router, is 0x44835bbb
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for LINK
  for:
  - project
- id: held
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args: 
  - '0x1b7492c3bd23a4adb448710e4275ff14a5288932'
  is: 322941629512078212897353
  says: "the pool holds 322,942 LINK"
  for:
  - what
  - notes
- id: limit
  call: '0x1b7492c3bd23a4adb448710e4275ff14a5288932'
  data: '0xaf58d59f00000000000000000000000000000000000000000000000055c67227e8c0b329'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b1a4663000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: "its inbound limit for that chain is off"
  for:
  - what
  - notes
- id: ramp-widest
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args: 
  - '6180753054346818345'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: "the router lists off-ramp 0x26d3681d for that chain, 6180753054346818345"
  for:
  - what
  - notes
- id: pays
  call: '0x1b7492c3bd23a4adb448710e4275ff14a5288932'
  data: '0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000055c67227e8c0b329000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000004462b3689f26ab869a49000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000003201a20d2a33820c0dac8bc93c4819755c2a8c7f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x000000000000000000000000000000000000000000004462b3689f26ab869a49'
  says: "on the off-ramp's word the pool pays 322,942 LINK to an account the message names"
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
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release, validate, onlyramp, router and ramp show only router-listed off-ramps release; recover shows that off-ramp commits on ECDSA signatures; owner backs the fix"
  claims: "c17ac8be39f7f2cc4999f7fd5d0718885389dbcb084bcf2d04ba2a2dccd1d6f9"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: releaseOrMint accepts only a router-listed off-ramp for a supported lane, that off-ramp commits roots on ECDSA signers, and the pool pays the receiver; no other card covers this address."
  claims: "31f9ea8ace2f41ff9f6b9e91287fc866b44b3f2a5ab6fe808a4554482c70e7e6"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays on an off-ramp the router lists, whose messages rest on the commit store's ECDSA signers; limit, ramp-widest and pays read the widest lane and simulate its release at the block"
  claims: "a7d2b6762aca70e69e625eb8d7b82db1561e54b9612896dc2a53d1d93aedf801"
- who: "skylenet:T-01a2c9ee-3c75-7756-ba29-ea5588636223, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold; timelock 0x44835bbb has two many-signer proposers (2 of 3 groups, 2 keys each), a three-hour delay, and a bypasser contract needing three groups."
  claims: "1e9feacc0a9f37894afcaa78d0655007a5ad822ad2e4143e66c1b886e529b62e"
related:
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This pool holds the LINK that CCIP users send from Ethereum and pays it out when an off-ramp on Chainlink's router delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. One such message can take everything: 5 of its 57 lanes have no limit.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x1b7492c3bd23a4adb448710e4275ff14a5288932#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which checks commit signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x1b7492c3bd23a4adb448710e4275ff14a5288932#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain (_onlyOffRamp, router.isOffRamp), the risk-management proxy must not curse the chain, and the inbound rate limit must allow the amount; it then safeTransfers the amount to the receiver. The CCIP OffRamp 0x26d3681d (one of the off-ramps the router lists for this pool's lanes) executes messages from roots committed by MultiOCR3Base, which recovers each commit signature with ecrecover and needs F+1 distinct signers. The router's owner (Chainlink's timelock) sets which off-ramps count; the pool's owner sets its router and rate limits.

### Checks

- eth_getCode at block 26,598,000: 19,319 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,598,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify/Blockscout for 0x1b7492c3bd23a4adb448710e4275ff14a5288932: verified, name LockReleaseTokenPool
- value at block 26,598,000: 0.00 ETH + 1 priced token = $2,407,653
- Value: the header's $2,407,653 counts priced tokens held; the pool's LINK is the value at risk.
- The off-ramp's own cards cover its commit check (same pattern, MEDIUM); this card covers what the pool pays out on it. No card or review row on this address before.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).
- Inbound limits by source chain (most at once, a day), read at the block on the 57 the router lists an off-ramp for: 55,000, 1,319,155 (on 38 chains); 50,000, 1,199,232 (on 6 chains); 50,000, 400,032 (on 5 chains); no limit (on 5 chains); 5e-05, 0.001; 5e-06, 0.0001; and 1 other settings. The pool holds 322,942 LINK; the release on the widest lane, 6180753054346818345, was simulated.
- Who acts for the owner, timelock 0x44835bbb: two many-signer contracts propose, each with four signatures, two from each of two groups, and anyone runs the call three hours later. A third contract skips the wait with three of its groups (tl-).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-31: who can start the timelock, with checks (#209).
