---
id: optimismportal2-d5ec14a8-fault-proof-blob-opening
format: 2
title: "World Chain's portal pays out if a forged blob opening wins a dispute"
status: confirmed
severity: MEDIUM
justification: "A forged blob opening can win a dispute; the owner's Safe can set another game, but a blob-free one must be built."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd5ec14a83b7d95be1e2ac12523e2dee12cbeea6c"
  name: "OptimismPortal2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd5ec14a83b7d95be1e2ac12523e2dee12cbeea6c#code
  proxy_of: "0xe89f13c5ee4033b2d3cd76c9d6958efbfe26d3c2"
  copies: 11
  family: '0x8352c8b920e2d04c4d91ca0607b4ebd7346f6219f040958ed8b431c00ff5ac14'
  upgradeable: "yes"
  admin: "0xd7405be7f3e63b094af6c7c23d5ee33fd82f872d"
value:
  usd: 15176201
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
  call: "0xd5ec14a83b7d95be1e2ac12523e2dee12cbeea6c"
  fn: "respectedGameType()(uint32)"
  is: 1
  says: "the portal accepts dispute games of type 1"
  for: [what, notes]
- id: game
  call: "0x069c4c579671f8c120b1327a73217d01ea2ec5ea"
  fn: "gameImpls(uint32)(address)"
  args: [1]
  is: "0xe1dffcbe4e22b813f26d2106d943c102e7cab87e"
  says: "games of that type run this contract"
  for: [what, evidence-2, notes]
- id: chain
  call: "0x6a65c5a671e07f07f09513c65fe6a1cd490bfbcb"
  fn: "l2ChainId()(uint256)"
  is: 480
  says: "a recent game is for chain 480, World Chain"
  for: [what, notes]
- id: vm
  call: "0x6a65c5a671e07f07f09513c65fe6a1cd490bfbcb"
  fn: "vm()(address)"
  is: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  says: "its last step runs in this VM"
  for: [evidence-2, notes]
- id: oracle
  call: "0xacc005dcd857b401e4732e6f7837135a22825cfa"
  fn: "oracle()(address)"
  is: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  says: "which reads its data from this PreimageOracle"
  for: [what, evidence-2, notes]
- id: program
  call: "0x6a65c5a671e07f07f09513c65fe6a1cd490bfbcb"
  fn: "absolutePrestate()(bytes32)"
  is: "0x033c000916b4a88cfffeceddd6cf0f4be3897a89195941e5a7c3f8209b4dbb6e"
  says: "the game names a real program, unlike the 0xdead placeholder of three other chains"
  for: [notes]
- id: opening
  source: "0x1e1d73536a081ef2f355d29794547a9770aeb1e0"
  file: src/cannon/PreimageOracle.sol
  line: 351
  has: "0x0A, // point evaluation precompile address"
  says: "the oracle keeps a blob value once the KZG precompile accepts its opening"
  for: [what, evidence-2, justification, notes]
- id: last-step
  source: "0xe1dffcbe4e22b813f26d2106d943c102e7cab87e"
  file: src/dispute/FaultDisputeGame.sol
  line: 430
  has: "bool validStep = vm().step(_stateData, _proof, uuid.raw()) == postState.claim.raw();"
  says: "a dispute ends on that VM step"
  for: [what, evidence-2, notes]
- id: two-players
  source: "0xe1dffcbe4e22b813f26d2106d943c102e7cab87e"
  file: src/dispute/PermissionedDisputeGame.sol
  line: 23
  has: "revert BadAuth();"
  says: "only the proposer and the challenger may play"
  for: [what, notes]
- id: proposer
  call: "0x6a65c5a671e07f07f09513c65fe6a1cd490bfbcb"
  fn: "proposer()(address)"
  is: "0x2307278fc8ab0005974a6ded2fa6d1187333a223"
  says: "the one account that can post a state"
  for: [what, evidence-3, notes]
- id: proposer-key
  code: "0x2307278fc8ab0005974a6ded2fa6d1187333a223"
  is: "empty"
  says: "the proposer is an account without code, so an ECDSA key"
  for: [what, notes]
