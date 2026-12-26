---
id: burnminttokenpool-f545802e-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint XSGD on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf545802e523c0caa3aaaf8449870a0aeb13b6a69#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x4544df58fb44dfec62dc8e40ea213da6c9bf6ca3"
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
  source: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  file: "../../lib/chainlink-ccip/chains/evm/contracts/pools/BurnMintTokenPoolAbstract.sol"
  line: 13
  has: "IBurnMintERC20(address(i_token)).mint(receiver, amount);"
  says: "a delivered message mints the tokens to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  file: "../../lib/chainlink-ccip/chains/evm/contracts/pools/TokenPool.sol"
  line: 245
  has: "_validateReleaseOrMint(releaseOrMintIn, localAmount);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  file: "../../lib/chainlink-ccip/chains/evm/contracts/pools/TokenPool.sol"
  line: 303
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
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
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  fn: "getToken()(address)"
  is: "0x70e8de73ce538da2beed35d14187f6959a8eca96"
  says: "the token of the pool is 0x70e8de73"
  for: [what, whose, notes]
- id: "symbol"
  call: "0x70e8de73ce538da2beed35d14187f6959a8eca96"
  fn: "symbol()(string)"
  is: "XSGD"
  says: "its symbol is XSGD"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x70e8de73ce538da2beed35d14187f6959a8eca96"]
  is: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  data: "0xaf58d59f00000000000000000000000000000000000000000000000075b59c77f9926079"
  is: "0x000000000000000000000000000000000000000000000000000000174876e800000000000000000000000000000000000000000000000000000000006b2d04d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e8000000000000000000000000000000000000000000000000000000000005f5e100"
  says: "its limit for that chain lets out 100,000 XSGD now and refills 8,640,000 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000075b59c77f9926079000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000174866fdb500000000000000000000000070e8de73ce538da2beed35d14187f6959a8eca960000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000008af51d46d4ce8dd69c82bc06a56339f2e521eccc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  is: "0x000000000000000000000000000000000000000000000000000000174866fdb5"
  says: "on the word of the off-ramp the pool mints 99,999 XSGD to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  data: "0x390775370000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000075b59c77f9926079000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000174866fdb500000000000000000000000070e8de73ce538da2beed35d14187f6959a8eca960000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000200000000000000000000000008af51d46d4ce8dd69c82bc06a56339f2e521eccc00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  fn: "owner()(address)"
  is: "0x4544df58fb44dfec62dc8e40ea213da6c9bf6ca3"
  says: "the owner of the pool is 0x4544df58"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0x4544df58fb44dfec62dc8e40ea213da6c9bf6ca3"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that acts on 3 signatures"
  for: [evidence-3, notes]
- id: "setrouter-src"
  source: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  file: "../../lib/chainlink-ccip/chains/evm/contracts/pools/TokenPool.sol"
  lines: [180, 182]
  has: ") public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "setrouter"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x4544df58fb44dfec62dc8e40ea213da6c9bf6ca3"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter-stranger"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  from: "0x0000000000000000000000000000000000000001"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  reverts: true
  says: "the same router change from another account is refused"
  for: [evidence-3, notes]
- id: "setlimit"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  data: "0xcf7401f300000000000000000000000000000000000000000000000075b59c77f9926079000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4544df58fb44dfec62dc8e40ea213da6c9bf6ca3"
  is: "0x"
  says: "called by the owner, a change of rate limits succeeds"
  for: [notes]
- id: "setlimit-stranger"
  call: "0xf545802e523c0caa3aaaf8449870a0aeb13b6a69"
  data: "0xcf7401f300000000000000000000000000000000000000000000000075b59c77f9926079000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000001"
  reverts: true
  says: "the same rate limit change from another account is refused"
  for: [notes]
- id: "safe-owners"
  call: "0x4544df58fb44dfec62dc8e40ea213da6c9bf6ca3"
  fn: "getOwners()(address[])"
  is: ["0x7ddeb8aee3499190990f7636d2bcedd42151c701", "0x1647abd62e70595c972717995714c02d2f78a11b", "0x6ba8c6793c376c04730f76f854d5a59eed93754b", "0xc1eb5968ab4f53698b3f4a096309ecbe2208253c", "0x056b0a301d0595d9f39369ca0a9e36b5cb4be5ac", "0xda6e08eca946c891902b583af2b883b3b69a5804", "0x26eab3e93d156c77b39ab4893d178c4867b83404"]
  says: "the owner Safe has 7 owners and acts on 3 signatures"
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3-of-7 Safe owner, mint 99,999 XSGD from the 6-of-16 ECDSA off-ramp, router and rate-limit setter calls, owner counts, value $0 and checks re-read; code verified."
  claims: "1363dcb9db8d63f927440ccfaf0e3a20d57331d0974bf538c2a302e11a63bc84"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints XSGD on Ethereum when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and mints tokens to itself. One message mints up to 99,999; more is refused.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xf545802e523c0caa3aaaf8449870a0aeb13b6a69#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- One message mints its receiver up to 99,999 [XSGD](https://etherscan.io/token/0x70e8de73ce538da2beed35d14187f6959a8eca96): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0x4544df58fb44dfec62dc8e40ea213da6c9bf6ca3), a Safe that acts on 3 of 7 signatures, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The mint was simulated from that off-ramp for 99,999 XSGD; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 14,091 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x4544df58fb44dfec62dc8e40ea213da6c9bf6ca3
- Etherscan for 0xf545802e523c0caa3aaaf8449870a0aeb13b6a69: verified, name BurnMintTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 100,000, 8,640,000.
- Who sets the limits: the owner.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
