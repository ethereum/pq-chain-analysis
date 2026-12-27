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
  name:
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
related:
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This pool holds the BGB that CCIP users send from Ethereum and pays it out when an off-ramp the router lists delivers a message. The off-ramp accepts messages committed on ECDSA signatures of its signers, so a quantum attacker who derives enough of them can release the pool's tokens.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xe48d935e6c9e735463cccf29a7f11e32bc09136e#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which checks commit signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0xe48d935e6c9e735463cccf29a7f11e32bc09136e#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0xbe760c1f66180c27f676de0d0c6e6ec825e01c18#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain (_onlyOffRamp, router.isOffRamp), the risk-management proxy must not curse the chain, and the inbound rate limit must allow the amount; it then safeTransfers the amount to the receiver. The CCIP OffRamp 0x26d3681d (one of the off-ramps the router lists for this pool's lanes) executes messages from roots committed by MultiOCR3Base, which recovers each commit signature with ecrecover and needs F+1 distinct signers. The router's owner (Chainlink's timelock) sets which off-ramps count; the pool's owner sets its router and rate limits.

### Checks

- eth_getCode at block 26,590,000: 19,030 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0xbe760c1f66180c27f676de0d0c6e6ec825e01c18
- Etherscan shows source for 0x41993c7228221403723b37d9f0b5f162c2902aa8 only as a Similar Match of 0xe48d935e6c9e735463cccf29a7f11e32bc09136e (LockReleaseTokenPool), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The header's $0 counts priced tokens only: the pool holds 22,736,605 BGB (the balance check), which tools/tokens.json does not price.
- No card or review row on this address before.
- Inbound rate limits were not read; other lanes the router lists for this pool were not read.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
