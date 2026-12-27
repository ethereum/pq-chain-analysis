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
evidence_level: bytecode
checks:
- id: release
  source: "0x0beb0e87661a15ceea56d8b7ed99e583459f48ba"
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
  source: "0x0beb0e87661a15ceea56d8b7ed99e583459f48ba"
  file: src/v0.8/ccip/pools/LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: "0x0beb0e87661a15ceea56d8b7ed99e583459f48ba"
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
- id: avo-required
  call: '0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e'
  fn: requiredSigners()(uint256)
  is: 6
  says: the wallet needs 6 signatures to act
  for:
  - notes
  - action
- id: avo-count
  call: '0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e'
  fn: signersCount()(uint256)
  is: 12
  says: the wallet has 12 signers
  for:
  - notes
  - action
- id: avo-signers
  call: '0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e'
  fn: signers()(address[])
  is:
  - '0x1d895e5cf6e5288c9a56face942e016696fb0c90'
  - '0x2f1584337426e699f449fe4e582816f610a3249f'
  - '0x33581f263ddd51035ab61da3b9fbc9563d5f839a'
  - '0x45769071b5832b09cd429d0c3fa6d976cf3ff55f'
  - '0x4604e3bfbaccb317a6ffede8bf24105f476a7329'
  - '0x5612c18e33ff219f29d463d39bb7e68731638fac'
  - '0x88bb9b99084dcf809c4e423b90b2dd402f04c826'
  - '0xa32e5237e32b17e6a374dbc4c062eeeb21d69506'
  - '0xa7615cd307f323172331865181dc8b80a2834324'
  - '0xc0c72156c4007b727d1ca4a583d06a2ff9e554f3'
  - '0xc7810aa3b0c6a2778eecc114b93d59b2e9da9e05'
  - '0xd33d3fce969f0470c723e45a3e5b34ce2ed78db7'
  says: its twelve signers, listed here
  for:
  - notes
  - action
- id: avo-impl
  storage: '0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e'
  slot: '0x0'
  is: '0x0001000000000000000000f6ea4ebf3ec9f3be577a04b02782d8683b2304b614'
  says: slot 0 of the wallet proxy holds its implementation 0xea4ebf3e
  for:
  - notes
- id: avo-cast
  bytecode: '0xea4ebf3ec9f3be577a04b02782d8683b2304b614'
  has: 9428ae4e
  says: the implementation has cast(), by which the signers send calls
  for:
  - notes
  - action
- id: own-sets-router
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
  fn: setRouter(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e'
  is: []
  says: the owner can point the pool at another router by a direct call
  for:
  - notes
  - action
- id: own-router-stranger
  call: '0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c'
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
  data: "0x000000000000000000000000639f35c5e212d61fe14bd5cd8b66aae4df11a50c00000000000000000000000000000000000000000000000000000000000002e90000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000033e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000007ad0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000087f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000097300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001d1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f4f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000033460000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5fc7fd9b995f0d966ae3abfd8e73321c58c8c0fcbd6ade8a136ceba97037280c"
  says: "this contract's code, its 8 immutable words zeroed, hashes to this"
  for: [evidence-1, evidence-2, justification, what, whose]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x0000000000000000000000000beb0e87661a15ceea56d8b7ed99e583459f48ba00000000000000000000000000000000000000000000000000000000000002e90000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000033e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000007ad0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000087f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000097300000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001d1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f4f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000033460000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x5fc7fd9b995f0d966ae3abfd8e73321c58c8c0fcbd6ade8a136ceba97037280c"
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
  claims: "8851ec400b419e3741baa6f90462fa5094b1439992c1ddbee8e3fc91c2768e6a"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-side backed: Avocado wallet, 6 of 12 signers listed, cast() in its code; owner's setRouter works, stranger refused; widest lane 2M + 2M/day matches; MEDIUM holds"
  claims: "12afc6806d6c058515b228b7762bdb79eea41972005c4ecb47d5a68c3206738a"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on name and code; Etherscan's page shows a Similar Match, which settles code: bytecode."
  claims: "33a4fc6ab1cfc9a3ad18d2f190be7fabb2a8b417918f7ecd0c6453ea9c1fa0d0"
related:
- commitstore-f7b343a1-rotate-signer-before-migrating
---

## What happens

This pool holds the FLUID CCIP users send from Ethereum and pays it out when an off-ramp its router lists delivers a message. Such messages rest on ECDSA signatures a quantum attacker can forge. The widest limit lets out 2 million at once and 2 million more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x0beb0e87661a15ceea56d8b7ed99e583459f48ba#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0xdf615ef8d4c64d0ed8fd7824bbed2f6a10245ac9#code), whose [commit store](https://etherscan.io/address/0xf7b343a17445f175f2dd9f5cb29baf0a8de75ed3#code) checks signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x0beb0e87661a15ceea56d8b7ed99e583459f48ba#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain, the risk proxy must not curse it, and the inbound rate limit must allow the amount; it then pays the receiver. Off-ramp 0xdf615ef8 (EVM2EVMOffRamp 1.5.0) executes a message only under a root that CommitStore 0xf7b343a1 holds; that store accepts a root on f+1 ECDSA signatures of its signers. Rated MEDIUM like the LINK pool on the same router: a fix needs new commit verification and a router or pool change.

### Checks

- Etherscan shows source for 0x639f35c5e212d61fe14bd5cd8b66aae4df11a50c only as a Similar Match of 0x0beb0e87661a15ceea56d8b7ed99e583459f48ba (LockReleaseTokenPool), which is verified. The two codes are the same but for immutable words (`same-code`, `same-code-twin`), so the source lines are read there.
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
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
