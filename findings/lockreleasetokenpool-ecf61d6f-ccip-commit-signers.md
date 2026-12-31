---
id: lockreleasetokenpool-ecf61d6f-ccip-commit-signers
format: 2
title: CCIP's USDf pool releases USDf on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xecf61d6faa3b9fae7195af3bc9891450c1733f78"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0xecf61d6faa3b9fae7195af3bc9891450c1733f78#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7"
value:
  usd: 164690933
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
  source: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  file: node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/LockReleaseTokenPool.sol
  line: 74
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  file: node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  file: node_modules/@chainlink/contracts-ccip/src/v0.8/ccip/pools/TokenPool.sol
  line: 228
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  fn: getToken()(address)
  is: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  says: the pool pays out the token at 0xfa2b947e
  for:
  - what
- id: symbol
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: symbol()(string)
  is: USDf
  says: that token answers symbol USDf
  for:
  - what
- id: balance
  call: '0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  is: 165319665014404115143696952
  says: the pool holds 165,319,665 USDf at block 26,590,000
  for:
  - what
- id: chain
  call: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '11344663589394136015'
  is: true
  says: the pool accepts transfers from source chain 11344663589394136015
  for:
  - what
  - evidence-1
- id: router
  call: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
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
  - '11344663589394136015'
  - '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  is: true
  says: the router lists the off-ramp 0x66d84fed for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: commit
  source: '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  line: 310
  has: uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);
  says: that off-ramp executes only messages under a root its commit store holds
  for:
  - what
  - evidence-1
- id: store
  call: '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  data: '0x06285c69'
  is: '0x0000000000000000000000009b9ec8e26955c034828bbd78e22ab258d983dcdb00000000000000000000000000000000000000000000000045849994fc9c7b150000000000000000000000000000000000000000000000009d70576d8e253bcf00000000000000000000000035c724666ba31632a56bad4390eb69f206ab60c70000000000000000000000007afe7088aff57173565f4b034167643aa8b9171c000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: its commit store is 0x9b9ec8e2
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x00000000000000009d70576d8e253bcf'
  is: false
  says: the RMN does not curse the lane, so a release can run at block
  for:
  - what
- id: recover
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the commit store accepts roots on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  fn: owner()(address)
  is: '0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7'
  says: the pool's owner, who can set its router, is 0x1e482b60
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for USDf
  for:
  - project
- id: limit
  call: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  data: '0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b18cd6b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: "its inbound limit for that chain is off"
  for:
  - what
  - notes
- id: pays
  call: '0xecf61d6faa3b9fae7195af3bc9891450c1733f78'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000088bfccff8763de6795a238000000000000000000000000fa2b947eec368f42195f24f36d2af29f7c24cec20000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000004b66431f9e5f5cd026ae48e617902207b43048d400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  is: '0x00000000000000000000000000000000000000000088bfccff8763de6795a238'
  says: "on the off-ramp's word the pool pays 165,319,665 USDf to an account the message names"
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
  claims: "32ec53cd7665d5044728fdcdd5760f54aa53a5fe3ae3fafb12381474b46b8407"
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the value re-run (#2076): all checks still pass, the balance check still backs the held USDf behind value.usd, and release still needs the router-listed off-ramp's f+1 ECDSA commit quorum with the lane uncursed."
  claims: "36b824990f29f39d98dd44ef2c2cec74a71e6f782ac1cf0a221a57296dd90282"
- who: "skylenet:T-01a2b5b1-f0d3-71fc-a293-2720947fe023, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays on an off-ramp the router lists, whose messages rest on the commit store's ECDSA signers; limit, ramp-widest and pays read the widest lane and simulate its release at the block"
  claims: "0e14528984e44f8e1623cce1e2d0bc9e885db2203186f81b78ac8a5cc83dd055"
related: [commitstore-9b9ec8e2-rotate-signer-before-migrating, safe-1e482b60-admin-owner-keys]
---

## What happens

This pool holds the USDf CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. One such message can take everything: 3 of its 4 lanes have no limit.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xecf61d6faa3b9fae7195af3bc9891450c1733f78#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12#code), whose [commit store](https://etherscan.io/address/0x9b9ec8e26955c034828bbd78e22ab258d983dcdb#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0xecf61d6faa3b9fae7195af3bc9891450c1733f78#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0x66d84fed (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0x9b9ec8e2 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,590,000: 15,092 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7
- Sourcify/Blockscout for 0xecf61d6faa3b9fae7195af3bc9891450c1733f78: verified, name LockReleaseTokenPool
- value at block 26,590,000: 0.00 ETH + 1 priced token = $164,690,933
- The pool holds 165,319,665 USDf (the balance check), priced by tools/tokens.json's USDf entry (#2076).
- No card or review row on this address before.
- Inbound limits by source chain (most at once, a day), read at the block on the 4 the router lists an off-ramp for: no limit (on 3 chains); 0.01, 0.01. The pool holds 165,319,665 USDf; the release on the widest lane, 11344663589394136015, was simulated.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-12: value re-run at the block with tokens.json's USDf entry (#2076): $164,690,933, was 0.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
