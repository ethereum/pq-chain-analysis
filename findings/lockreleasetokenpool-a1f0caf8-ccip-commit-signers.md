---
id: lockreleasetokenpool-a1f0caf8-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release the Bitget Wrapped BTC locked in this pool"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release the pool's tokens; its owner can move them, once a safe pool exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa1f0caf824d5bbf103b33172a711e58c6cab2a04#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdb255fcc87bf82fae85108428633784402ebf860"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move the tokens to a pool whose off-ramps check post-quantum signatures; until then keep its inbound limits low."
evidence_level: executed
checks:
- id: "release"
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: "contracts/pools/LockReleaseTokenPool.sol"
  line: 74
  has: "getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);"
  says: "a release sends the amount in the message to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: "contracts/pools/LockReleaseTokenPool.sol"
  line: 67
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: "contracts/pools/TokenPool.sol"
  line: 231
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may release"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["18164309074156128038", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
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
  call: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  fn: "getToken()(address)"
  is: "0x0520930f21b14cafac7a27b102487bee7138a017"
  says: "the pool pays out the token at 0x0520930f"
  for: [what, notes]
- id: "name"
  call: "0x0520930f21b14cafac7a27b102487bee7138a017"
  fn: "name()(string)"
  is: "Bitget Wrapped BTC"
  says: "that token calls itself Bitget Wrapped BTC"
  for: [what, whose, notes]
