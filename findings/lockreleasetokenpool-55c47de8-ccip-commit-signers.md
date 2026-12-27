---
id: lockreleasetokenpool-55c47de8-ccip-commit-signers
format: 2
title: CCIP ZENT pool releases tokens on quantum-forgeable Ronin commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xfa366026a8def1a6dcf752ba52b3d197c26e36e0"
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
  source: '0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3'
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
  source: '0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3'
  file: LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3'
  file: TokenPool.sol
  line: 228
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: ronin
  call: '0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '6916147374840168594'
  is: true
  says: the pool accepts transfers from Ronin
  for:
  - what
  - evidence-1
- id: router
  call: '0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3'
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
  call: '0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3'
  fn: owner()(address)
  is: '0xfa366026a8def1a6dcf752ba52b3d197c26e36e0'
  says: the pool's owner, who can set its router, is 0xfa366026
  for:
  - evidence-3
  - action
- id: held
  call: '0xdbb7a34bf10169d6d2d0d02a6cbb436cf4381bfa'
  fn: balanceOf(address)(uint256)
  args: 
  - '0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3'
  is: 5370018296318576326274494
  says: "the pool holds 5,370,018 ZENT"
  for:
  - what
  - notes
- id: limit
  call: '0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3'
  data: '0xaf58d59f0000000000000000000000000000000000000000000000005ffb1764e3994092'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b1aa46b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: "its inbound limit for that chain is off"
  for:
  - what
  - notes
- id: pays
  call: '0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000005ffb1764e3994092000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000471254670bd6e878eedbe000000000000000000000000dbb7a34bf10169d6d2d0d02a6cbb436cf4381bfa0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000052fed5115d8b7397c09eb4ce2f0a99739891d6b800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9a3ed7007809cfd666999e439076b4ce4120528d'
  is: '0x0000000000000000000000000000000000000000000471254670bd6e878eedbe'
  says: "on the off-ramp's word the pool pays 5,370,018 ZENT to an account the message names"
  for:
  - what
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
  claims: "8ac983ef4ef284abcf6093bbce35a13366a8fc14adf429b21634623724130a55"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lane limits match: one lane, limit off; holds 5.37M ZENT; owner a plain account 0xfa366026 (nonce 21); setRouter is owner-only (node); MEDIUM holds"
  claims: "b5f19b7d2de43cb17e8eaf37db2f12080498b89b17eadb8984bd04180615333e"
related:
- commitstore-e4167750-ocr-don-ecdsa-signers
---

## What happens

This pool holds the ZENT that CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures, so a quantum attacker who derives enough signer keys invents them. One such message can take everything: its lane has no limit.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3#code) pays only for an off-ramp the router lists, such as [Ronin's](https://etherscan.io/address/0x9a3ed7007809cfd666999e439076b4ce4120528d#code), whose [commit store](https://etherscan.io/address/0xe41677500b425999cb4133950ca3ab79ea7470a6#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0xfa366026a8def1a6dcf752ba52b3d197c26e36e0) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. The Ronin off-ramp 0x9a3ed700 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0xe4167750 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,600,000: 16,584 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xfa366026a8def1a6dcf752ba52b3d197c26e36e0
- Sourcify/Blockscout for 0x55c47de8bcfa02b3989f2b6f9542900e3a2ec6c3: verified, name LockReleaseTokenPool
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Found by listing the token admin registry's pools that support Ronin. Inbound limits by source chain (most at once, a day), read at the block on the 1 the router lists an off-ramp for: no limit. The pool holds 5,370,018 ZENT; the release on the widest lane, 6916147374840168594, was simulated.
- Project left empty: the token team that owns the pool is not named by a check.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
