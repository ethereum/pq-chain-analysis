---
id: burnminttokenpool-057152db-ccip-commit-signers
format: 2
title: "Forged CCIP messages mint sUSD through an old pool"
status: confirmed
severity: MEDIUM
justification: "Six forged signer keys and a sender mint sUSD; its admin can move the mint right to a safer bridge, once one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x057152db365b47851b0a0bd431644b8ee21fe1b4"
  name: "BurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x057152db365b47851b0a0bd431644b8ee21fe1b4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Give the mint right to a bridge contract that checks post-quantum signatures, point the other chains at it, then revoke this one."
evidence_level: executed
checks:
- id: move-right
  call: "0xffffffaeff0b96ea8e4f94b2253f31abdd875847"
  data: "0x10d5280500000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000001111111111111111111111111111111111111111"
  from: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  is: "0x"
  says: "Synthetix's Safe, through its core contract, names another contract as the one CCIP pool that may mint sUSD"
  for: [justification, action, notes]
- id: move-right-other
  call: "0xffffffaeff0b96ea8e4f94b2253f31abdd875847"
  data: "0x10d5280500000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d0000000000000000000000001111111111111111111111111111111111111111"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: other-chains
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6a31d2ca3be444fb1f0c39dff51b3589ea855673/shared-infrastructure/other-chains.md
  says: "who owns the pools and tokens on the other chains, read once on 2027-01-02"
  for: [notes]
- id: pays
  source: "0x057152db365b47851b0a0bd431644b8ee21fe1b4"
  file: "src/v0.8/ccip/pools/BurnMintTokenPool.sol"
  line: 48
  has: 'IBurnMintERC20(address(i_token)).mint(receiver, amount);'
  says: "releaseOrMint mints the message's amount to its receiver"
  for: [what, evidence-1]
- id: offramp-only
  source: "0x057152db365b47851b0a0bd431644b8ee21fe1b4"
  file: "src/v0.8/ccip/pools/TokenPool.sol"
  line: 237
  has: 'if (!isOffRamp(msg.sender)) revert PermissionsError();'
  says: "only an off-ramp on the pool's own list may call it"
  for: [what, evidence-1]
- id: token
  call: "0x057152db365b47851b0a0bd431644b8ee21fe1b4"
  fn: "getToken()(address)"
  is: "0xb2f30a7c980f052f02563fb518dcc39e6bf38175"
  says: "the pool's token is sUSD"
  for: [what]
- id: symbol
  call: "0xb2f30a7c980f052f02563fb518dcc39e6bf38175"
  fn: "symbol()(string)"
  is: "sUSD"
  says: "that token's symbol"
  for: [what]
- id: balance
  call: "0xb2f30a7c980f052f02563fb518dcc39e6bf38175"
  fn: "balanceOf(address)(uint256)"
  args: ["0x057152db365b47851b0a0bd431644b8ee21fe1b4"]
  is: 0
  says: "the pool holds no sUSD; a message mints new ones"
  for: [what, notes]
- id: owner
  call: "0x057152db365b47851b0a0bd431644b8ee21fe1b4"
  fn: "owner()(address)"
  is: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
  says: "CCIP's timelock 0x44835bbb owns the pool"
  for: [notes, admin]
- id: registry
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0xb2f30a7c980f052f02563fb518dcc39e6bf38175"]
  is: "0x0000000000000000000000000000000000000000"
  says: "CCIP's token registry names no pool for sUSD, so this is its only CCIP pool here"
  for: [what, notes]
- id: names-1
  call: "0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7"
  fn: "getPoolByDestToken(address)(address)"
  args: ["0xb2f30a7c980f052f02563fb518dcc39e6bf38175"]
  is: "0x057152db365b47851b0a0bd431644b8ee21fe1b4"
  says: "the v1.2 off-ramp 0xb095900f, for messages from OP Mainnet, names this pool for sUSD"
  for: [what, evidence-2, notes]
