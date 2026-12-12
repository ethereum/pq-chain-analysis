---
id: lockreleasetokenpool-0c31b5dc-ccip-commit-signers
format: 2
title: CCIP's FHE pool releases FHE on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0c31b5dcf3cd6e588938d0699912d0028c911362"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0c31b5dcf3cd6e588938d0699912d0028c911362#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x468ff40d484df5b3a0567fc8556f284e7e3ce6cd"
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
  source: '0x0c31b5dcf3cd6e588938d0699912d0028c911362'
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
  source: '0x0c31b5dcf3cd6e588938d0699912d0028c911362'
  file: LockReleaseTokenPool.sol
  line: 2467
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x0c31b5dcf3cd6e588938d0699912d0028c911362'
  file: LockReleaseTokenPool.sol
  line: 1354
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x0c31b5dcf3cd6e588938d0699912d0028c911362'
  fn: getToken()(address)
  is: '0xd55c9fb62e176a8eb6968f32958fefdd0962727e'
  says: the pool pays out the token at 0xd55c9fb6
  for:
  - what
- id: symbol
  call: '0xd55c9fb62e176a8eb6968f32958fefdd0962727e'
  fn: symbol()(string)
  is: FHE
  says: that token answers symbol FHE
  for:
  - what
- id: balance
  call: '0xd55c9fb62e176a8eb6968f32958fefdd0962727e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c31b5dcf3cd6e588938d0699912d0028c911362'
  is: 755523801319996874378348016
  says: the pool holds 755,523,801 FHE at block 26,590,000
  for:
  - what
- id: chain
  call: '0x0c31b5dcf3cd6e588938d0699912d0028c911362'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '11690709103138290329'
  is: true
  says: the pool accepts transfers from source chain 11690709103138290329
  for:
  - what
  - evidence-1
- id: router
  call: '0x0c31b5dcf3cd6e588938d0699912d0028c911362'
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
  - '11690709103138290329'
  - '0x8fee869edd935391b4979f8c79560102a8594b28'
  is: true
  says: the router lists the off-ramp 0x8fee869e for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: commit
  source: '0x8fee869edd935391b4979f8c79560102a8594b28'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  line: 310
  has: uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);
  says: that off-ramp executes only messages under a root its commit store holds
  for:
  - what
  - evidence-1
- id: store
  call: '0x8fee869edd935391b4979f8c79560102a8594b28'
  data: '0x06285c69'
  is: '0x00000000000000000000000098d0f843ae9ba7c55f6e3941e6660a5947a67ed900000000000000000000000000000000000000000000000045849994fc9c7b15000000000000000000000000000000000000000000000000a23dbdfd40fbba99000000000000000000000000e69a1e9c2a0931d31593b201bd0cd5bd39692e700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: its commit store is 0x98d0f843
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x0c31b5dcf3cd6e588938d0699912d0028c911362'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x0000000000000000a23dbdfd40fbba99'
  is: false
  says: the RMN does not curse the lane, so a release can run at block
  for:
  - what
- id: recover
  source: '0x98d0f843ae9ba7c55f6e3941e6660a5947a67ed9'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the commit store accepts roots on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x0c31b5dcf3cd6e588938d0699912d0028c911362'
  fn: owner()(address)
  is: '0x468ff40d484df5b3a0567fc8556f284e7e3ce6cd'
  says: the pool's owner, who can set its router, is 0x468ff40d
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for FHE
  for:
  - project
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
  claims: "39ecd93169ef993322f93a980f0b2cee47e1b037243c25f404bdf88058733c50"
related:
- commitstore-98d0f843-rotate-signer-before-migrating
---

## What happens

This pool holds the FHE CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. The off-ramp takes messages only under roots its commit store holds, on ECDSA signatures; a quantum attacker who derives enough signer keys can release the pool's tokens.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x0c31b5dcf3cd6e588938d0699912d0028c911362#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x8fee869edd935391b4979f8c79560102a8594b28#code), whose [commit store](https://etherscan.io/address/0x98d0f843ae9ba7c55f6e3941e6660a5947a67ed9#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x0c31b5dcf3cd6e588938d0699912d0028c911362#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x468ff40d484df5b3a0567fc8556f284e7e3ce6cd#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0x8fee869e (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0x98d0f843 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,590,000: 18,717 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x468ff40d484df5b3a0567fc8556f284e7e3ce6cd
- Sourcify/Blockscout for 0x0c31b5dcf3cd6e588938d0699912d0028c911362: verified, name LockReleaseTokenPool
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The header's $0 counts priced tokens only: the pool holds 755,523,801 FHE (the balance check), which tools/tokens.json does not price.
- No card or review row on this address before.
- Inbound rate limits were not read; other lanes the router lists for this pool were not read.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
