---
id: burnminttokenpool-d915adf1-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint syzUSD on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  name: "BurnMintTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xd915adf1b64854dd312550f6831afa151e7b2590#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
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
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["9335212494177455608", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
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
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  fn: "getToken()(address)"
  is: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  says: "the token of the pool is 0x6dff69eb"
  for: [what, whose, notes]
- id: "name"
  call: "0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"
  fn: "name()(string)"
  is: "Staked Yuzu USD"
  says: "that token calls itself Staked Yuzu USD"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12"]
  is: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000818d564daa3c4df8"
  is: "0x00000000000000000000000000000000000000000002bacd5bc40aa9c6800000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000002bacd5bc40aa9c6800000000000000000000000000000000000000000000000000002120de8d132f88000"
  says: "its limit for that chain lets out 3,300,000 syzUSD now and refills 3,300,000 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000818d564daa3c4df8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002bacd5bc40aa9c68000000000000000000000000000006dff69eb720986e98bb3e8b26cb9e02ec1a35d120000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000031672de4726227feb22f2dfbcfa985c71bea86b200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  is: "0x00000000000000000000000000000000000000000002bacd5bc40aa9c6800000"
  says: "on the word of the off-ramp the pool mints 3,300,000 syzUSD to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000818d564daa3c4df8000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000002bacd5bc40aa9c68000000000000000000000000000006dff69eb720986e98bb3e8b26cb9e02ec1a35d120000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000031672de4726227feb22f2dfbcfa985c71bea86b200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  fn: "owner()(address)"
  is: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  says: "the owner of the pool is 0xd2160ad3"
  for: [evidence-3, action, justification, notes]
- id: "delay"
  call: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "the owner is a timelock that waits at least 48 hours"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  fn: "getRateLimitAdmin()(address)"
  is: "0x238faec6db0d168ba1bcf924aa96ff131ea99af2"
  says: "the account that may change the limits besides the owner"
  for: [notes]
- id: "limitkind"
  code: "0x238faec6db0d168ba1bcf924aa96ff131ea99af2"
  is: "empty"
  says: "the limit admin is a plain account"
  for: [notes]
- id: "version"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  fn: "typeAndVersion()(string)"
  is: "BurnMintTokenPool 1.6.1"
  says: "the contract calls itself BurnMintTokenPool 1.6.1"
  for: [name, notes]
- id: "setrouter-stranger"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  from: "0x0000000000000000000000000000000000000001"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000818d564daa3c4df8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-admin"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000818d564daa3c4df8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x238faec6db0d168ba1bcf924aa96ff131ea99af2"
  is: "0x"
  says: "called by the rate limit admin, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0xd915adf1b64854dd312550f6831afa151e7b2590"
  data: "0xcf7401f3000000000000000000000000000000000000000000000000818d564daa3c4df8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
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
- id: tl-order
  call: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  data: "0x01d5062a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa2a9700407934e913c840556b3d29f19cf6f203d"
  is: "0x"
  at: 26738500
  says: "0xa2a97004 can schedule a call in the timelock"
  for: [notes]
- id: tl-run
  call: "0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xa2a9700407934e913c840556b3d29f19cf6f203d"]
  is: true
  at: 26738500
  says: "the same account may run it once the wait is over"
  for: [notes]
- id: tl-keys
  call: "0xa2a9700407934e913c840556b3d29f19cf6f203d"
  fn: "getThreshold()(uint256)"
  is: 4
  at: 26738500
  says: "that account is a Safe that needs four signatures"
  for: [notes]
- id: tl-owners
  call: "0xa2a9700407934e913c840556b3d29f19cf6f203d"
  fn: "getOwners()(address[])"
  is: ["0x1c6acbdc24f88cc538ca9b2a4f872019e8d39f95", "0x87b39bacc760a39822807e358bf21bd5772d7ce2", "0xa92cb0695913b0fac4dc87048f958105d2e2ca7c", "0x1ec4d0023c89c34903026ab8a3056e5b21490483", "0x0939dc5cc492c4ba54ba1fab0ee3b3e1b4adb60f"]
  at: 26738500
  says: "its owners"
  for: [notes]
- id: tl-owner-1
  code: "0x1c6acbdc24f88cc538ca9b2a4f872019e8d39f95"
  is: empty
  at: 26738500
  says: "this owner is a plain key"
  for: [notes]
- id: tl-owner-2
  code: "0x87b39bacc760a39822807e358bf21bd5772d7ce2"
  is: empty
  at: 26738500
  says: "this owner is a plain key"
  for: [notes]
- id: tl-owner-3
  code: "0xa92cb0695913b0fac4dc87048f958105d2e2ca7c"
  is: empty
  at: 26738500
  says: "this owner is a plain key"
  for: [notes]
- id: tl-owner-4
  code: "0x1ec4d0023c89c34903026ab8a3056e5b21490483"
  is: empty
  at: 26738500
  says: "this owner is a plain key"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 48h timelock owner, rate-limit admin 0x238faec6, mint 3,300,000 syzUSD from the 6-of-16 ECDSA off-ramp, router and rate-limit setter calls, owner counts, value $0 and checks re-read; code bytecode."
  claims: "937bd64cc3281b74df164c95bacc317ea4a55b6ec7055d37bf345dcef1c89bc1"
- who: "skylenet:T-01a2c9ee-3c75-7756-ba29-ea5588636223, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: six forged signer keys and one transmitter key mint 3,300,000 syzUSD; timelock 0xd2160ad3 has a 4-of-5 Safe and a two-day wait; the source is only a similar match."
  claims: "ebb87dad36e2504297b63692bf33e736ca3d7d80c3b3c695f4f4e6151f9c425c"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints Staked Yuzu USD on Ethereum when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints tokens to itself. The limit lets out 3,300,000 at once and 3,300,000 more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xd915adf1b64854dd312550f6831afa151e7b2590#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- One message mints its receiver up to 3,300,000 [syzUSD](https://etherscan.io/token/0x6dff69eb720986e98bb3e8b26cb9e02ec1a35d12): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e), a timelock with a delay of 48 hours, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The mint was simulated from that off-ramp for 3,300,000 syzUSD; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 17,334 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xd2160ad387c592010650b3bfe14a5e1a17dc7e5e
- Sourcify and Etherscan (a Similar Match only) for 0xd915adf1b64854dd312550f6831afa151e7b2590: not verified; Etherscan shows only a Similar Match of m_3081915977ef1d27d1353453176801d382ecf845, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 3,300,000, 3,300,000.
- Who sets the limits: the owner, and 0x238faec6 (a plain account).
- No verified source: the behaviour rests on the reads and simulations above.
- Who can use the timelock 0xd2160ad3, at block 26,738,500: four of the five owner keys of Safe 0xa2a97004 order any call, and two days later the same Safe runs the call.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
- 2026-12-31: who can start the timelock, with checks (#209).
