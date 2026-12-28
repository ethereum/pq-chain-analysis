---
id: lockreleasetokenpool-efc9effe-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release any Yuzu Cash this pool locks"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release any tokens it locks; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xefc9effeccd60326c63ea2f0c1deed5861661904#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4ea00dc0c2b3933b9b41c6cc372832fe844a89ae"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the pool at a router whose off-ramps check post-quantum signatures, once one exists; until then keep its limits low."
evidence_level: executed
checks:
- id: "router"
  call: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["8481857512324358265", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
  is: true
  says: "the router lists off-ramp 0x26d3681d for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 318
  has: "address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "that off-ramp recovers each commit signature with ECDSA"
  for: [what, evidence-1, notes, justification]
- id: "quorum"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 288
  has: "if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();"
  says: "a report carries exactly F+1 signatures; the next read gives F = 5"
  for: [what, evidence-1, notes]
- id: "config"
  call: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  data: "0xc673e5840000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000a4629e22851b5fc99f512c204ca08926586e4596b20309d2044cc6caab70b00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008c8167acfa0dc624e88054f5f4f92853ff0300cb000000000000000000000000d33e2ea7f20e734617db6261105fb392dfe5e3ef0000000000000000000000008c027d245d800f9887adb0a0bf23fb0816fc3d83000000000000000000000000376038c76d067eae5cefa1042dd7fd382f9ebc61000000000000000000000000d7956c40e387ea45a0b28df568353436e869b4a7000000000000000000000000c3cfa4ff2a4b4fe39cf7ffdcdd44584ce57d244b0000000000000000000000000fab8d0907d1349bb9e21af4c42bdfb52ca03ce00000000000000000000000002d2251fac6871df405450337e327683822bafc5200000000000000000000000021e0fd5bc82a8760abfb9faa3ceedc5e7a77b6bf0000000000000000000000007502128af7a58e9906696ea6b60434f75d0026e00000000000000000000000000de127a00242d8b7b477df58656ffbb12783546800000000000000000000000064ef6a50875b1d9824e8e51ec1cad93c559e8e260000000000000000000000001e78d24845a94dd27cc2c746fc920a3958eca29f0000000000000000000000006ec3b0c8604043f78f8fc425a5ca47fcf4b3404d000000000000000000000000a761c71063cbdd6bce3d83b6da19bbac10aa23f7000000000000000000000000c4940a913488e924820a66dabcd0cf33830b8c1d0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ccad6836e9e3c05f737573c4a4ca8b311a684df2000000000000000000000000be004180112433deb2f9ccb3ed17920bd13ca2ba000000000000000000000000802d353c5d8b1865f73f6669e48e7c4b752853eb000000000000000000000000ceeb4c3b08a10b4ee3dbb83996c14454d425e37f00000000000000000000000019d5d543878ce0163874faf3b5a8f8aa12bea03e00000000000000000000000069a0720c66a1f9c8893b9982ba1578ddf6137546000000000000000000000000564a5b77edc6e66b32f108b9b8df63a4e6b7ab440000000000000000000000006b0f53dadc2ce610b963788f8014ffed1b818fb4000000000000000000000000796dbe6593e339d76ad5d59ad5845951560718490000000000000000000000006d955d32713abaa10c34f27d9f5608bb737119840000000000000000000000000ee05ab47c2d68dbc821d205d876955b2289d9fb0000000000000000000000007ca4321170ede03dacf21cd2d57945226c93839a0000000000000000000000002ed0c5eedc30985feecbaa446fbc80e34742d217000000000000000000000000b0a0a0d9f00813c5e1ccd5f677263c0bc156093f00000000000000000000000066ed924143d3a20382cd70bf73813070fffe7d8c0000000000000000000000001374fe931e49b15e397a15244eb2d3dc86219bd1"
  says: "the commit plugin: F = 5, 16 signers, 16 accounts that may send reports"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  fn: "getToken()(address)"
  is: "0x224e90591a2d63fb66e677d0561ea4a6ad1f098d"
  says: "the token of the pool is 0x224e9059"
  for: [what, whose, notes]
- id: "name"
  call: "0x224e90591a2d63fb66e677d0561ea4a6ad1f098d"
  fn: "name()(string)"
  is: "Yuzu Cash"
  says: "that token calls itself Yuzu Cash"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x224e90591a2d63fb66e677d0561ea4a6ad1f098d"]
  is: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "held"
  call: "0x224e90591a2d63fb66e677d0561ea4a6ad1f098d"
  fn: "balanceOf(address)(uint256)"
  args: ["0xefc9effeccd60326c63ea2f0c1deed5861661904"]
  is: 0
  says: "the pool holds 0 yzCash"
  for: [what, evidence-2, whose, justification, notes]
- id: "limit"
  call: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000075b59c77f9926079"
  is: "0x00000000000000000000000000000000000000000002bacd5bc40aa9c6800000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000002bacd5bc40aa9c6800000000000000000000000000000000000000000000000000002120de8d132f88000"
  says: "its limit for that chain lets out 3,300,000 yzCash now and refills 3,300,000 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000075b59c77f992607900000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000224e90591a2d63fb66e677d0561ea4a6ad1f098d0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000bf121da1e6d699626a24c46f2483e383175c842c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "on the word of the off-ramp the pool accepts a release of zero, all it holds"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000075b59c77f992607900000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000224e90591a2d63fb66e677d0561ea4a6ad1f098d0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000bf121da1e6d699626a24c46f2483e383175c842c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  fn: "owner()(address)"
  is: "0x4ea00dc0c2b3933b9b41c6cc372832fe844a89ae"
  says: "the owner of the pool is 0x4ea00dc0"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0x4ea00dc0c2b3933b9b41c6cc372832fe844a89ae"
  is: "empty"
  says: "the owner is a plain account"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x4ea00dc0c2b3933b9b41c6cc372832fe844a89ae"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "version"
  call: "0xefc9effeccd60326c63ea2f0c1deed5861661904"
  fn: "typeAndVersion()(string)"
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
  for: [name, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner 0x4ea00dc0 is one code-less key (nonce 38) that can set the router, strangers refused; pool holds none, off-ramp listed, 6-of-16 ecrecover; limit 3.3M a day: verifier-kind setting, MEDIUM."
  claims: "93e043eaa1d7d4b8281e4302e904a8c785a3705db0b6d92e471478081f66c90d"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool releases Yuzu Cash when a CCIP off-ramp delivers a message; it holds none at the block. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and takes whatever users lock here next.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xefc9effeccd60326c63ea2f0c1deed5861661904#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- The [pool](https://etherscan.io/address/0xefc9effeccd60326c63ea2f0c1deed5861661904) holds no yzCash at the block. A message for zero tokens passes from that off-ramp, so the path is open.
- The pool's [owner](https://etherscan.io/address/0x4ea00dc0c2b3933b9b41c6cc372832fe844a89ae), a plain account, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then pays the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The release was simulated from that off-ramp for zero tokens, as the pool is empty; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix. The owner is one plain account: forging its key also hands over the pool.

### Checks

- eth_getCode at block 26,700,000: 19,030 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x4ea00dc0c2b3933b9b41c6cc372832fe844a89ae
- Sourcify and Etherscan (a Similar Match only) for 0xefc9effeccd60326c63ea2f0c1deed5861661904: not verified; Etherscan shows only a Similar Match of 0xe48d935e6c9e735463cccf29a7f11e32bc09136e, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 3,300,000, 3,300,000.
- Who sets the limits: the owner.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the router, limits and owner were first read by a second script, which also sent a forged message through the off-ramp.