- id: challenger
  call: "0x6a65c5a671e07f07f09513c65fe6a1cd490bfbcb"
  fn: "challenger()(address)"
  is: "0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d"
  says: "the challenger is the owner's Safe"
  for: [evidence-3, notes]
- id: blob-batch
  tx: "0x4354fb70de13751c864c6f7d719046ff246d68868f4074de8908b5c5f3c8d2bf"
  to: "0xff00000000000000000000000000000000000480"
  ok: true
  says: "one of the batcher's blob batches just before the block"
  for: [what, evidence-2, notes]
- id: batcher
  call: "0x6ab0777fd0e609ce58f939a7f70fe41f5aa6300a"
  fn: "batcherHash()(bytes32)"
  is: "0x000000000000000000000000dbbe3d8c2d2b22a2611c5a94a9a12c2fcd49eb29"
  says: "the sender of that batch is the chain's batcher"
  for: [notes]
- id: eth-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd5ec14a83b7d95be1e2ac12523e2dee12cbeea6c"]
  is: 4534378061314203505454
  says: "the portal holds 4,534.38 ETH"
  for: [what, evidence-1, whose, notes]
- id: held-wld
  call: "0x163f8c2467924be0ae7b5347228cabf260318753"
  fn: "balanceOf(address)(uint256)"
  args: ["0x470458c91978d2d929704489ad730dc3e3001113"]
  is: 824115172523343539147169760
  says: "the chain's bridge holds 824,115,172.52 WLD"
  for: [what, evidence-1, whose, notes]
- id: held-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x470458c91978d2d929704489ad730dc3e3001113"]
  is: 15562853397
  says: "the chain's bridge holds 155.63 WBTC"
  for: [what, evidence-1, whose, notes]
- id: pays
  source: "0xe89f13c5ee4033b2d3cd76c9d6958efbfe26d3c2"
  file: src/L1/OptimismPortal2.sol
  line: 592
  has: "bool success = SafeCall.callWithMinGas(_tx.target, _tx.gasLimit, _tx.value, _tx.data);"
  says: "the portal makes the withdrawal's call, with its ETH"
  for: [what, evidence-1, notes]
- id: valid
  source: "0xe89f13c5ee4033b2d3cd76c9d6958efbfe26d3c2"
  file: src/L1/OptimismPortal2.sol
  line: 651
  has: "if (!anchorStateRegistry.isGameClaimValid(disputeGameProxy)) {"
  says: "only against a game that stands"
  for: [notes]
- id: factory-owner
  call: "0x069c4c579671f8c120b1327a73217d01ea2ec5ea"
  fn: "owner()(address)"
  is: "0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d"
  says: "this Safe owns the factory that names the game contract"
  for: [justification, action, evidence-3]
- id: safe
  call: "0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe acts on 3 of 6 signatures"
  for: [evidence-3, notes]
- id: switch
  call: "0x069c4c579671f8c120b1327a73217d01ea2ec5ea"
  data: "0x14f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1dffcbe4e22b813f26d2106d943c102e7cab87e"
  from: "0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d"
  is: "0x"
  says: "the Safe sets the game contract in one call"
  for: [justification, action, evidence-3]
- id: switch-other
  call: "0x069c4c579671f8c120b1327a73217d01ea2ec5ea"
  data: "0x14f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1dffcbe4e22b813f26d2106d943c102e7cab87e"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: guardian
  call: "0xd5ec14a83b7d95be1e2ac12523e2dee12cbeea6c"
  fn: "guardian()(address)"
  is: "0x09f7150d8c019bef34450d6920f6b3608cefdaf2"
  says: "the guardian, which can blacklist a game or pause"
  for: [notes]
- id: maturity
  call: "0xd5ec14a83b7d95be1e2ac12523e2dee12cbeea6c"
  fn: "proofMaturityDelaySeconds()(uint256)"
  is: 604800
  says: "a withdrawal waits seven days after it is proven"
  for: [evidence-1, notes]
- id: clock
  call: "0x6a65c5a671e07f07f09513c65fe6a1cd490bfbcb"
  fn: "maxClockDuration()(uint64)"
  is: 302400
  says: "each side has 3.5 days to answer"
  for: [notes]