- id: store-1
  call: "0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7"
  fn: "getStaticConfig()((address,uint64,uint64,address,address,address))"
  is: ["0x4af4b497c998007ef83ad130318eb2b925a79dc8", 5009297550715157269, 3734403246176062136, "0x55183db1d2ae0b63e4c92a64bef2cbfc2032b127", "0x0000000000000000000000000000000000000000", "0x411de17f12d1a34ecc7f45f49844626267c75e81"]
  says: "that off-ramp takes its message roots from commit store 0x4af4b497"
  for: [what, evidence-3, notes]
- id: store-live-1
  call: "0x4af4b497c998007ef83ad130318eb2b925a79dc8"
  fn: "isUnpausedAndARMHealthy()(bool)"
  is: true
  says: "that store still accepts reports"
  for: [what, evidence-3, notes]
- id: store-f-1
  storage: "0x4af4b497c998007ef83ad130318eb2b925a79dc8"
  slot: "0x3"
  is: "0x0000000000000000000000000000000000000000000000000000000000001005"
  says: "its config holds f = 5 and n = 16, so 6 of 16 signers sign a report"
  for: [what, evidence-3, justification]
- id: listed-1
  call: "0x057152db365b47851b0a0bd431644b8ee21fe1b4"
  fn: "isOffRamp(address)(bool)"
  args: ["0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7"]
  is: true
  says: "the pool's own list lets that off-ramp call it"
  for: [what, notes]
- id: source-token-1
  call: "0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7"
  fn: "getPoolBySourceToken(address)(address)"
  args: ["0xb2f30a7c980f052f02563fb518dcc39e6bf38175"]
  is: "0x057152db365b47851b0a0bd431644b8ee21fe1b4"
  says: "a message carrying 0xb2f30a7c, sUSD on OP Mainnet, reaches this pool"
  for: [notes]
- id: pays-1
  call: "0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7"
  data: "0xf52121a5000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002c000000000000000000000000000000000000000000000000033d343f77863cab800000000000000000000000000000000000000000000000000000000c0ffee01000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000220010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000b2f30a7c980f052f02563fb518dcc39e6bf3817500000000000000000000000000000000000000000000003635c9adc5dea00000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7"
  is: "0x"
  says: "calling itself, as it does for a committed message, the OP Mainnet off-ramp has this pool mint 1,000 sUSD to an account the message names"
  for: [what, evidence-2, justification, notes]
- id: recover
  source: "0x4af4b497c998007ef83ad130318eb2b925a79dc8"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  line: 253
  has: 'address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);'
  says: "the v1.2 commit store recovers each commit signature with ECDSA"
  for: [what, evidence-3, justification, action]
- id: quorum
  source: "0x4af4b497c998007ef83ad130318eb2b925a79dc8"
  file: "src/v0.8/ccip/ocr/OCR2Base.sol"
  lines: [219, 225]
  has: 'if (rs.length != expectedNumSignatures) revert WrongNumberOfSignatures();'
  says: "a commit report needs F+1 signatures"
  for: [what, justification]
- id: v12-own-list
  source: "0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7"
  file: "src/v0.8/ccip/offRamp/EVM2EVMOffRamp.sol"
  lines: [527, 530]
  has: '(bool success, address pool) = s_poolsByDestToken.tryGet(address(destToken));'
  says: "the v1.2 off-ramp looks the pool up in its own token list"
  for: [what, notes]
- id: "rate-limit"
  call: "0x057152db365b47851b0a0bd431644b8ee21fe1b4"
  fn: "currentOffRampRateLimiterState(address)((uint128,uint32,bool,uint128,uint128))"
  args: ["0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7"]
  is: [100000000000000000000000, 1798577879, true, 100000000000000000000000, 167000000000000000000]
  says: "for the OP Mainnet off-ramp the pool lets 100,000 sUSD through at once and refills 167 a second"
  for: [what, evidence-2, notes]
- id: admin-need
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "Synthetix's account 0xeb310711 is a Safe that needs four signatures"
  for: [notes, action]
