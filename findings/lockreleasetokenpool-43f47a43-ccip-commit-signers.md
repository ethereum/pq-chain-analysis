---
id: lockreleasetokenpool-43f47a43-ccip-commit-signers
format: 2
title: CCIP's savETH pool releases savETH on quantum-forgeable commit signatures
status: confirmed
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x43f47a434dadd5a122c42e49378365cca949fa54"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x43f47a434dadd5a122c42e49378365cca949fa54#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd4d23209aae8630bf386b7393763a5b7865e57cb"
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
  source: "0xede803b34b30c8de6a128de57b855263cd8c55bc"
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
  source: "0xede803b34b30c8de6a128de57b855263cd8c55bc"
  file: LockReleaseTokenPool.sol
  line: 2467
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: "0xede803b34b30c8de6a128de57b855263cd8c55bc"
  file: LockReleaseTokenPool.sol
  line: 1354
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x43f47a434dadd5a122c42e49378365cca949fa54'
  fn: getToken()(address)
  is: '0xda06ee2dacf9245aa80072a4407debdea0d7e341'
  says: the pool pays out the token at 0xda06ee2d
  for:
  - what
- id: symbol
  call: '0xda06ee2dacf9245aa80072a4407debdea0d7e341'
  fn: symbol()(string)
  is: savETH
  says: that token answers symbol savETH
  for:
  - what
- id: balance
  call: '0xda06ee2dacf9245aa80072a4407debdea0d7e341'
  fn: balanceOf(address)(uint256)
  args:
  - '0x43f47a434dadd5a122c42e49378365cca949fa54'
  is: 1702104674982733021693
  says: the pool holds 1,702 savETH at block 26,590,000
  for:
  - what
- id: chain
  call: '0x43f47a434dadd5a122c42e49378365cca949fa54'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '4627098889531055414'
  is: true
  says: the pool accepts transfers from source chain 4627098889531055414
  for:
  - what
  - evidence-1
- id: router
  call: '0x43f47a434dadd5a122c42e49378365cca949fa54'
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
  - '4627098889531055414'
  - '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  is: true
  says: the router lists the off-ramp 0x418dcbcf for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: commit
  source: '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  file: src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol
  line: 310
  has: uint256 timestampCommitted = ICommitStore(i_commitStore).verify(hashedLeaves, report.proofs, report.proofFlagBits);
  says: that off-ramp executes only messages under a root its commit store holds
  for:
  - what
  - evidence-1
- id: store
  call: '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  data: '0x06285c69'
  is: '0x0000000000000000000000009f592c28590595f3f78a8881e8dbb9984ed705cd00000000000000000000000000000000000000000000000045849994fc9c7b150000000000000000000000000000000000000000000000004036c1ecb31a5d3600000000000000000000000069abb6043bbea2467f41ccd0144d1b3b4ecd20f40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: its commit store is 0x9f592c28
  for:
  - what
  - evidence-1
- id: rmn-proxy
  call: '0x43f47a434dadd5a122c42e49378365cca949fa54'
  fn: getRmnProxy()(address)
  is: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  says: the pool reads its curse state from the RMN proxy at 0x411de17f
  for:
  - what
- id: uncursed
  call: '0x411de17f12d1a34ecc7f45f49844626267c75e81'
  fn: isCursed(bytes16)(bool)
  args:
  - '0x00000000000000004036c1ecb31a5d36'
  is: false
  says: the RMN does not curse the lane, so a release can run at block
  for:
  - what
- id: recover
  source: '0x9f592c28590595f3f78a8881e8dbb9984ed705cd'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: the commit store accepts roots on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x43f47a434dadd5a122c42e49378365cca949fa54'
  fn: owner()(address)
  is: '0xd4d23209aae8630bf386b7393763a5b7865e57cb'
  says: the pool's owner, who can set its router, is 0xd4d23209
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for savETH
  for:
  - project