- id: payout-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f3621754418692616c6b6964759b8d8fa43aad7f/portal-payout/README.md"
  says: "the record of the fork run, with its script and output"
  for: [what, evidence-1, evidence-3, justification, notes]
- id: sell-wld
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0x163f8c2467924be0ae7b5347228cabf260318753", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", 10000, "824115172523343539147169760", 0]
  at: 26700000
  is: "42017703241255680909"
  says: "Uniswap v3's 1% pool 0x841820459769cd629b10a36fd12e603938cc2679 would pay 42.0 WETH for all of that WLD"
  for: [notes]
- id: fixer-proxyadmin-owner
  call: '0xd7405be7f3e63b094af6c7c23d5ee33fd82f872d'
  fn: owner()(address)
  is: '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d'
  says: the proxy admin that can upgrade the portal is owned by the same Safe
  for:
  - notes
- id: fixer-safe-no-guard
  storage: '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no guard that could refuse a transaction
  for:
  - notes
- id: fixer-safe-last-exec
  logs: '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d'
  topic: '0x442e715f626346e8c54381002da614f62bee8d27386535b2521ec8540898556e'
  from: 26450001
  to: 26460000
  min: 1
  says: 'the Safe executed a transaction on block 26,450,031, about 35 days before the block: its owners sign'
  for:
  - notes
- id: fixer-safe-set-game-3
  call: '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d'
  data: '0x6a761202000000000000000000000000069c4c579671f8c120b1327a73217d01ea2ec5ea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004414f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c300000000000000000000000004a25f65200e56ead142652b7e5ef372e169f2bd00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000035a2079110aa30d1de381cf75acd1836b6dee1d7000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a3353ae4458f663f1f888705b044269bd30cd1100000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d':
      stateDiff:
        '0xca1636cedf51306a4df9911a04a6e13d787e52265ddcb9ca2d103de5cc204a4c': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x02dffcb1a673820781f9588b94b189454a3801630b5392503411b7692ff2cb71': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x87c2684cda1691a666323f37f10508ab6fba8cde1f5e188f51f4b261a543f5dc': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: three owners' approvals make the Safe's own execTransaction set a new game contract for type 1 in the factory
  for:
  - notes
  - justification
  - action
- id: fixer-safe-set-game-2-refused
  call: '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d'
  data: '0x6a761202000000000000000000000000069c4c579671f8c120b1327a73217d01ea2ec5ea0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004414f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008200000000000000000000000004a25f65200e56ead142652b7e5ef372e169f2bd00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000035a2079110aa30d1de381cf75acd1836b6dee1d7000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: GS020
  override:
    '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d':
      stateDiff:
        '0xca1636cedf51306a4df9911a04a6e13d787e52265ddcb9ca2d103de5cc204a4c': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x02dffcb1a673820781f9588b94b189454a3801630b5392503411b7692ff2cb71': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'two approvals are not enough: the Safe refuses'
  for:
  - notes
- id: fixer-safe-upgrade-portal-3
  call: '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d'
  data: '0x6a761202000000000000000000000000d7405be7f3e63b094af6c7c23d5ee33fd82f872d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004499a88ec4000000000000000000000000d5ec14a83b7d95be1e2ac12523e2dee12cbeea6c000000000000000000000000e89f13c5ee4033b2d3cd76c9d6958efbfe26d3c20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c300000000000000000000000004a25f65200e56ead142652b7e5ef372e169f2bd00000000000000000000000000000000000000000000000000000000000000000100000000000000000000000035a2079110aa30d1de381cf75acd1836b6dee1d7000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a3353ae4458f663f1f888705b044269bd30cd1100000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d':
      stateDiff:
        '0x2c142ea21ca9ccc7395f89bb16e4276acba0e4c26de7878bb5a51a4188c6b1e9': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x61b3c85c791db2cd6da322401c1a3494dfb34a6a124a54b0dbf8910f40a8fbb7': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x1f40bc12bdbf67f06c375ca149bab1919511d520ebe29fd2c363e5b80758d4b8': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: and, the same way, the Safe has its proxy admin upgrade the portal (run with its present code)
  for:
  - notes
