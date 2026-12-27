---
id: lockreleasetokenpool-41993c72-ccip-commit-signers
format: 2
title: CCIP's BGB pool releases BGB on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x41993c7228221403723b37d9f0b5f162c2902aa8"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x41993c7228221403723b37d9f0b5f162c2902aa8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbe760c1f66180c27f676de0d0c6e6ec825e01c18"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move CCIP commit reports to post-quantum signatures, or point the pool at a router whose off-ramps check them.
evidence_level: bytecode
checks:
- id: release
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: contracts/pools/LockReleaseTokenPool.sol
  line: 74
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: contracts/pools/LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: contracts/pools/TokenPool.sol
  line: 231
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  fn: getToken()(address)
  is: '0x54d2252757e1672eead234d27b1270728ff90581'
  says: the pool pays out the token at 0x54d22527
  for:
  - what
- id: symbol
  call: '0x54d2252757e1672eead234d27b1270728ff90581'
  fn: symbol()(string)
  is: BGB
  says: that token answers symbol BGB
  for:
  - what
- id: balance
  call: '0x54d2252757e1672eead234d27b1270728ff90581'
  fn: balanceOf(address)(uint256)
  args:
  - '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  is: 22736605139614411189564821
  says: the pool holds 22,736,605 BGB at block 26,590,000
  for:
  - what
- id: chain
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '18164309074156128038'
  is: true
  says: the pool accepts transfers from source chain 18164309074156128038
  for:
  - what
  - evidence-1
- id: router
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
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
  - '18164309074156128038'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: the router lists the off-ramp 0x26d3681d for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x0000000000000000fc1496dd437b0726'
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
- id: owner
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  fn: owner()(address)
  is: '0xbe760c1f66180c27f676de0d0c6e6ec825e01c18'
  says: the pool's owner, who can set its router, is 0xbe760c1f
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for BGB
  for:
  - project
- id: limit
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  data: '0xaf58d59f000000000000000000000000000000000000000000000000fc1496dd437b0726'
  is: '0x00000000000000000000000000000000000000000000e8ef1e96ae3897800000000000000000000000000000000000000000000000000000000000006b18cd6b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000e8ef1e96ae38978000000000000000000000000000000000000000000000000000109070fb184d420000'
  says: "its inbound limit for that chain lets out 1,100,000 BGB now and refills 26,400,038 a day"
  for:
  - what
  - notes
- id: pays
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  data: '0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000fc1496dd437b0726000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000e8ef1e96ae389780000000000000000000000000000054d2252757e1672eead234d27b1270728ff905810000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000027d3e7164a9263010d57626ac37371e3bd91c77000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x00000000000000000000000000000000000000000000e8ef1e96ae3897800000'
  says: "on the off-ramp's word the pool pays 1,100,000 BGB to an account the message names"
  for:
  - what
  - notes
- id: type
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  fn: typeAndVersion()(string)
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
  for:
  - name
  - notes
- id: safe-threshold
  call: '0xbe760c1f66180c27f676de0d0c6e6ec825e01c18'
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe acts on 4 signatures
  for:
  - notes
  - action
- id: safe-owners
  call: '0xbe760c1f66180c27f676de0d0c6e6ec825e01c18'
  fn: getOwners()(address[])
  is:
  - '0x45dd9fe504445325dd3034b815007b6f7024413d'
  - '0x181fa4c518dd99b83e9d9508df7337e07820ed90'
  - '0xba430e784fe11adbc20fa1a99193eed87acd68c7'
  - '0xe72bb9d10f6ea936d7d4507d298ab867128af54c'
  - '0xc7f81b58ec3937d11bf4ba74c04ff69e944423f2'
  - '0x27f05308f4b80242d3dca1d5e9c3ae976098e9c8'
  - '0x5b7b54c8bf4f5a4cc9b04bc45c76701fa73fe4d0'
  says: the Safe has 7 owners, listed here
  for:
  - notes
  - action
- id: safe-no-guard
  storage: '0xbe760c1f66180c27f676de0d0c6e6ec825e01c18'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no transaction guard set
  for:
  - notes
