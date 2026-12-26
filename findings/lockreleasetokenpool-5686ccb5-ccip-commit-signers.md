---
id: lockreleasetokenpool-5686ccb5-ccip-commit-signers
format: 2
title: CCIP LUAUSD pool releases tokens on quantum-forgeable Ronin commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c#code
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
evidence_level: source
checks:
- id: release
  source: '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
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
  source: '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
  file: LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
  file: TokenPool.sol
  line: 228
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: ronin
  call: '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '6916147374840168594'
  is: true
  says: the pool accepts transfers from Ronin
  for:
  - what
  - evidence-1
- id: router
  call: '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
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
  call: '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner, who can set its router, is 0x44835bbb
  for:
  - evidence-3
  - action
- id: held
  call: '0x540dde0739eefaf90d0ca05aca90513ce89e7e79'
  fn: balanceOf(address)(uint256)
  args: 
  - '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
  is: 31824033133520951899409
  says: "the pool holds 31,824 LUAUSD"
  for:
  - what
  - notes
- id: limit
  call: '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
  data: '0xaf58d59f0000000000000000000000000000000000000000000000005ffb1764e3994092'
  is: '0x000000000000000000000000000000000000000000000c5e6995fa8e86800000000000000000000000000000000000000000000000000000000000006b1aa46b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000c5e6995fa8e868000000000000000000000000000000000000000000000000000000961c84f887ab600'
  says: "its inbound limit for that chain lets out 58,410 LUAUSD now and refills 58,410 a day"
  for:
  - what
  - notes
- id: pays
  call: '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000005ffb1764e3994092000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000006bd2f2dd3fbc1bef511000000000000000000000000540dde0739eefaf90d0ca05aca90513ce89e7e790000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000e6712a2b96780986342e2c3c0accdce58fc7ac3800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  is: '0x0000000000000000000000000000000000000000000006bd2f2dd3fbc1bef511'
  says: "on the off-ramp's word the pool pays 31,824 LUAUSD to an account the message names"
  for:
  - what
  - notes
- id: type
  call: '0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c'
  fn: typeAndVersion()(string)
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
  for:
  - name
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
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint (LockReleaseTokenPool.sol:67,74) pays only router-listed off-ramps; Ronin off-ramp 0x9a3ed700 verifies roots of CommitStore 0xe4167750, which ecrecovers OCR signers"
  claims: "6b1940111621632beea0c7c00e6d20c2bd7d0ce754755ad2cbb471b9d232d130"
related:
- commitstore-e4167750-ocr-don-ecdsa-signers
---

## What happens

This pool holds the LUAUSD that CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. One such message can take all of it: the widest limit is above what the pool holds.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c#code) pays only for an off-ramp the router lists, such as [Ronin's](https://etherscan.io/address/0x9a3ed7007809cfd666999e439076b4ce4120528d#code), whose [commit store](https://etherscan.io/address/0xe41677500b425999cb4133950ca3ab79ea7470a6#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. The Ronin off-ramp 0x9a3ed700 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0xe4167750 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,600,000: 19,319 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify/Blockscout for 0x5686ccb55ee86beb1e8a1cf7c769930f3a5e521c: no verified source of its own today; Etherscan shows a Similar Match, whose code the source checks read
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found by listing the token admin registry's pools that support Ronin. Inbound limits by source chain (most at once, a day), read at the block on the 1 the router lists an off-ramp for: 58,410, 58,410. The pool holds 31,824 LUAUSD; the release on the widest lane, 6916147374840168594, was simulated.
- Project left empty: the token team that owns the pool is not named by a check.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
