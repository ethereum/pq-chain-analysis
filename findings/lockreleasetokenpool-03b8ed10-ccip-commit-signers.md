---
id: lockreleasetokenpool-03b8ed10-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release any Staked USDx this pool locks"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release any tokens it locks; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x03b8ed10bcadf920ae52569bb99762d23b03da40#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2519892273dcded24e7397fe5fdf91a47bcbaf26"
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
  call: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  data: "0x7437ff9f"
  is: "0x00000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000002519892273dcded24e7397fe5fdf91a47bcbaf260000000000000000000000000000000000000000000000000000000000000000"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["3016212468291539606", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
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
  call: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  fn: "getToken()(address)"
  is: "0x0eebbcdcf755be7302e9e83fd79a2c0269f762ca"
  says: "the token of the pool is 0x0eebbcdc"
  for: [what, whose, notes]
- id: "name"
  call: "0x0eebbcdcf755be7302e9e83fd79a2c0269f762ca"
  fn: "name()(string)"
  is: "Staked USDx"
  says: "that token calls itself Staked USDx"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x0eebbcdcf755be7302e9e83fd79a2c0269f762ca"]
  is: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "held"
  call: "0x0eebbcdcf755be7302e9e83fd79a2c0269f762ca"
  fn: "balanceOf(address)(uint256)"
  args: ["0x03b8ed10bcadf920ae52569bb99762d23b03da40"]
  is: 0
  says: "the pool holds 0 sUSDx"
  for: [what, evidence-2, whose, justification, notes]
- id: "limit"
  call: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  data: "0x2422ac4500000000000000000000000000000000000000000000000029dbbd42639f12960000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000003635c9adc5dea0000000000000000000000000000000000000000000000000000000291e8f1dca0bda0000000000000000000000000000000000000000000000410d586a20a4c00000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000410d586a20a4c00000000000000000000000000000000000000000000000000000003157def08c0e38"
  says: "its limit for that chain lets out 1,200 sUSDx now and refills 1,200 a day"
  for: [what, evidence-2, notes]
- id: "refused"
  call: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000029dbbd42639f129600000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000eebbcdcf755be7302e9e83fd79a2c0269f762ca0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000006c7a56c44c8f7cb27a83c3a35cd78a7ecc10a55200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  reverts_with: "0x4093ff100000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000"
  says: "called by the off-ramp, the release is refused: the pool holds none of the token"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000029dbbd42639f129600000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000eebbcdcf755be7302e9e83fd79a2c0269f762ca0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000006c7a56c44c8f7cb27a83c3a35cd78a7ecc10a55200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  fn: "owner()(address)"
  is: "0x2519892273dcded24e7397fe5fdf91a47bcbaf26"
  says: "the owner of the pool is 0x25198922"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0x2519892273dcded24e7397fe5fdf91a47bcbaf26"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "the owner is a Safe that acts on 1 signature"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  data: "0xae39a257000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x2519892273dcded24e7397fe5fdf91a47bcbaf26"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "version"
  call: "0x03b8ed10bcadf920ae52569bb99762d23b03da40"
  fn: "typeAndVersion()(string)"
  is: "LockReleaseTokenPool 2.0.0"
  says: "the contract calls itself LockReleaseTokenPool 2.0.0"
  for: [name, notes]
- id: "safe-owners"
  call: "0x2519892273dcded24e7397fe5fdf91a47bcbaf26"
  fn: "getOwners()(address[])"
  is: ["0xab65a42fe74f005efac7b95581d0ab7cf4efc4d0"]
  says: "the owner Safe has 1 owner and acts on 1 signature"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2b33b-fa0f-725a-a1b0-d8c5caee876f, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: pool holds 0 sUSDx and the off-ramp's 1-token release reverts with (1e18, 0); owner is a 1-of-1 Safe that can setRouter; behaviour from calls."
  claims: "1cbf150e9cd95e649be3bd447569f9b68df71a25003a62bbf5b5bff5a366c312"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool releases Staked USDx on Ethereum when a CCIP off-ramp delivers a message; it holds none at the block. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and takes whatever users lock here next.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x03b8ed10bcadf920ae52569bb99762d23b03da40#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- The [pool](https://etherscan.io/address/0x03b8ed10bcadf920ae52569bb99762d23b03da40) holds no sUSDx at the block. A forged message for 1 sUSDx, simulated from that off-ramp, fails for lack of balance.
- The pool's [owner](https://etherscan.io/address/0x2519892273dcded24e7397fe5fdf91a47bcbaf26), a Safe that acts on 1 of 1 signatures, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It would then pay the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The release was simulated from that off-ramp and refused, because the pool holds none of the token; every other account is refused too.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 19,760 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x2519892273dcded24e7397fe5fdf91a47bcbaf26
- Sourcify and Etherscan for 0x03b8ed10bcadf920ae52569bb99762d23b03da40: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 1,200, 1,200.
- Who sets the limits: the owner.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the router, limits and owner were first read by a second script, which also sent a forged message through the off-ramp.
