---
id: burnminttokenpool-ad01b8a9-ccip-commit-signers
format: 2
title: "Forged CCIP signatures could mint Miami Beach Tower once its feed updates"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint to listed accounts once the token's reserve feed is fresh; its owner can change the router."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad01b8a9c7497d7c560a67eef40183064bec3a1f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xed3434017182ae8bfcd33cdbaee593ea1c453a4a"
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
  source: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  file: "lib/ccip/contracts/src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 46
  has: "IBurnMintERC20(address(i_token)).mint(releaseOrMintIn.receiver, localAmount);"
  says: "a delivered message mints the tokens to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  file: "lib/ccip/contracts/src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 39
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  file: "lib/ccip/contracts/src/v0.8/ccip/pools/TokenPool.sol"
  line: 227
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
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
  call: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  fn: "getToken()(address)"
  is: "0xb40195a6ed439ca3ab7f6db6eaff56e7c5d26853"
  says: "the token of the pool is 0xb40195a6"
  for: [what, whose, notes]
- id: "name"
  call: "0xb40195a6ed439ca3ab7f6db6eaff56e7c5d26853"
  fn: "name()(string)"
  is: "Miami Beach Tower"
  says: "that token calls itself Miami Beach Tower"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xb40195a6ed439ca3ab7f6db6eaff56e7c5d26853"]
  is: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "refused"
  call: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000b40195a6ed439ca3ab7f6db6eaff56e7c5d268530000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ad01b8a9c7497d7c560a67eef40183064bec3a1f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  reverts_with: "0xfbdad4f4000000000000000000000000f5bc0a322bb5d56324e1a2b95142596e1382cefe000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000001c61646472657373206973206e6f74206f6e20616c6c6f77206c6973740000000040c10f1900000000000000000000000000000000000000000000000000000000000000000000000000000000ad01b8a9c7497d7c560a67eef40183064bec3a1f000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000"
  says: "called by the off-ramp, a mint to an unlisted receiver is refused by the token's allow-list policy"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee010000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000b40195a6ed439ca3ab7f6db6eaff56e7c5d268530000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ad01b8a9c7497d7c560a67eef40183064bec3a1f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  fn: "owner()(address)"
  is: "0xed3434017182ae8bfcd33cdbaee593ea1c453a4a"
  says: "the owner of the pool is 0xed343401"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0xed3434017182ae8bfcd33cdbaee593ea1c453a4a"
  is: "empty"
  says: "the owner is a plain account"
  for: [evidence-3, notes]
- id: "setrouter"
  source: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  file: "lib/ccip/contracts/src/v0.8/ccip/pools/TokenPool.sol"
  lines: [171, 173]
  has: ") public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "listed"
  call: "0xad01b8a9c7497d7c560a67eef40183064bec3a1f"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000ed3434017182ae8bfcd33cdbaee593ea1c453a4a0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000b40195a6ed439ca3ab7f6db6eaff56e7c5d268530000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ad01b8a9c7497d7c560a67eef40183064bec3a1f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  reverts_with: "0xbafd6dca000000000000000000000000000000000000000000000000000000006a5e7bf30000000000000000000000000000000000000000000000000000000000015180"
  says: "the same mint to the owner, a listed account, is refused: the token's reserve data is more than a day old"
  for: [what, evidence-2, justification, notes]
- id: "owner-listed"
  call: "0xf5bc0a322bb5d56324e1a2b95142596e1382cefe"
  fn: "addressAllowed(address)(bool)"
  args: ["0xed3434017182ae8bfcd33cdbaee593ea1c453a4a"]
  is: true
  says: "the token's allow-list policy lists the owner"
  for: [what, evidence-2, notes]
- id: "unlisted"
  call: "0xf5bc0a322bb5d56324e1a2b95142596e1382cefe"
  fn: "addressAllowed(address)(bool)"
  args: ["0x00000000000000000000000000000000c0ffee01"]
  is: false
  says: "it does not list the first receiver"
  for: [evidence-2, notes]
- id: "policy-src"
  source: "0xb40195a6ed439ca3ab7f6db6eaff56e7c5d26853"
  file: "src/RWATokenCCT.sol"
  line: 145
  has: "function mint(address account, uint256 amount) external override onlyMintBurn runPolicy {"
  says: "every mint runs the token's policies first"
  for: [what, notes]
- id: "stale-src"
  source: "0xb40195a6ed439ca3ab7f6db6eaff56e7c5d26853"
  file: "src/RWATokenCCT.sol"
  line: 232
  has: "revert StaleReserveData(updatedAt, maxStaleness);"
  says: "a mint is refused while the reserve feed is older than its limit"
  for: [what, evidence-2, notes]
- id: "reserves-src"
  source: "0xb40195a6ed439ca3ab7f6db6eaff56e7c5d26853"
  file: "src/RWATokenCCT.sol"
  line: 237
  has: "revert InsufficientReserves(newSupply, reserves);"
  says: "and when the new supply would exceed the reserves the feed reports"
  for: [notes]
- id: "feed-setter"
  source: "0xb40195a6ed439ca3ab7f6db6eaff56e7c5d26853"
  file: "src/RWATokenCCT.sol"
  line: 209
  has: "function setReserveFeed(address newFeed) external onlyOwner {"
  says: "the token's owner can replace the feed"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: unlisted receiver refused by AllowPolicy, the listed owner by StaleReserveData (RWATokenCCT.sol:232); pool itself is listed; plain owner can setRouter."
  claims: "8461adc300384f09255648b690af5ddb89a020e861ce25d6d5c98444b0a82675"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints Miami Beach Tower when a CCIP off-ramp delivers a message, but only to accounts on the token's allow list and while its reserve feed is under a day old; at the block it is older. With six forged signer keys and one sender key of Chainlink's, a quantum attacker mints once it is fresh.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xad01b8a9c7497d7c560a67eef40183064bec3a1f#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- A forged message mints nothing at the block: simulated from that off-ramp, [MBT](https://etherscan.io/token/0xb40195a6ed439ca3ab7f6db6eaff56e7c5d26853) refuses a receiver not on its allow list, and for a listed one its reserve data is over a day old.
- The pool's [owner](https://etherscan.io/address/0xed3434017182ae8bfcd33cdbaee593ea1c453a4a), a plain account, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It would then mint the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The mint was simulated from that off-ramp: the token's allow-list policy refuses an unlisted receiver, and for the owner, which it lists, the token refuses because its reserve feed was last updated more than a day before the block. With a fresh feed it mints up to the reserves the feed reports; the token's owner can replace the feed. Every other account is refused too.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix. The owner is one plain account: forging its key also hands over the pool.

### Checks

- eth_getCode at block 26,700,000: 11,965 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xed3434017182ae8bfcd33cdbaee593ea1c453a4a
- Sourcify for 0xad01b8a9c7497d7c560a67eef40183064bec3a1f: verified, name BurnMintTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the router, limits and owner were first read by a second script, which also sent a forged message through the off-ramp.
- 2026-12-26: confirmed; the reason the token refuses the mint corrected (its allow list, then a stale reserve feed), with checks for both.