- id: own-sets-router
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  fn: setRouter(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xbe760c1f66180c27f676de0d0c6e6ec825e01c18'
  is: []
  says: the owner can point the pool at another router by a direct call
  for:
  - notes
  - action
- id: own-router-stranger
  call: '0x41993c7228221403723b37d9f0b5f162c2902aa8'
  fn: setRouter(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x2b5c74de'
  says: the same call from another account is refused
  for:
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000041993c7228221403723b37d9f0b5f162c2902aa8000000000000000000000000000000000000000000000000000000000000036300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019f70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000258300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002766000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000029e800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002a6000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002b570000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x72729391f4e225dc8d0eb51d810e5b610afe6517895bb948f3f0dc8ecd12974c"
  says: "this contract's code, its 8 immutable words zeroed, hashes to this"
  for: [evidence-1, evidence-2, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000e48d935e6c9e735463cccf29a7f11e32bc09136e000000000000000000000000000000000000000000000000000000000000036300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000019f70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000258300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002766000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000029e800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002a6000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002b570000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x72729391f4e225dc8d0eb51d810e5b610afe6517895bb948f3f0dc8ecd12974c"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [evidence-1, evidence-2, justification, what, whose]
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: releaseOrMint pays out after the router-listed off-ramp validates, the lane is uncursed at block, and the off-ramp's commit quorum recovers ECDSA signatures with ecrecover; the owner can change the router, so MEDIUM fits."
  claims: "c26a0ca26c4449a221e625edc53e2f6992adaee4351d782e14c8fab05f786e97"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-side backed: Safe 4 of 7 (owners listed, no guard); owner's setRouter works, stranger refused; 1.1M + 26.4M/day matches; MEDIUM holds"
  claims: "2cea49921574137899899a53ce197c3eb18230721915681974242e2359f47fe5"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays an off-ramp the router lists (TokenPool.sol:231, LockReleaseTokenPool.sol:74); off-ramp 0x26d3681d recovers F+1 commit signatures by ecrecover (MultiOCR3Base.sol:288, 318)"
  claims: "7ce0e024914b4fad1f4122746c78f0e46aad35fad5f56d7f20885a207f03ed5b"
related:
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This pool holds the BGB that CCIP users send from Ethereum and pays it out when an off-ramp the router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. The limit lets out 1.1 million at once and 26.4 million more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xe48d935e6c9e735463cccf29a7f11e32bc09136e#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which checks commit signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0xe48d935e6c9e735463cccf29a7f11e32bc09136e#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0xbe760c1f66180c27f676de0d0c6e6ec825e01c18#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain (_onlyOffRamp, router.isOffRamp), the risk-management proxy must not curse the chain, and the inbound rate limit must allow the amount; it then safeTransfers the amount to the receiver. The CCIP OffRamp 0x26d3681d (one of the off-ramps the router lists for this pool's lanes) executes messages from roots committed by MultiOCR3Base, which recovers each commit signature with ecrecover and needs F+1 distinct signers. The router's owner (Chainlink's timelock) sets which off-ramps count; the pool's owner sets its router and rate limits.

### Checks

- Etherscan shows source for 0x41993c7228221403723b37d9f0b5f162c2902aa8 only as a Similar Match of 0xe48d935e6c9e735463cccf29a7f11e32bc09136e (LockReleaseTokenPool), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- eth_getCode at block 26,590,000: 19,030 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0xbe760c1f66180c27f676de0d0c6e6ec825e01c18
- Sourcify/Blockscout for 0x41993c7228221403723b37d9f0b5f162c2902aa8: no verified source of its own today; Etherscan shows a Similar Match, whose code the source checks read
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The header's $0 counts priced tokens only: the pool holds 22,736,605 BGB (the balance check), which tools/tokens.json does not price.
- No card or review row on this address before.
- Inbound limits by source chain (most at once, a day), read at the block on the 1 the router lists an off-ramp for: 1,100,000, 26,400,038. The pool holds 22,736,605 BGB; the release on the widest lane, 18164309074156128038, was simulated.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
