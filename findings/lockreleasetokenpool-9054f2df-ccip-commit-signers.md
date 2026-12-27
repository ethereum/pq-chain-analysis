---
id: lockreleasetokenpool-9054f2df-ccip-commit-signers
format: 2
title: CCIP's OVER pool releases OVER on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x9054f2df5f2ac59b39a175c27a00165989d17d2b"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9054f2df5f2ac59b39a175c27a00165989d17d2b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4da7493c2ce2bece36e75aaddf39d5c041b6d468"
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
  source: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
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
  source: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
  file: LockReleaseTokenPool.sol
  line: 2467
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
  file: LockReleaseTokenPool.sol
  line: 1354
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
  fn: getToken()(address)
  is: '0x90ce5720c17587d28e4af120ae2d313b3bad1722'
  says: the pool pays out the token at 0x90ce5720
  for:
  - what
- id: symbol
  call: '0x90ce5720c17587d28e4af120ae2d313b3bad1722'
  fn: symbol()(string)
  is: OVER
  says: that token answers symbol OVER
  for:
  - what
- id: balance
  call: '0x90ce5720c17587d28e4af120ae2d313b3bad1722'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
  is: 37703980698073069081536284
  says: the pool holds 37,703,981 OVER at block 26,590,000
  for:
  - what
- id: chain
  call: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '15971525489660198786'
  is: true
  says: the pool accepts transfers from source chain 15971525489660198786
  for:
  - what
  - evidence-1
- id: router
  call: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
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
  - '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  is: true
  says: the router lists the off-ramp 0x6b4b6359 for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: commit
  source: '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  line: 310
  has: uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);
  says: that off-ramp executes only messages under a root its commit store holds
  for:
  - what
  - evidence-1
- id: store
  call: '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  data: '0x06285c69'
  is: '0x000000000000000000000000dac3a82cc5e7c137bf28e6ef4f68f29d66205ffe00000000000000000000000000000000000000000000000045849994fc9c7b15000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000056b30a0dcd8dc87ec08b80fa09502bab801fa78e000000000000000000000000df85c8381954694e74abd07488f452b4c2cddfb3000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: its commit store is 0xdac3a82c
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x0000000000000000dda641cfe44aff82'
  is: false
  says: the RMN does not curse the lane, so a release can run at block
  for:
  - what
- id: recover
  source: '0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the commit store accepts roots on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
  fn: owner()(address)
  is: '0x4da7493c2ce2bece36e75aaddf39d5c041b6d468'
  says: the pool's owner, who can set its router, is 0x4da7493c
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for OVER
  for:
  - project
- id: limit
  call: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
  data: '0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b18cd6b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: "its inbound limit for that chain is off"
  for:
  - what
  - notes
- id: pays
  call: '0x9054f2df5f2ac59b39a175c27a00165989d17d2b'
  data: '0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000001f3020e3a34635670f271c00000000000000000000000090ce5720c17587d28e4af120ae2d313b3bad17220000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ad897dd53328d86282a3a822c15201d669201aa800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd'
  is: '0x0000000000000000000000000000000000000000001f3020e3a34635670f271c'
  says: "on the off-ramp's word the pool pays 37,703,981 OVER to an account the message names"
  for:
  - what
  - notes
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
  claims: "833b442ce2920673d0129f9b74bfc0bdd83fd182473bd5230283967cd2eb857f"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays on an off-ramp the router lists, whose messages rest on the commit store's ECDSA signers; limit, ramp-widest and pays read the widest lane and simulate its release at the block"
  claims: "5daa7da8ff9d5f09a37da5bc5fe6add5984dc31c8bd4e520a7096cc44cb1f6a3"
related:
- commitstore-dac3a82c-rotate-signer-before-migrating
---

## What happens

This pool holds the OVER CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures, so a quantum attacker who derives enough signer keys invents them. One such message can take everything: none of its lanes has a limit.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x9054f2df5f2ac59b39a175c27a00165989d17d2b#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd#code), whose [commit store](https://etherscan.io/address/0xdac3a82cc5e7c137bf28e6ef4f68f29d66205ffe#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x9054f2df5f2ac59b39a175c27a00165989d17d2b#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x4da7493c2ce2bece36e75aaddf39d5c041b6d468#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0x6b4b6359 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0xdac3a82c holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,590,000: 18,717 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x4da7493c2ce2bece36e75aaddf39d5c041b6d468
- Sourcify/Blockscout for 0x9054f2df5f2ac59b39a175c27a00165989d17d2b: verified, name LockReleaseTokenPool
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The header's $0 counts priced tokens only: the pool holds 37,703,981 OVER (the balance check), which tools/tokens.json does not price.
- No card or review row on this address before.
- Inbound limits by source chain (most at once, a day), read at the block on the 3 the router lists an off-ramp for: no limit (on 3 chains). The pool holds 37,703,981 OVER; the release on the widest lane, 15971525489660198786, was simulated.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