- id: "held"
  call: "0x0520930f21b14cafac7a27b102487bee7138a017"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"]
  is: 83001563409
  says: "the pool holds 830.02 BGBTC"
  for: [what, evidence-2, whose, justification, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x0520930f21b14cafac7a27b102487bee7138a017"]
  is: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  says: "the CCIP token registry names this pool for BGBTC"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000fc1496dd437b0726"
  is: "0x00000000000000000000000000000000000000000000000000000001a13b8600000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000001a13b86000000000000000000000000000000000000000000000000000000000000013c7a"
  says: "its limit for that chain lets out 70 BGBTC now and refills 70 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000fc1496dd437b0726000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001a13b86000000000000000000000000000520930f21b14cafac7a27b102487bee7138a0170000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f50be8eade267fc8495e1bd6db55ca94e71f4e4b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  is: "0x00000000000000000000000000000000000000000000000000000001a13b8600"
  says: "on the word of the off-ramp the pool pays 70 BGBTC to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000fc1496dd437b0726000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001a13b86000000000000000000000000000520930f21b14cafac7a27b102487bee7138a0170000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f50be8eade267fc8495e1bd6db55ca94e71f4e4b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  fn: "owner()(address)"
  is: "0xdb255fcc87bf82fae85108428633784402ebf860"
  says: "the owner of the pool is 0xdb255fcc"
  for: [evidence-3, action, justification, notes]
- id: "eoa"
  code: "0xdb255fcc87bf82fae85108428633784402ebf860"
  is: "empty"
  says: "the owner is a plain account"
  for: [evidence-3, notes]
- id: "move"
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: "contracts/pools/LockReleaseTokenPool.sol"
  lines: [96, 100]
  has: "external onlyOwner {"
  says: "the owner names the account that may withdraw"
  for: [evidence-3, action, justification, notes]
- id: "withdraw"
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: "contracts/pools/LockReleaseTokenPool.sol"
  lines: [122, 130]
  has: "if (s_rebalancer != msg.sender) revert Unauthorized(msg.sender);"
  says: "that account withdraws any amount the pool holds"
  for: [evidence-3, action, justification, notes]
- id: "setrouter"
  source: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  file: "contracts/pools/TokenPool.sol"
  lines: [175, 177]
  has: "public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, notes]
- id: "size"
  code: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  is: "contract"
  bytes: 19030
  says: "this pool runs 19,030 bytes of code"
  for: [notes, what]
- id: "twin"
  code: "0xe48d935e6c9e735463cccf29a7f11e32bc09136e"
  is: "contract"
  bytes: 19030
  says: "the verified pool cited for its lines runs 19,030 bytes too"
  for: [notes, what]
- id: "version"
  call: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  fn: "typeAndVersion()(string)"
  is: "LockReleaseTokenPool 1.5.1"
  says: "the contract calls itself LockReleaseTokenPool 1.5.1"
  for: [name, notes]
- id: "chains"
  call: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  fn: "getSupportedChains()(uint64[])"
  is: [18164309074156128038]
  says: "the pool has one source chain"
  for: [notes]
- id: "ramp2"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["18164309074156128038", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router also lists the newer off-ramp 0x408428bc for that chain"
  for: [what, notes]
- id: "pays2"
  call: "0xa1f0caf824d5bbf103b33172a711e58c6cab2a04"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000fc1496dd437b0726000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000001a13b86000000000000000000000000000520930f21b14cafac7a27b102487bee7138a0170000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f50be8eade267fc8495e1bd6db55ca94e71f4e4b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x00000000000000000000000000000000000000000000000000000001a13b8600"
  says: "on the newer off-ramp's word the pool pays the same"
  for: [notes]
- id: "manual"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/offRamp/OffRamp.sol"
  lines: [277, 280]
  has: "function manuallyExecute("
  says: "manuallyExecute is external and applies no sender restriction"
  for: [notes]
- id: "threshold"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/offRamp/OffRamp.sol"
  lines: [456, 461]
  has: "(block.timestamp - timestampCommitted) > s_dynamicConfig.permissionLessExecutionThresholdSeconds;"
  says: "manual execution opens once the committed root is older than the threshold"
  for: [notes]
- id: "dyn"
  call: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  fn: "getDynamicConfig()((address,uint32,address))"
  is: ["0x93669cf8eabe869687544de34b453063fb23bb69", 3600, "0x0000000000000000000000000000000000000000"]
  says: "the threshold is 3,600 seconds, one hour"
  for: [notes]
- id: "owner-nonce"
  nonce: "0xdb255fcc87bf82fae85108428633784402ebf860"
  min: 1
  says: "the owner has sent transactions, so its public key is on chain"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae58-076c-724a-bb52-f7110422ce93, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: one source chain at 70 BGBTC a day, the 70 BGBTC release from both off-ramps, owner nonce; without an Etherscan key the code fact reads verified on Routescan (CI settles a Similar Match)."
  claims: "5fef8debb1f25f9f1e0bba2acb9fe66cf0def075837cc7bf64855ddd35258aa8"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool holds 830.02 Bitget Wrapped BTC sent to another chain and pays them out when a CCIP off-ramp delivers a message. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages. The limit is 70 at once and 70 more a day.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xe48d935e6c9e735463cccf29a7f11e32bc09136e#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- The pool's [token balance](https://etherscan.io/token/0x0520930f21b14cafac7a27b102487bee7138a017?a=0xa1f0caf824d5bbf103b33172a711e58c6cab2a04) is 830.02; one message sends its receiver up to 70 of them.
- The pool's [owner](https://etherscan.io/address/0xdb255fcc87bf82fae85108428633784402ebf860), a plain account, can withdraw the tokens and point the pool at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then transfers the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so all their public keys are. Execution is open to all accounts an hour later. The release was simulated from that off-ramp for 70 BGBTC; from another account the same call reverts. The newer off-ramp 0x408428bc is listed for the same chain and pays the same. The bucket holds 70 and refills 70 a day, so emptying the pool takes about eleven days, in which the owner can act.

Rated MEDIUM: the owner can set itself as rebalancer and withdraw the whole pool to a new one, so the fix is in its administration's hands, but a pool whose off-ramps check a post-quantum signature has to be built and moved to first. Lowering the limits or removing the chains only slows or closes the pool and is no fix. The owner is one plain account that has sent transactions: forging that single key also empties the pool.

### Checks

- eth_getCode at block 26,700,000: 19,030 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xdb255fcc87bf82fae85108428633784402ebf860
- Sourcify and Etherscan (a Similar Match only) for 0xa1f0caf824d5bbf103b33172a711e58c6cab2a04: not verified; Etherscan shows only a Similar Match of 0xe48d935e6c9e735463cccf29a7f11e32bc09136e, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- All of its source chains were read: one, with a limit.
- The source is verified at 0xe48d935e, another pool: the two runtime codes have the same length and differ only where the token address and its decimals are fixed (12 places). The cited lines are read there.
- BGBTC has no price in tools/tokens.json, so the value reads $0; the cards of the two off-ramps value only priced tokens and leave this pool out.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written for #5394, from a search for holders that rely on a carded verifier.
- 2026-12-25: confirmed for #5394: the source chains and their limits, the newer off-ramp, the off-ramp's manual-execution threshold and the owner checks re-read; checks added.
