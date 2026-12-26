---
id: lockreleasetokenpool-05eee76f-ccip-commit-signers
format: 2
title: "Forged CCIP signatures could release Staked Dola once a chain opens"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release tokens once a chain is open; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x05eee76f456c51be0459ec1c0a78bf177b2c877c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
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
  source: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  file: "src/FlattenedLockReleaseTokenPool.sol"
  line: 1999
  has: "getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);"
  says: "a delivered message pays the tokens out to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  file: "src/FlattenedLockReleaseTokenPool.sol"
  line: 1992
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  file: "src/FlattenedLockReleaseTokenPool.sol"
  line: 546
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
  is: true
  says: "the router lists off-ramp 0x26d3681d for Base, a chain this pool does not serve"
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
  call: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  fn: "getToken()(address)"
  is: "0xb45ad160634c528cc3d2926d9807104fa3157305"
  says: "the token of the pool is 0xb45ad160"
  for: [what, whose, notes]
- id: "name"
  call: "0xb45ad160634c528cc3d2926d9807104fa3157305"
  fn: "name()(string)"
  is: "Staked Dola"
  says: "that token calls itself Staked Dola"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xb45ad160634c528cc3d2926d9807104fa3157305"]
  is: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "held"
  call: "0xb45ad160634c528cc3d2926d9807104fa3157305"
  fn: "balanceOf(address)(uint256)"
  args: ["0x05eee76f456c51be0459ec1c0a78bf177b2c877c"]
  is: 21234567891234939
  says: "the pool holds 0.02 sDOLA"
  for: [what, evidence-2, whose, justification, notes]
- id: "refused"
  call: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000004b70ba1c1db07b000000000000000000000000b45ad160634c528cc3d2926d9807104fa315730500000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  reverts_with: "0xa9902c7e000000000000000000000000000000000000000000000000dda641cfe44aff82"
  says: "called by the off-ramp, the release is refused: the pool has no source chain it can take messages from"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "chains"
  call: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  fn: "getSupportedChains()(uint64[])"
  is: []
  says: "the source chains the pool lists: none"
  for: [what, evidence-2, notes]
- id: "stranger"
  call: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000004b70ba1c1db07b000000000000000000000000b45ad160634c528cc3d2926d9807104fa315730500000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xa9902c7e000000000000000000000000000000000000000000000000dda641cfe44aff82"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  fn: "owner()(address)"
  is: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  says: "the owner of the pool is 0x926df14a"
  for: [evidence-3, action, justification, notes]
- id: "contract"
  code: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  is: "contract"
  says: "the owner is a contract"
  for: [evidence-3, notes]
- id: "setrouter"
  source: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  file: "src/FlattenedLockReleaseTokenPool.sol"
  lines: [490, 492]
  has: ") public onlyOwner {"
  says: "only the owner can change the router of the pool"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x05eee76f456c51be0459ec1c0a78bf177b2c877c"
  fn: "getRateLimitAdmin()(address)"
  is: "0xe3ed95e130ad9e15643f5a5f232a3dae980784cd"
  says: "the account that may change the limits besides the owner"
  for: [notes]
- id: "limitkind"
  call: "0xe3ed95e130ad9e15643f5a5f232a3dae980784cd"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "the limit admin is a Safe that acts on 1 signature"
  for: [notes]
- id: "tldelay"
  call: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  fn: "delay()(uint256)"
  is: 172800
  says: "the owner timelock waits two days"
  for: [evidence-3, notes]
- id: "tladmin"
  call: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  fn: "admin()(address)"
  is: "0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6"
  says: "its admin is the governance contract 0xbeccb6bb"
  for: [notes]
- id: "limit-owners"
  call: "0xe3ed95e130ad9e15643f5a5f232a3dae980784cd"
  fn: "getOwners()(address[])"
  is: ["0x962228a90eac69238c7d1f216d80037e61ea9255", "0x52f63971afd2a32524c859c29943f9bea38ca907", "0x3fcb35a1cbfb6007f9bc638d388958bc4550cb28", "0x2723723fdd3db8ba2d6f0e1b333e90a7e60a0411"]
  says: "the limit admin Safe has 4 owners"
  for: [notes]
- id: "tl-exec"
  source: "0x926df14a23be491164dcf93f4c468a50ef659d5b"
  file: "contracts/token/Timelock.sol"
  line: 99
  has: "(bool success, bytes memory returnData) = target.call.value(value)(callData);"
  says: "the timelock executes any call its admin queued, once the delay has passed"
  for: [evidence-3, action, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: no source chain, off-ramp call reverts ChainNotAllowed; owner Timelock (2-day delay) executes queued calls (Timelock.sol:99); limit Safe has 4 owners."
  claims: "2a65685d3e1c0f64187a79067de0c3226e6c3c94d200a9c1c52e6e2663779156"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool releases Staked Dola on Ethereum when a CCIP off-ramp delivers a message; it holds 0.02. At the block it takes no message: no source chain is open. With forged keys of Chainlink's committees, a quantum attacker invents such messages as soon as the owner opens one.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x05eee76f456c51be0459ec1c0a78bf177b2c877c#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- The [pool](https://etherscan.io/address/0x05eee76f456c51be0459ec1c0a78bf177b2c877c) refuses a message from that off-ramp: it lists no source chain.
- The pool's [owner](https://etherscan.io/address/0x926df14a23be491164dcf93f4c468a50ef659d5b), a timelock that waits two days, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It would then pay the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The release was simulated from that off-ramp and refused, because the pool has no source chain it can take messages from; every other account is refused too.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 14,652 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x926df14a23be491164dcf93f4c468a50ef659d5b
- Sourcify for 0x05eee76f456c51be0459ec1c0a78bf177b2c877c: verified, name LockReleaseTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits: none read, as no source chain is open.
- Who sets the limits: the owner, and 0xe3ed95e1 (a Safe that acts on 1 of 4 signatures).

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the router, limits and owner were first read by a second script, which also sent a forged message through the off-ramp.
- 2026-12-26: confirmed; checks added for the timelock's call path and the limit admin's owners.