- id: fixer-proxyadmin-stranger-refused
  call: '0xd7405be7f3e63b094af6c7c23d5ee33fd82f872d'
  data: '0x99a88ec4000000000000000000000000d5ec14a83b7d95be1e2ac12523e2dee12cbeea6c000000000000000000000000e89f13c5ee4033b2d3cd76c9d6958efbfe26d3c2'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another account cannot upgrade the portal
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: games of type 1 run the PreimageOracle KZG opening (PreimageOracle.sol:351); portal holds 4,534 ETH, bridge 824M WLD, 155 WBTC; Safe 3/6 owns the factory"
  claims: "79ea0ead07286cb60739bc642664924e76806d02458d9676970146bbb9c9d43b"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: World Chain's Safe (3 of 6, no guard) owns the factory and proxy admin; its own execTransaction sets a new game; a blob-free game must still be built, so no setting fixes it now."
  claims: "6351e38e07c5ef8705ee359f3cf30adc8529554e2489527100ce4eb933113aa1"
related:
- preimageoracle-1e1d7353-fault-proof-blob-opening
---

## What happens

World Chain's portal and bridge release 824 million WLD, 155 WBTC and 4,534 ETH on states its dispute games settle. Those games read batch data that counts once a KZG opening passes. With the KZG setup's secret and the proposer's key, a quantum attacker can defend a false state and take it all.

## Evidence

- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/f3621754418692616c6b6964759b8d8fa43aad7f/portal-payout/README.md), a false state posted by the proposer's key stood unanswered, then paid out all but dust of the ETH and tokens.
- The [game](https://etherscan.io/address/0xe1dffcbe4e22b813f26d2106d943c102e7cab87e#code) ends disputes in a VM that reads blob values from [this oracle](https://etherscan.io/address/0x1e1d73536a081ef2f355d29794547a9770aeb1e0#code); the chain [posts blobs](https://etherscan.io/tx/0x4354fb70de13751c864c6f7d719046ff246d68868f4074de8908b5c5f3c8d2bf).
- Its owner, [a Safe](https://etherscan.io/address/0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d) that needs 3 of 6 signatures, is also the only challenger and can set another game contract.

## Reviewer notes

### Mechanism

Batches arrive as blobs. The fault-proof program asks for blob values by commitment and point; PreimageOracle stores the claimed value once precompile 0x0a accepts its KZG opening, and nothing else checks it. With the setup's secret, an opening for any value passes, so the VM step that ends a dispute can support a false state. A settled game lets anyone prove a withdrawal against it; the portal then makes the withdrawal's call, and through the messenger the bridge releases its tokens. Only the proposer (0x2307278f, an ECDSA key) and the challenger (0xa4fb12d1, the owner's Safe) may play. So the opening matters when the Safe challenges; if it doesn't, the proposer's key alone wins.

### Checks

- eth_getCode at block 26,700,000: 2,059 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xe89f13c5ee4033b2d3cd76c9d6958efbfe26d3c2
- EIP-1967 admin slot at block 26,700,000: 0xd7405be7f3e63b094af6c7c23d5ee33fd82f872d
- Sourcify for 0xd5ec14a83b7d95be1e2ac12523e2dee12cbeea6c: verified, name Proxy
- Sourcify for 0xe89f13c5ee4033b2d3cd76c9d6958efbfe26d3c2: verified, name OptimismPortal2
- value at block 26,700,000: 4,534.38 ETH + 1 priced token = $7,070,719
- The dispute itself was not played: the run left the false state unanswered. World Chain, Mode, Zora and BOB were read together; Mode's and Zora's games name the program hash 0xdead, so no opening decides them.
- Guards, run: another account can't post a state. The guardian (0x09f7150d) blacklisting the game stops the withdrawal. Setting another game afterwards doesn't.
- Rated MEDIUM like its siblings: only a new program ends the blob path. Blobs can't be refused by a setting.
- Value: ETH and priced tokens of the portal and of the bridge 0x470458c9, as escrow. WLD has no approved price, so value.usd leaves out 824,115,172.52 WLD. Uniswap's pool 0x84182045 would have paid 42.0 WETH for all of it; other pools aren't counted.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-27: #5798: fixer checks added.
