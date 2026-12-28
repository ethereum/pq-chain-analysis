---
id: contract-8adee124-fault-proof-blob-opening
format: 2
title: "BOB's portal pays out if a forged blob opening wins a dispute"
status: confirmed
severity: MEDIUM
justification: "A forged blob opening can win a dispute; the owner's Safe can set another game, but a blob-free one must be built."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8adee124447435fe03e3cd24df3f4cae32e65a3e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8adee124447435fe03e3cd24df3f4cae32e65a3e#code
  proxy_of: "0xe5e4ac08f8d111deaff8117dd459ba60a3a6ec5b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0d9f416260598313be6fdf6b010f2fbc34957cd0"
value:
  usd: 1364870
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Build a dispute game whose program trusts no KZG opening, and set it in the factory; blacklist any game a forger wins."
evidence_level: executed
checks:
- id: respected
  call: "0x8adee124447435fe03e3cd24df3f4cae32e65a3e"
  fn: "respectedGameType()(uint32)"
  is: 1
  says: "the portal accepts dispute games of type 1"
  for: [what, notes]
- id: game
  call: "0x96123dbfc3253185b594c6a7472ee5a21e9b1079"
  fn: "gameImpls(uint32)(address)"
  args: [1]
  is: "0x642d1cc835a81c738313ebe85ed61979a44897bf"
  says: "games of that type run this contract"
  for: [what, evidence-2, notes]
- id: chain
  call: "0xfb41bd2f6d683b12f78d93d30fad08c8f0564239"
  fn: "l2ChainId()(uint256)"
  is: 60808
  says: "a recent game is for chain 60808, BOB"
  for: [what, notes]
- id: vm
  call: "0xfb41bd2f6d683b12f78d93d30fad08c8f0564239"
  fn: "vm()(address)"
  is: "0xb6b6342ff75b4213cbf101c135f1fc33695acc13"
  says: "its last step runs in this VM"
  for: [evidence-2, notes]
- id: oracle
  call: "0xb6b6342ff75b4213cbf101c135f1fc33695acc13"
  fn: "oracle()(address)"
  is: "0x70a3e3112467e177585ef070b63521c9368f9aa1"
  says: "which reads its data from this PreimageOracle"
  for: [what, evidence-2, notes]
- id: program
  call: "0xfb41bd2f6d683b12f78d93d30fad08c8f0564239"
  fn: "absolutePrestate()(bytes32)"
  is: "0x03682932cec7ce0a3874b19675a6bbc923054a7b321efc7d3835187b172494b6"
  says: "the game names a real program, unlike the 0xdead placeholder of three other chains"
  for: [notes]
- id: opening
  source: "0x70a3e3112467e177585ef070b63521c9368f9aa1"
  file: src/cannon/PreimageOracle.sol
  line: 351
  has: "0x0A, // point evaluation precompile address"
  says: "the oracle keeps a blob value once the KZG precompile accepts its opening"
  for: [what, evidence-2, justification, notes]
- id: last-step
  source: "0x642d1cc835a81c738313ebe85ed61979a44897bf"
  file: src/dispute/FaultDisputeGame.sol
  line: 430
  has: "bool validStep = vm().step(_stateData, _proof, uuid.raw()) == postState.claim.raw();"
  says: "a dispute ends on that VM step"
  for: [what, evidence-2, notes]
- id: two-players
  source: "0x642d1cc835a81c738313ebe85ed61979a44897bf"
  file: src/dispute/PermissionedDisputeGame.sol
  line: 23
  has: "revert BadAuth();"
  says: "only the proposer and the challenger may play"
  for: [what, notes]
- id: proposer
  call: "0xfb41bd2f6d683b12f78d93d30fad08c8f0564239"
  fn: "proposer()(address)"
  is: "0x7cb1022d30b9860c36b243e7b181a1d46f618c69"
  says: "the one account that can post a state"
  for: [what, evidence-3, notes]
- id: proposer-key
  code: "0x7cb1022d30b9860c36b243e7b181a1d46f618c69"
  is: "empty"
  says: "the proposer is an account without code, so an ECDSA key"
  for: [what, notes]
- id: challenger
  call: "0xfb41bd2f6d683b12f78d93d30fad08c8f0564239"
  fn: "challenger()(address)"
  is: "0xc91482a96e9c2a104d9298d1980eccf8c4dc764e"
  says: "the challenger is the owner's Safe"
  for: [evidence-3, notes]
