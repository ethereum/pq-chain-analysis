---
id: burnmintwithexternalmintertokenpool-36179b34-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint USDx on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x36179b3478a74bab95af394a43092c8819008d2b"
  name: "BurnMintWithExternalMinterTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x36179b3478a74bab95af394a43092c8819008d2b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdeb538917b1c1ae6b81550a6c42a66d818cc6d6d"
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
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  data: "0x7437ff9f"
  is: "0x00000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000deb538917b1c1ae6b81550a6c42a66d818cc6d6d0000000000000000000000000000000000000000000000000000000000000000"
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
- id: "membership"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 321
  has: "if (oracle.role != Role.Signer) revert UnauthorizedSigner();"
  says: "each recovered signer must hold the Signer role"
  for: [what, evidence-1, notes]
- id: "transmitter"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 275
  has: "transmitter.role == Role.Transmitter"
  says: "only a configured transmitter may send a report"
  for: [what, evidence-1, notes]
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
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  fn: "getToken()(address)"
  is: "0xa1fa7777974312f7d801a8880714a218f76233f8"
  says: "the token of the pool is 0xa1fa7777"
  for: [what, whose, notes]
- id: "symbol"
  call: "0xa1fa7777974312f7d801a8880714a218f76233f8"
  fn: "symbol()(string)"
  is: "USDx"
  says: "its symbol is USDx"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xa1fa7777974312f7d801a8880714a218f76233f8"]
  is: "0x36179b3478a74bab95af394a43092c8819008d2b"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  data: "0x2422ac4500000000000000000000000000000000000000000000000029dbbd42639f12960000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000003ba1910bf341b00000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000003ba1910bf341b00000000000000000000000000000000000000000000000000000002d3b37072b0d090000000000000000000000000000000000000000000000410d586a20a4c00000000000000000000000000000000000000000000000000000000000006b2d04d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000410d586a20a4c00000000000000000000000000000000000000000000000000000003157def08c0e38"
  says: "its limit for that chain lets out 1,200 USDx now and refills 1,200 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000029dbbd42639f1296000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000c7d755a9b6965f4000000000000000000000000a1fa7777974312f7d801a8880714a218f76233f80000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000029662e238cd29de1e59d0b1513ee538acac1616300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  is: "0x0000000000000000000000000000000000000000000000000c7d755a9b6965f4"
  says: "on the word of the off-ramp the pool mints 0.9000045 USDx to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000029dbbd42639f1296000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000c7d755a9b6965f4000000000000000000000000a1fa7777974312f7d801a8880714a218f76233f80000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000029662e238cd29de1e59d0b1513ee538acac1616300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  fn: "owner()(address)"
  is: "0xdeb538917b1c1ae6b81550a6c42a66d818cc6d6d"
  says: "the owner of the pool is 0xdeb53891"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0xdeb538917b1c1ae6b81550a6c42a66d818cc6d6d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that acts on 3 signatures"
  for: [evidence-3, notes]
- id: "safe-owners"
  call: "0xdeb538917b1c1ae6b81550a6c42a66d818cc6d6d"
  fn: "getOwners()(address[])"
  is: ["0x18417ee98f4b46c15e324ba1e0a4f2cb9fad0013", "0xae89fd944a412a3e1f6a8dec586f9a040e8d69a3", "0x79170f93ca5d2d3cb56c3cdff84015960259c41a", "0x5cf29d864b929f4388ae1bdef5aef0e10c0c639e", "0xf43778acc624f04bbb3499f13694e9d1b728ac57", "0x73a50922f75a2e4a7cdb949489738f23251b7fb7"]
  says: "the owner Safe has six owners and acts on three signatures"
  for: [evidence-3, notes]
- id: "limitadmin"
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  fn: "getDynamicConfig()(address,address,address)"
  is: ["0x80226fc0ee2b096224eeac085bb9a8cba1146f7d", "0xdeb538917b1c1ae6b81550a6c42a66d818cc6d6d", "0x0000000000000000000000000000000000000000"]
  says: "the rate limit admin is the owner Safe"
  for: [notes]
- id: "minter"
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  fn: "getMinter()(address)"
  is: "0x694586b6ecc7d629be1370e6fa71243f5157d8e7"
  says: "the pool mints through the external minter 0x694586b6"
  for: [notes]
- id: "outstanding"
  call: "0x694586b6ecc7d629be1370e6fa71243f5157d8e7"
  fn: "outstanding()(uint256)"
  is: 900004583643614523
  says: "the minter lets one mint up to 0.9000046 USDx at the block"
  for: [notes]
- id: "mintcap"
  call: "0x694586b6ecc7d629be1370e6fa71243f5157d8e7"
  data: "0x40c10f19000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000c7d7566804d0d3c"
  from: "0x36179b3478a74bab95af394a43092c8819008d2b"
  reverts_with: "0x32719616"
  says: "a mint above that room is refused"
  for: [notes]
- id: "setrouter"
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  data: "0xae39a257000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xdeb538917b1c1ae6b81550a6c42a66d818cc6d6d"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "version"
  call: "0x36179b3478a74bab95af394a43092c8819008d2b"
  fn: "typeAndVersion()(string)"
  is: "BurnMintWithExternalMinterTokenPool 2.0.0"
  says: "the contract calls itself BurnMintWithExternalMinterTokenPool 2.0.0"
  for: [name, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2af17-9d1c-75ac-b50d-be078971e58d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3-of-6 Safe, 0.9000045 USDx mint through the capped minter from the 6-of-16 ECDSA off-ramp."
  claims: "3e92205ab36c09eb0ca7b1a16ac5b3fa3b26a2cc037d4675abc82715bc2c6a99"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints USDx on Ethereum when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints tokens to itself. One message mints up to 0.9000045; the cap of its minter had no more room at the block.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x36179b3478a74bab95af394a43092c8819008d2b#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- One message mints its receiver up to 0.9000045 [USDx](https://etherscan.io/token/0xa1fa7777974312f7d801a8880714a218f76233f8): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0xdeb538917b1c1ae6b81550a6c42a66d818cc6d6d), a Safe that acts on 3 of 6 signatures, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The mint was simulated from that off-ramp for 0.9000045 USDx; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 20,059 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xdeb538917b1c1ae6b81550a6c42a66d818cc6d6d
- Sourcify, Etherscan and Routescan for 0x36179b3478a74bab95af394a43092c8819008d2b: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 1,200, 1,200.
- Who sets the limits: the owner. The token is minted through the external minter 0x694586b6, whose outstanding cap lets one mint at most 0.9000046 USDx at the block; the cap can change.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
- 2026-12-25: read in full by hand: who can change the router and the limits was traced on chain, and the text corrected.
