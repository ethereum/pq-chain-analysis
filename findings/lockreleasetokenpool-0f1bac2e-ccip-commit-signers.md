---
id: lockreleasetokenpool-0f1bac2e-ccip-commit-signers
format: 2
title: CCIP's apyUSD pool releases apyUSD on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0f1bac2ea0311130da778c1ca287204338739f73"
  name:
  project: chainlink
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0f1bac2ea0311130da778c1ca287204338739f73#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf9862efc1704ac05e687f66e5cd8c130e5663ce2"
value:
  usd: 7805147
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
  source: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  file: LockReleaseTokenPool.sol
  line: 2198
  has: i_token.safeTransfer(receiver, amount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  file: LockReleaseTokenPool.sol
  line: 1674
  has: _validateReleaseOrMint(releaseOrMintIn, localAmount);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: "0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5"
  file: LockReleaseTokenPool.sol
  line: 1732
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
  fn: getToken()(address)
  is: '0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a'
  says: the pool pays out the token at 0x38eeb52f
  for:
  - what
- id: symbol
  call: '0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a'
  fn: symbol()(string)
  is: apyUSD
  says: that token answers symbol apyUSD
  for:
  - what
- id: balance
  call: '0x38eeb52f0771140d10c4e9a9a72349a329fe8a6a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0f1bac2ea0311130da778c1ca287204338739f73'
  is: 5935348863909228211931461
  says: the pool holds 5,935,349 apyUSD at block 26,590,000
  for:
  - what
- id: chain
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '11344663589394136015'
  is: true
  says: the pool accepts transfers from source chain 11344663589394136015
  for:
  - what
  - evidence-1
- id: router
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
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
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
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
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
  fn: owner()(address)
  is: '0xf9862efc1704ac05e687f66e5cd8c130e5663ce2'
  says: the pool's owner, who can set its router, is 0xf9862efc
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for apyUSD
  for:
  - project
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000000f1bac2ea0311130da778c1ca287204338739f730000000000000000000000000000000000000000000000000000000000000294000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002dc000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000073f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000085b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000a2d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000dd90000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000190f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001e1200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002650000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000026820000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000296b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000299d0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xfed269fc0568ee096a1fa77c1777c0f89e7e1fb00f5705cb2041da5d0b613e21"
  says: "this contract's code, its 13 immutable words zeroed, hashes to this"
  for: [evidence-1, evidence-2, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000000e9ca42bc60be25f9a67f52173067cc0bb405bb50000000000000000000000000000000000000000000000000000000000000294000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000002dc000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000073f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000085b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000a2d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000dd90000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000190f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001e1200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002650000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000026820000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000296b0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000299d0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xfed269fc0568ee096a1fa77c1777c0f89e7e1fb00f5705cb2041da5d0b613e21"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: release runs only under a CommitStore root on f+1 ECDSA signers, the lane is uncursed at block, and the owner can change the router, so MEDIUM fits."
  claims: "a4a5fe002e28db754e5525e6db38f8f1edb29315449255ccfc5a2a8d7b69a1c1"
- who: "skylenet:T-01a268f4-f8c2-726d-b3f5-8e60ecb94c33, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the value re-run (#2076): all checks still pass, the balance check still backs the held apyUSD behind value.usd, and release still needs the router-listed off-ramp's f+1 ECDSA commit quorum with the lane uncursed."
  claims: "ade542c33c3625c2b59260021588f59ec350695f952e4d06e405ead6e37885e1"
related:
- commitstore-9b9ec8e2-rotate-signer-before-migrating
---

## What happens

This pool holds the apyUSD CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. The off-ramp takes messages only under roots its commit store holds, on ECDSA signatures; a quantum attacker who derives enough signer keys can release the pool's tokens.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12#code), whose [commit store](https://etherscan.io/address/0x9b9ec8e26955c034828bbd78e22ab258d983dcdb#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0xf9862efc1704ac05e687f66e5cd8c130e5663ce2#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0x66d84fed (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0x9b9ec8e2 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- eth_getCode at block 26,590,000: 15,453 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0xf9862efc1704ac05e687f66e5cd8c130e5663ce2
- Etherscan shows source for 0x0f1bac2ea0311130da778c1ca287204338739f73 only as a Similar Match of 0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5 (LockReleaseTokenPool), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- value at block 26,590,000: 0.00 ETH + 1 priced token = $7,805,147
- The pool holds 5,935,349 apyUSD (the balance check), priced by tools/tokens.json's apyUSD entry (#2076).
- No card or review row on this address before.
- Inbound rate limits were not read; other lanes the router lists for this pool were not read.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-12: value re-run at the block with tokens.json's apyUSD entry (#2076): $7,805,147, was 0.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