- id: limit
  call: '0x43f47a434dadd5a122c42e49378365cca949fa54'
  data: '0xaf58d59f0000000000000000000000000000000000000000000000004036c1ecb31a5d36'
  is: '0x0000000000000000000000000000000000000000000000888752a9ec484dd000000000000000000000000000000000000000000000000000000000006b18cd6b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000888752a9ec484dd00000000000000000000000000000000000000000000000000000678f39c5892077'
  says: "its inbound limit for that chain lets out 2,519 savETH now and refills 2,519 a day"
  for:
  - what
  - notes
- id: pays
  call: '0x43f47a434dadd5a122c42e49378365cca949fa54'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000004036c1ecb31a5d36000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000005c45728fc27d8401fd000000000000000000000000da06ee2dacf9245aa80072a4407debdea0d7e3410000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000010cbdedfd636c777977d621d344791a288528ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x418dcbcf229897d0ccf1b8b464db06c23879fbb4'
  is: '0x00000000000000000000000000000000000000000000005c45728fc27d8401fd'
  says: "on the off-ramp's word the pool pays 1,702 savETH to an account the message names"
  for:
  - what
  - notes
- id: type
  call: '0x43f47a434dadd5a122c42e49378365cca949fa54'
  fn: typeAndVersion()(string)
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
  for:
  - name
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000043f47a434dadd5a122c42e49378365cca949fa5400000000000000000000000000000000000000000000000000000000000002ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003230000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000077f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008510000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000094500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001b8800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002dc70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000301c0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x747e8b4427c11f7435098ba59e54aa14e0f1a9c583805362150e69d22893a3ce"
  says: "this contract's code, its 8 immutable words zeroed, hashes to this"
  for: [evidence-1, evidence-2, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000ede803b34b30c8de6a128de57b855263cd8c55bc00000000000000000000000000000000000000000000000000000000000002ce000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003230000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000077f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008510000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000094500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001b8800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002dc70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000301c0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x747e8b4427c11f7435098ba59e54aa14e0f1a9c583805362150e69d22893a3ce"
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
  claims: "da721b0e5502c0351ee299bc0d772c6d35256ff8d49a0a279923a1ca8709cf99"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lane limits match: 3 lanes 2,518.5 savETH, above the 1,702.1 held; owner a plain account 0xd4d23209 (nonce 240); setRouter is owner-only (node); MEDIUM holds"
  claims: "3e2bd63db7ccee3f5daef87007205c8b838801ef5d6b4c22fa463922d2b99075"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseOrMint pays an off-ramp the router lists (lines 1354, 2476); off-ramp 0x418dcbcf runs only roots CommitStore 0x9f592c28 accepts on f+1 ECDSA signatures (OCR2Base.sol:228, 256)"
  claims: "555ecdb29cf3bd82ad8253d67ca7a3dd3ea2ab4883a8e4317caff093621e7901"
related:
- commitstore-9f592c28-rotate-signer-before-migrating
---

## What happens

This pool holds the savETH CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. One such message can take all of it: the widest limit is above what the pool holds.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xede803b34b30c8de6a128de57b855263cd8c55bc#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x418dcbcf229897d0ccf1b8b464db06c23879fbb4#code), whose [commit store](https://etherscan.io/address/0x9f592c28590595f3f78a8881e8dbb9984ed705cd#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0xede803b34b30c8de6a128de57b855263cd8c55bc#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0xd4d23209aae8630bf386b7393763a5b7865e57cb#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0x418dcbcf (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0x9f592c28 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- Etherscan shows source for 0x43f47a434dadd5a122c42e49378365cca949fa54 only as a Similar Match of 0xede803b34b30c8de6a128de57b855263cd8c55bc (LockReleaseTokenPool), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- eth_getCode at block 26,590,000: 18,717 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0xd4d23209aae8630bf386b7393763a5b7865e57cb
- Sourcify/Blockscout for 0x43f47a434dadd5a122c42e49378365cca949fa54: no verified source of its own today; Etherscan shows a Similar Match, whose code the source checks read
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The header's $0 counts priced tokens only: the pool holds 1,702 savETH (the balance check), which tools/tokens.json does not price.
- No card or review row on this address before.
- Inbound limits by source chain (most at once, a day), read at the block on the 3 the router lists an off-ramp for: 2,519, 2,519 (on 3 chains). The pool holds 1,702 savETH; the release on the widest lane, 4627098889531055414, was simulated.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
