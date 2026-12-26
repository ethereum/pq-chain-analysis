---
id: lockreleasetokenpool-639f35c5-ccip-commit-signers
format: 2
title: CCIP's FLUID pool releases FLUID on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"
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
  source: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  file: src/v0.8/ccip/pools/LockReleaseTokenPool.sol
  line: 74
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  file: src/v0.8/ccip/pools/LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  file: src/v0.8/ccip/pools/TokenPool.sol
  line: 228
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  fn: getToken()(address)
  is: '0x6f40d4a6237c257fff2db00fa0510deeecd303eb'
  says: the pool pays out the token at 0x6f40d4a6
  for:
  - what
- id: symbol
  call: '0x6f40d4a6237c257fff2db00fa0510deeecd303eb'
  fn: symbol()(string)
  is: FLUID
  says: that token answers symbol FLUID
  for:
  - what
- id: balance
  call: '0x6f40d4a6237c257fff2db00fa0510deeecd303eb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  is: 3504784883331288728288924
  says: the pool holds 3,504,785 FLUID at block 26,590,000
  for:
  - what
- id: chain
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '4949039107694359620'
  is: true
  says: the pool accepts transfers from source chain 4949039107694359620
  for:
  - what
  - evidence-1
- id: router
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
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
  - '4949039107694359620'
  - '0xdf615ef8d4c64d0ed8fd7824bbed2f6a10245ac9'
  is: true
  says: the router lists the off-ramp 0xdf615ef8 for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: commit
  source: '0xdf615ef8d4c64d0ed8fd7824bbed2f6a10245ac9'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  line: 310
  has: uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);
  says: that off-ramp executes only messages under a root its commit store holds
  for:
  - what
  - evidence-1
- id: store
  call: '0xdf615ef8d4c64d0ed8fd7824bbed2f6a10245ac9'
  data: '0x06285c69'
  is: '0x000000000000000000000000f7b343a17445f175f2dd9f5cb29baf0a8de75ed300000000000000000000000000000000000000000000000045849994fc9c7b1500000000000000000000000000000000000000000000000044ae84d8e9a3744400000000000000000000000067761742ac8a21ec4d76ca18cbd701e5a6f3bef3000000000000000000000000efc4a18af59398ff23bfe7325f2401ad44286f4d000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: its commit store is 0xf7b343a1
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x000000000000000044ae84d8e9a37444'
  is: false
  says: the RMN does not curse the lane, so a release can run at block
  for:
  - what
- id: recover
  source: '0xf7b343a17445f175f2dd9f5cb29baf0a8de75ed3'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the commit store accepts roots on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  fn: owner()(address)
  is: '0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e'
  says: the pool's owner, who can set its router, is 0x4f6f977a
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for FLUID
  for:
  - project
- id: limit
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  data: '0xaf58d59f00000000000000000000000000000000000000000000000044ae84d8e9a37444'
  is: '0x00000000000000000000000000000000000000000001a784379d99db42000000000000000000000000000000000000000000000000000000000000006b18cd6b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000001a784379d99db42000000000000000000000000000000000000000000000000000001413ebe18ba7c97b4'
  says: "its inbound limit for that chain lets out 2,000,000 FLUID now and refills 2,000,000 a day"
  for:
  - what
  - notes
- id: pays
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  data: '0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000044ae84d8e9a37444000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001a784379d99db420000000000000000000000000000006f40d4a6237c257fff2db00fa0510deeecd303eb0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000002d29d728c48c3f75e221d28d844e2bdfe5656bfc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdf615ef8d4c64d0ed8fd7824bbed2f6a10245ac9'
  is: '0x00000000000000000000000000000000000000000001a784379d99db42000000'
  says: "on the off-ramp's word the pool pays 2,000,000 FLUID to an account the message names"
  for:
  - what
  - notes
- id: type
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  fn: typeAndVersion()(string)
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
  for:
  - name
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
  claims: "8851ec400b419e3741baa6f90462fa5094b1439992c1ddbee8e3fc91c2768e6a"
related:
- commitstore-f7b343a1-rotate-signer-before-migrating
---

## What happens

This pool holds the FLUID CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. The widest limit lets out 2 million at once and 2 million more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0xdf615ef8d4c64d0ed8fd7824bbed2f6a10245ac9#code), whose [commit store](https://etherscan.io/address/0xf7b343a17445f175f2dd9f5cb29baf0a8de75ed3#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0xdf615ef8 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0xf7b343a1 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,590,000: 19,319 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e
- Sourcify/Blockscout for 0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c: no verified source of its own today; Etherscan shows a Similar Match, whose code the source checks read
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The header's $0 counts priced tokens only: the pool holds 3,504,785 FLUID (the balance check), which tools/tokens.json does not price.
- No card or review row on this address before.
- Inbound limits by source chain (most at once, a day), read at the block on the 5 the router lists an off-ramp for: 2,000,000, 2,000,000 (on 2 chains); 0.0005, 0.0005; 500,000, 499,997; 2,000, 2,000. The pool holds 3,504,785 FLUID; the release on the widest lane, 4949039107694359620, was simulated.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
