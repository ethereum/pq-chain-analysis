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
  name: "LockReleaseTokenPool"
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
- id: limit
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
  data: '0xaf58d59f00000000000000000000000000000000000000000000000001bab8fb6197c9e7'
  is: '0x00000000000000000000000000000000000000000001a784379d99db40000000000000000000000000000000000000000000000000000000000000006b18cd6b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000001a784379d99db40000000000000000000000000000000000000000000000000000001413ebe18ba7c962f'
  says: "its inbound limit for that chain lets out 2,000,000 apyUSD now and refills 2,000,000 a day"
  for:
  - what
  - notes
- id: ramp-widest
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args: 
  - '124615329519749607'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: "the router lists off-ramp 0x26d3681d for that chain, 124615329519749607"
  for:
  - what
  - notes
- id: pays
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
  data: '0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000001bab8fb6197c9e7000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000001a784379d99db4000000000000000000000000000000038eeb52f0771140d10c4e9a9a72349a329fe8a6a0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020efbaede44d5c399bd504057723ca4cadc96b39961258a7504cc494c6266304bf00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: '0x00000000000000000000000000000000000000000001a784379d99db40000000'
  says: "on the off-ramp's word the pool pays 2,000,000 apyUSD to an account the message names"
  for:
  - what
  - notes
- id: type
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
  fn: typeAndVersion()(string)
  is: "LockReleaseTokenPool 1.6.1"
  says: "the contract calls itself LockReleaseTokenPool 1.6.1"
  for:
  - name
  - notes
- id: safe-threshold
  call: '0xf9862efc1704ac05e687f66e5cd8c130e5663ce2'
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe acts on 4 signatures
  for:
  - notes
  - action
- id: safe-owners
  call: '0xf9862efc1704ac05e687f66e5cd8c130e5663ce2'
  fn: getOwners()(address[])
  is:
  - '0x6c927e5b7b895e7f41fbe8b35328ad2d5e324e79'
  - '0xb51f89dea7df709cebb4809b40c6431361e61d0d'
  - '0x5db416bcfc1a8b5b921f55c1e078d1f39194e99f'
  - '0xd6bb3f9718d4f30ed2851c713275def7529d1411'
  - '0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e'
  - '0xb98cd8c868cf00cea934977dbe4ac090e808fb87'
  - '0xd66a0fc924fab7476d35afe5941856ef76ba0839'
  says: the Safe has 7 owners, listed here
  for:
  - notes
  - action
- id: safe-no-guard
  storage: '0xf9862efc1704ac05e687f66e5cd8c130e5663ce2'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no transaction guard set
  for:
  - notes
- id: own-sets-router
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
  fn: setRouter(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xf9862efc1704ac05e687f66e5cd8c130e5663ce2'
  is: []
  says: the owner can point the pool at another router by a direct call
  for:
  - notes
  - action
- id: own-router-stranger
  call: '0x0f1bac2ea0311130da778c1ca287204338739f73'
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
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-side backed: Safe 4 of 7 (owners listed, no guard); owner's setRouter works, stranger refused; widest lane 2M + 2M/day and $7,805,147 reproduce; MEDIUM holds"
  claims: "8ddf03be5e470a0144ae71c1db837bb2ed580ec5990a75e6c66e8e4fd504d75d"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on name and code; Etherscan's page shows a Similar Match, which settles code: bytecode."
  claims: "8d137714b5595b81c2468db095ef1f7e98cb73b2e49c8dc10c535ceb5c70d7aa"
related: [commitstore-9b9ec8e2-rotate-signer-before-migrating, safe-f9862efc-admin-owner-keys]
---

## What happens

This pool holds the apyUSD CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. The widest limit lets out 2 million at once and 2 million more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12#code), whose [commit store](https://etherscan.io/address/0x9b9ec8e26955c034828bbd78e22ab258d983dcdb#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0xf9862efc1704ac05e687f66e5cd8c130e5663ce2#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0x66d84fed (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0x9b9ec8e2 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- Etherscan shows source for 0x0f1bac2ea0311130da778c1ca287204338739f73 only as a Similar Match of 0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5 (LockReleaseTokenPool), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
- eth_getCode at block 26,590,000: 15,453 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0xf9862efc1704ac05e687f66e5cd8c130e5663ce2
- Sourcify/Blockscout for 0x0f1bac2ea0311130da778c1ca287204338739f73: no verified source of its own today; Etherscan shows a Similar Match, whose code the source checks read
- value at block 26,590,000: 0.00 ETH + 1 priced token = $7,805,147
- The pool holds 5,935,349 apyUSD (the balance check), priced by tools/tokens.json's apyUSD entry (#2076).
- No card or review row on this address before.
- Inbound limits by source chain (most at once, a day), read at the block on the 4 the router lists an off-ramp for: 1,600,000, 1,600,000 (on 2 chains); 2,000,000, 2,000,000; 100,000, 100,000. The pool holds 5,935,349 apyUSD; the release on the widest lane, 124615329519749607, was simulated.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-12: value re-run at the block with tokens.json's apyUSD entry (#2076): $7,805,147, was 0.
- 2026-12-26: every lane's inbound limit read and the widest release simulated; the card now says how fast the tokens can go.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