- id: blob-batch
  tx: "0x38b9662b533858bd8c8f4177b80f4ac516baafb9c6993a59d8f56594f92a2718"
  to: "0x3a75346f81302aac0333fb5dcdd407e12a6cfa83"
  ok: true
  says: "one of the batcher's blob batches just before the block"
  for: [what, evidence-2, notes]
- id: batcher
  call: "0xacb886b75d76d1c8d9248cfddfa09b70c71c5393"
  fn: "batcherHash()(bytes32)"
  is: "0x00000000000000000000000008f9f14ff43e112b18c96f0986f28cb1878f1d11"
  says: "the sender of that batch is the chain's batcher"
  for: [notes]
- id: eth-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xbfbe28646a1d7847be1b79fbcf0222dd5402b688"]
  is: 480191925402464971315
  says: "its lockbox holds 480.19 ETH"
  for: [what, evidence-1, whose, notes]
- id: lockbox
  call: "0x8adee124447435fe03e3cd24df3f4cae32e65a3e"
  fn: "ethLockbox()(address)"
  is: "0xbfbe28646a1d7847be1b79fbcf0222dd5402b688"
  says: "the portal keeps its ETH in this lockbox"
  for: [what, evidence-1, notes]
- id: held-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3f6ce1b36e5120bbc59d0cfe8a5ac8b6464ac1f7"]
  is: 934127025
  says: "the chain's bridge holds 9.34 WBTC"
  for: [what, evidence-1, whose, notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3f6ce1b36e5120bbc59d0cfe8a5ac8b6464ac1f7"]
  is: 129562661985
  says: "the chain's bridge holds 129,562.66 USDT"
  for: [what, evidence-1, whose, notes]
- id: held-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3f6ce1b36e5120bbc59d0cfe8a5ac8b6464ac1f7"]
  is: 6951902166267178674903
  says: "the chain's bridge holds 6,951.90 DAI"
  for: [what, evidence-1, whose, notes]
- id: held-reth
  call: "0xae78736cd615f374d3085123a210448e74fc6393"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3f6ce1b36e5120bbc59d0cfe8a5ac8b6464ac1f7"]
  is: 1929487494068609481
  says: "the chain's bridge holds 1.93 rETH"
  for: [what, evidence-1, whose, notes]
- id: pays
  source: "0xe5e4ac08f8d111deaff8117dd459ba60a3a6ec5b"
  file: src/L1/OptimismPortal2.sol
  line: 627
  has: "bool success = SafeCall.callWithMinGas(_tx.target, _tx.gasLimit, _tx.value, _tx.data);"
  says: "the portal makes the withdrawal's call, with its ETH"
  for: [what, evidence-1, notes]
- id: valid
  source: "0xe5e4ac08f8d111deaff8117dd459ba60a3a6ec5b"
  file: src/L1/OptimismPortal2.sol
  line: 702
  has: "if (!anchorStateRegistry.isGameClaimValid(disputeGameProxy)) {"
  says: "only against a game that stands"
  for: [notes]
- id: factory-owner
  call: "0x96123dbfc3253185b594c6a7472ee5a21e9b1079"
  fn: "owner()(address)"
  is: "0xc91482a96e9c2a104d9298d1980eccf8c4dc764e"
  says: "this Safe owns the factory that names the game contract"
  for: [justification, action, evidence-3]
- id: safe
  call: "0xc91482a96e9c2a104d9298d1980eccf8c4dc764e"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the Safe acts on 4 of 6 signatures"
  for: [evidence-3, notes]
- id: switch
  call: "0x96123dbfc3253185b594c6a7472ee5a21e9b1079"
  data: "0x14f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000642d1cc835a81c738313ebe85ed61979a44897bf"
  from: "0xc91482a96e9c2a104d9298d1980eccf8c4dc764e"
  is: "0x"
  says: "the Safe sets the game contract in one call"
  for: [justification, action, evidence-3]
- id: switch-other
  call: "0x96123dbfc3253185b594c6a7472ee5a21e9b1079"
  data: "0x14f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000642d1cc835a81c738313ebe85ed61979a44897bf"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: guardian
  call: "0x8adee124447435fe03e3cd24df3f4cae32e65a3e"
  fn: "guardian()(address)"
  is: "0xc91482a96e9c2a104d9298d1980eccf8c4dc764e"
  says: "the guardian, which can blacklist a game or pause"
  for: [notes]
- id: maturity
  call: "0x8adee124447435fe03e3cd24df3f4cae32e65a3e"
  fn: "proofMaturityDelaySeconds()(uint256)"
  is: 86400
  says: "a withdrawal waits a day after it is proven"
  for: [evidence-1, notes]
- id: clock
  call: "0xfb41bd2f6d683b12f78d93d30fad08c8f0564239"
  fn: "maxClockDuration()(uint64)"
  is: 43200
  says: "each side has 12 hours to answer"
  for: [notes]
- id: payout-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f3621754418692616c6b6964759b8d8fa43aad7f/portal-payout/README.md"
  says: "the record of the fork run, with its script and output"
  for: [what, evidence-1, evidence-3, justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Portal respects game type 1; game VM reads the PreimageOracle, which keeps blob values on the KZG precompile (351); proposer is an EOA, the Safe is sole challenger; 480.19 ETH and 9.34 WBTC read."
  claims: "e4359952948045c47bcf05154e0c3bb8e28a27a9b1869ecc971907097c8aca62"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 42 checks hold at 26,700,000; the corrected line matches tools/tokens.json, which prices USDT and DAI by feed, giving the card's $1,364,870 for the lockbox and bridge"
  claims: "9f6bfd1cbba25915b5a2980f7b3d930818765117bc09b00ce8c38a492ea43384"
related:
- preimageoracle-70a3e311-fault-proof-blob-opening
---

## What happens

BOB's portal and bridge release 9.34 WBTC, 480 ETH and $137,000 in stablecoins on states its dispute games settle. Those games read batch data that counts once a KZG opening passes. With the KZG setup's secret and the proposer's key, a quantum attacker can defend a false state and take it all.

## Evidence

- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/f3621754418692616c6b6964759b8d8fa43aad7f/portal-payout/README.md), a false state posted by the proposer's key stood unanswered, then paid out all but dust of the ETH and tokens.
- The [game](https://etherscan.io/address/0x642d1cc835a81c738313ebe85ed61979a44897bf#code) ends disputes in a VM that reads blob values from [this oracle](https://etherscan.io/address/0x70a3e3112467e177585ef070b63521c9368f9aa1#code); the chain [posts blobs](https://etherscan.io/tx/0x38b9662b533858bd8c8f4177b80f4ac516baafb9c6993a59d8f56594f92a2718).
- Its owner, [a Safe](https://etherscan.io/address/0xc91482a96e9c2a104d9298d1980eccf8c4dc764e) that needs 4 of 6 signatures, is also the only challenger and can set another game contract.

## Reviewer notes

### Mechanism

Batches arrive as blobs. The fault-proof program asks for blob values by commitment and point; PreimageOracle stores the claimed value once precompile 0x0a accepts its KZG opening, and nothing else checks it. With the setup's secret, an opening for any value passes, so the VM step that ends a dispute can support a false state. A settled game lets anyone prove a withdrawal against it; the portal then makes the withdrawal's call, and through the messenger the bridge releases its tokens. Only the proposer (0x7cb1022d, an ECDSA key) and the challenger (0xc91482a9, the owner's Safe) may play. So the opening matters when the Safe challenges; if it doesn't, the proposer's key alone wins.

### Checks

- eth_getCode at block 26,700,000: 2,055 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xe5e4ac08f8d111deaff8117dd459ba60a3a6ec5b
- EIP-1967 admin slot at block 26,700,000: 0x0d9f416260598313be6fdf6b010f2fbc34957cd0
- Sourcify for 0x8adee124447435fe03e3cd24df3f4cae32e65a3e: verified, name Proxy
- Sourcify and Etherscan (a Similar Match only) for 0xe5e4ac08f8d111deaff8117dd459ba60a3a6ec5b: not verified; Etherscan shows only a Similar Match of 0xb20b23af6071405c37ddda0c0640e8ebb7899645, a lead
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- The dispute itself was not played: the run left the false state unanswered. World Chain, Mode, Zora and BOB were read together; Mode's and Zora's games name the program hash 0xdead, so no opening decides them.
- Guards, run: another account can't post a state. The guardian (0xc91482a9) blacklisting the game stops the withdrawal. Setting another game afterwards doesn't.
- Rated MEDIUM like its siblings: only a new program ends the blob path. Blobs can't be refused by a setting.
- Value: ETH and priced tokens of its lockbox and of the bridge 0x3f6ce1b3, as escrow. The stablecoins are USDT and DAI, priced by their Chainlink feeds. BOB's oracle card counts the same money.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: finder: the basis of the stablecoin count stated.