- id: admin-owners
  call: "0xeb3107117fead7de89cd14d463d340a2e6917769"
  fn: "getOwners()(address[])"
  is: ["0xec99e3197f794487be7f2a5e4f1a586504262b19", "0xb9c0e8e336f0b7ede716d18b57cb2104c9858228", "0x8117a2708ad8c7ad4a58b2a0e1a53902a4431778", "0x1c8236b406911a376369e33d39189f1b4b39f27d", "0x599e835cbfc903ef09f3dd5e08d1cf63c32af8d8", "0x347c3190bd015fbd0e47fb90aa4917138a8a32fe", "0x01c46b12a16933bd38e2cd8a5fa567ced7f48f70"]
  says: "of its seven owners"
  for: [notes, action]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the old OP Mainnet off-ramp still names the pool and a simulated message mints 1,000 sUSD; its own limit is 100,000 at once, 167 a second; dropping it would close sUSD's only route: MEDIUM."
  claims: "5afbf4d6638ba7e62460b355ac8e165736f6c968902c7e73d3d1a9e131019354"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence on who moves the mint right has its passing check: the Safe's call, stranger refused, 4 of 7, the seven owners; the other chains match the record. Rating, value, whose unchanged."
  claims: "9c236a1efd93207ff8e6a97f04c2c9b9ab7e65c8e73ac6211fdf03c1f871fcd0"
related: [commitstore-4af4b497-ocr-don-ecdsa-signers]
---

## What happens

This old pool mints sUSD on a CCIP message from OP Mainnet. An old off-ramp still names it and takes a message once 6 of 16 signers sign its commit report with ECDSA. A quantum attacker who derives those keys mints sUSD to itself, up to 100,000 at once; a simulated one mints 1,000.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x057152db365b47851b0a0bd431644b8ee21fe1b4#code) mints the message's amount to its receiver when an off-ramp on the pool's own list calls it.
- The old off-ramp [0xb095900f](https://etherscan.io/address/0xb095900fb91db00e6abd247a5a5ad1cee3f20bf7#code) names this pool; a simulated message mints 1,000 sUSD; its limit is 100,000 at once.
- Its commit store [0x4af4b497](https://etherscan.io/address/0x4af4b497c998007ef83ad130318eb2b925a79dc8#code) still accepts reports and recovers each signature with ECDSA.

## Reviewer notes

### Mechanism

This pool predates CCIP's router checks: releaseOrMint runs for an off-ramp on the pool's own list, and mints. The v1.2 off-ramp for OP Mainnet keeps its own token list, which still names this pool, and executes a message once its root is in its commit store, which takes a report on 6 of 16 ECDSA signatures and a listed sender. CCIP's token registry names no pool for sUSD.

Who can change it: CCIP's timelock 0x44835bbb owns the pool and the off-ramp. Taking the pool off the list ends the forgery but also closes sUSD's only CCIP route, and nothing read here shows that this strands nobody.

Who can fix it: sUSD's admin, Synthetix's Safe 0xeb310711 (four of seven signatures; admin-need, admin-owners), which owns its core contract. It can move the mint right to a bridge with its own post-quantum check, in one call, which names the contract that may mint sUSD for CCIP and drops this one (move-right). Taking the right away alone is no fix: it strands the tokens on the other chains. Their sides, on OP Mainnet, can follow: CCIP's own account owns the pool there, and Synthetix's core contract owns the token (other-chains). The pool's owner, CCIP's timelock 0x44835bbb, is a second party that can act. So MEDIUM holds.

### Checks

- eth_getCode at block 26,738,500: 10,214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x057152db365b47851b0a0bd431644b8ee21fe1b4: verified, name BurnMintTokenPool
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- The pool's limit for that off-ramp: 100,000 sUSD at once, refilling 167 a second, enabled.
- The off-ramp's simulated call is `executeSingleMessage` sent by the off-ramp itself, the step that follows a committed root; forging the commit report itself was not run.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found from parithosh's list of old pools that v1.2 off-ramps still name (#6611, comment 8219654383); judgment and checks written.
- 2026-12-31: the pool's limit for the off-ramp read and added, closing the card's question (#7094).
- 2027-01-01: confirmed by a second reader, outside its finder's sessions (#7094).
- 2027-01-02: #7479: the card names the token's own admin and the move of the mint right as the fix. MEDIUM stays (the census).
- 2027-01-02: checks say what the account is that can make the move (#7479).
