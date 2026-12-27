---
id: lockreleasetokenpool-7eeead45-ccip-commit-signers
format: 2
title: CCIP POWER pool releases tokens on quantum-forgeable Ronin commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x7eeead4571b12bc3e331e6ce2d954e1528ac2921"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7eeead4571b12bc3e331e6ce2d954e1528ac2921#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9eba6157b4841a57c4cd3359c2bf95ee0a0363df"
value:
  usd: 0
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
  source: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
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
  source: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
  file: LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
  file: TokenPool.sol
  line: 228
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: ronin
  call: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '6916147374840168594'
  is: true
  says: the pool accepts transfers from Ronin
  for:
  - what
  - evidence-1
- id: router
  call: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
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
  call: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
  fn: owner()(address)
  is: '0x9eba6157b4841a57c4cd3359c2bf95ee0a0363df'
  says: the pool's owner, who can set its router, is 0x9eba6157
  for:
  - evidence-3
  - action
- id: held
  call: '0x9dc44ae5be187eca9e2a67e33f27a4c91cea1223'
  fn: balanceOf(address)(uint256)
  args: 
  - '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
  is: 132970299171833196584290210
  says: "the pool holds 132,970,299 POWER"
  for:
  - what
  - notes
- id: limit
  call: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
  data: '0xaf58d59f0000000000000000000000000000000000000000000000005ffb1764e3994092'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b1aa46b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: "its inbound limit for that chain is off"
  for:
  - what
  - notes
- id: pays
  call: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000005ffb1764e3994092000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000006dfd8e5ca5f77ad312c7a20000000000000000000000009dc44ae5be187eca9e2a67e33f27a4c91cea12230000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000009b0b4aff23ac0e144bcb947ad99bde308dea564100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  is: '0x0000000000000000000000000000000000000000006dfd8e5ca5f77ad312c7a2'
  says: "on the off-ramp's word the pool pays 132,970,299 POWER to an account the message names"
  for:
  - what
  - notes
- id: safe-threshold
  call: '0x9eba6157b4841a57c4cd3359c2bf95ee0a0363df'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe acts on 3 signatures
  for:
  - notes
  - action
- id: safe-owners
  call: '0x9eba6157b4841a57c4cd3359c2bf95ee0a0363df'
  fn: getOwners()(address[])
  is:
  - '0xf0174e32d87d3e62f412f916086ee43834b3b336'
  - '0x7f0402f2f2b5913db4ae795969c3f3906129d534'
  - '0xdfc76e155edf3792c3e6492fe788c712e1b3a9ec'
  - '0xdc64ec17369a03132cc890481a0888c5bd704b89'
  - '0x18ac302c3f572f5ebb4c605fbb2ab4458f875c7a'
  says: the Safe has 5 owners, listed here
  for:
  - notes
  - action
- id: safe-no-guard
  storage: '0x9eba6157b4841a57c4cd3359c2bf95ee0a0363df'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no transaction guard set
  for:
  - notes
- id: own-sets-router
  call: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
  fn: setRouter(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x9eba6157b4841a57c4cd3359c2bf95ee0a0363df'
  is: []
  says: the owner can point the pool at another router by a direct call
  for:
  - notes
  - action
- id: own-router-stranger
  call: '0x7eeead4571b12bc3e331e6ce2d954e1528ac2921'
  fn: setRouter(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x2b5c74de'
  says: the same call from another account is refused
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays any router-listed Ronin off-ramp (TokenPool.sol:602, LockReleaseTokenPool.sol:74), whose commit store takes ECDSA-signed roots (OCR2Base.sol:256); node: pool holds 1.33e8 POWER"
  claims: "bcf25ce8a7ddaa2dffc31ad1ae705adf559fc00deb0c37b62b32af22ba7a172e"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-side backed: Safe 3 of 5 (owners listed, no guard); owner's setRouter works, stranger refused; both lanes off matches; MEDIUM holds"
  claims: "17d6cbeba2cae5882a898f1e44f2493be47c19b549afff68a11886f06616abb8"
related:
- commitstore-e4167750-ocr-don-ecdsa-signers
---

## What happens

This pool holds the POWER that CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. One such message can take everything: none of its lanes has a limit.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x7eeead4571b12bc3e331e6ce2d954e1528ac2921#code) pays only for an off-ramp the router lists, such as [Ronin's](https://etherscan.io/address/0x9a3ed7007809cfd666999e439076b4ce4120528d#code), whose [commit store](https://etherscan.io/address/0xe41677500b425999cb4133950ca3ab79ea7470a6#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x7eeead4571b12bc3e331e6ce2d954e1528ac2921#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x9eba6157b4841a57c4cd3359c2bf95ee0a0363df) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. The Ronin off-ramp 0x9a3ed700 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0xe4167750 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,600,000: 16,712 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x9eba6157b4841a57c4cd3359c2bf95ee0a0363df
- Sourcify/Blockscout for 0x7eeead4571b12bc3e331e6ce2d954e1528ac2921: verified, name LockReleaseTokenPool
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found by listing the token admin registry's pools that support Ronin. Inbound limits by source chain (most at once, a day), read at the block on the 2 the router lists an off-ramp for: no limit (on 2 chains). The pool holds 132,970,299 POWER; the release on the widest lane, 6916147374840168594, was simulated.
- Project left empty: the token team that owns the pool is not named by a check.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
