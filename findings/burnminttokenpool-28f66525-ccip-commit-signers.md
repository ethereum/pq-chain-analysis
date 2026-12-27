---
id: burnminttokenpool-28f66525-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint Auxite Reserve on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x28f66525fd610450f0ae3471d69032cd9e1f39fa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xedc9163c5f8a2a76bd1cdda6baa4eb576b481070"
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
- id: "payout"
  source: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  file: "@chainlink/contracts-ccip/contracts/pools/BurnMintTokenPoolAbstract.sol"
  line: 13
  has: "IBurnMintERC20(address(i_token)).mint(receiver, amount);"
  says: "a delivered message mints the tokens to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  file: "@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  line: 243
  has: "_validateReleaseOrMint(releaseOrMintIn, localAmount);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  file: "@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  line: 301
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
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
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  fn: "getToken()(address)"
  is: "0xc06c83a835247b18ef8fda4c7d1a101ea72048c1"
  says: "the token of the pool is 0xc06c83a8"
  for: [what, whose, notes]
- id: "name"
  call: "0xc06c83a835247b18ef8fda4c7d1a101ea72048c1"
  fn: "name()(string)"
  is: "Auxite Reserve"
  says: "that token calls itself Auxite Reserve"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xc06c83a835247b18ef8fda4c7d1a101ea72048c1"]
  is: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x000000000000000000000000000000000000000000000077432217e683600000000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000077432217e683600000000000000000000000000000000000000000000000000000005a766e0e561a13"
  says: "its limit for that chain lets out 2,200 AUXR now and refills 2,200 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000077432217e683600000000000000000000000000000c06c83a835247b18ef8fda4c7d1a101ea72048c10000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a046d4d464e9e95e571eaba5602bbc8f267f464900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  is: "0x000000000000000000000000000000000000000000000077432217e683600000"
  says: "on the word of the off-ramp the pool mints 2,200 AUXR to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000077432217e683600000000000000000000000000000c06c83a835247b18ef8fda4c7d1a101ea72048c10000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a046d4d464e9e95e571eaba5602bbc8f267f464900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  fn: "owner()(address)"
  is: "0xedc9163c5f8a2a76bd1cdda6baa4eb576b481070"
  says: "the owner of the pool is 0xedc9163c"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0xedc9163c5f8a2a76bd1cdda6baa4eb576b481070"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that acts on 2 signatures"
  for: [evidence-3, notes]
- id: "setrouter-src"
  source: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  file: "@chainlink/contracts-ccip/contracts/pools/TokenPool.sol"
  lines: [178, 180]
  has: ") public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "setrouter"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xedc9163c5f8a2a76bd1cdda6baa4eb576b481070"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  from: "0x0000000000000000000000000000000000000001"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xedc9163c5f8a2a76bd1cdda6baa4eb576b481070"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0x28f66525fd610450f0ae3471d69032cd9e1f39fa"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "safe-owners"
  call: "0xedc9163c5f8a2a76bd1cdda6baa4eb576b481070"
  fn: "getOwners()(address[])"
  is: ["0x45a1a0e5694d7535836288b416d416c79b57064a", "0xf6fd0b49948ec2294b144f056c024fce7aa88cdf", "0x7227130eaaad17a35300a90631984676d303f5a0"]
  says: "the owner Safe has 3 owners and acts on 2 signatures"
  for: [evidence-3, notes]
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2af17-9d1c-75ac-b50d-be078971e58d, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 2-of-3 Safe owner, mint 2,200 AUXR from the 6-of-16 ECDSA off-ramp, router and rate-limit setter calls, owner counts, value $0 and checks re-read; code verified."
  claims: "ab9ff6f419c49a89a300ae923662e6af5d04cd66ed1ef6f3ea517e720a76ca92"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints Auxite Reserve on Ethereum when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints tokens to itself. The limit lets out 2,200 at once and 2,200 more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x28f66525fd610450f0ae3471d69032cd9e1f39fa#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- One message mints its receiver up to 2,200 [AUXR](https://etherscan.io/token/0xc06c83a835247b18ef8fda4c7d1a101ea72048c1): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0xedc9163c5f8a2a76bd1cdda6baa4eb576b481070), a Safe that acts on 2 of 3 signatures, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The mint was simulated from that off-ramp for 2,200 AUXR; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 13,813 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xedc9163c5f8a2a76bd1cdda6baa4eb576b481070
- Etherscan for 0x28f66525fd610450f0ae3471d69032cd9e1f39fa: verified, name BurnMintTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 2,200, 2,200.
- Who sets the limits: the owner.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
