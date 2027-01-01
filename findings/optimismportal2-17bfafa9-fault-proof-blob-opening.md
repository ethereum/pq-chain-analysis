---
id: optimismportal2-17bfafa9-fault-proof-blob-opening
format: 2
title: "Zircuit's portal pays out if a forged blob opening wins a dispute"
status: confirmed
severity: MEDIUM
justification: "A forged blob opening can win a dispute; the owner's Safe can set another game, but a blob-free one must be built."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1"
  name: "OptimismPortal2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1#code
  proxy_of: "0xb20b23af6071405c37ddda0c0640e8ebb7899645"
  copies: 14
  family: '0xfa4b463e4752a7ba51c244c04e3574e796f023c361bf0a6f8673e53bdbd03f6e'
  upgradeable: "yes"
  admin: "0x3a317fcee068868be7628efb233170df2dd5b71d"
value:
  usd: 1698800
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
  call: "0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1"
  fn: "respectedGameType()(uint32)"
  is: 1
  says: "the portal accepts dispute games of type 1"
  for: [what, notes]
- id: game
  call: "0x6b9e81504e961a9cdf81a06e916720fb4c273e90"
  fn: "gameImpls(uint32)(address)"
  args: [1]
  is: "0xe1dffcbe4e22b813f26d2106d943c102e7cab87e"
  says: "games of that type run this contract"
  for: [what, evidence-2, notes]
- id: chain
  call: "0x39a002ca9ff5b77ec696740954732f1171eb1665"
  fn: "l2ChainId()(uint256)"
  is: 48900
  says: "a recent game is for chain 48900, Zircuit"
  for: [what, notes]
- id: vm
  call: "0x39a002ca9ff5b77ec696740954732f1171eb1665"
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
  call: "0x39a002ca9ff5b77ec696740954732f1171eb1665"
  fn: "absolutePrestate()(bytes32)"
  is: "0x03682932cec7ce0a3874b19675a6bbc923054a7b321efc7d3835187b172494b6"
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
  call: "0x39a002ca9ff5b77ec696740954732f1171eb1665"
  fn: "proposer()(address)"
  is: "0x2d14057c3ad6b04a480b06da2356adcdf5ed97ee"
  says: "the one account that can post a state"
  for: [what, evidence-3, notes]
- id: proposer-key
  code: "0x2d14057c3ad6b04a480b06da2356adcdf5ed97ee"
  is: "empty"
  says: "the proposer is an account without code, so an ECDSA key"
  for: [what, notes]
- id: challenger
  call: "0x39a002ca9ff5b77ec696740954732f1171eb1665"
  fn: "challenger()(address)"
  is: "0x4a4962275df8c60a80d3a25faec5aa7de116a746"
  says: "the challenger is the owner's Safe"
  for: [evidence-3, notes]
- id: blob-batch
  tx: "0x9cc6fd62a2d18c84c455f724d50a8381cbe8bdf53f63d260a273aefcece018b5"
  to: "0xff00000000000000000000000000000000048900"
  ok: true
  says: "one of the batcher's blob batches just before the block"
  for: [what, evidence-2, notes]
- id: batcher
  call: "0x30f82a1ca89226e8b8815d6ebb728e3b18a428ff"
  fn: "batcherHash()(bytes32)"
  is: "0x000000000000000000000000cf8225801df6ef90ad3bc86808f574403a309de8"
  says: "the sender of that batch is the chain's batcher"
  for: [notes]
- id: eth-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xe8d6969ffc224ccb695b7108cce3a0b2d1c9070e"]
  is: 746307701730983027205
  says: "its lockbox holds 746.31 ETH"
  for: [what, evidence-1, whose, notes]
- id: lockbox
  call: "0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1"
  fn: "ethLockbox()(address)"
  is: "0xe8d6969ffc224ccb695b7108cce3a0b2d1c9070e"
  says: "the portal keeps its ETH in this lockbox"
  for: [what, evidence-1, notes]
- id: held-zrc
  call: "0xfd418e42783382e86ae91e445406600ba144d162"
  fn: "balanceOf(address)(uint256)"
  args: ["0x386b76d9ca5f5fb150b6bfb35cf5379b22b26dd8"]
  is: 2834130028889012661558349761
  says: "the chain's bridge holds 2,834,130,028.89 ZRC"
  for: [what, evidence-1, whose, notes]
- id: held-weeth
  call: "0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee"
  fn: "balanceOf(address)(uint256)"
  args: ["0x386b76d9ca5f5fb150b6bfb35cf5379b22b26dd8"]
  is: 186594484163432466923
  says: "the chain's bridge holds 186.59 weETH"
  for: [what, evidence-1, whose, notes]
- id: held-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x386b76d9ca5f5fb150b6bfb35cf5379b22b26dd8"]
  is: 113514146996
  says: "the chain's bridge holds 113,514.15 USDT"
  for: [what, evidence-1, whose, notes]
- id: held-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x386b76d9ca5f5fb150b6bfb35cf5379b22b26dd8"]
  is: 197940504
  says: "the chain's bridge holds 1.98 WBTC"
  for: [what, evidence-1, whose, notes]
- id: pays
  source: "0xb20b23af6071405c37ddda0c0640e8ebb7899645"
  file: src/L1/OptimismPortal2.sol
  line: 627
  has: "bool success = SafeCall.callWithMinGas(_tx.target, _tx.gasLimit, _tx.value, _tx.data);"
  says: "the portal makes the withdrawal's call, with its ETH"
  for: [what, evidence-1, notes]
- id: valid
  source: "0xb20b23af6071405c37ddda0c0640e8ebb7899645"
  file: src/L1/OptimismPortal2.sol
  line: 702
  has: "if (!anchorStateRegistry.isGameClaimValid(disputeGameProxy)) {"
  says: "only against a game that stands"
  for: [notes]
- id: factory-owner
  call: "0x6b9e81504e961a9cdf81a06e916720fb4c273e90"
  fn: "owner()(address)"
  is: "0x4a4962275df8c60a80d3a25faec5aa7de116a746"
  says: "this Safe owns the factory that names the game contract"
  for: [justification, action, evidence-3]
- id: safe
  call: "0x4a4962275df8c60a80d3a25faec5aa7de116a746"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the Safe acts on 4 of 11 signatures"
  for: [evidence-3, notes]
- id: switch
  call: "0x6b9e81504e961a9cdf81a06e916720fb4c273e90"
  data: "0x14f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1dffcbe4e22b813f26d2106d943c102e7cab87e"
  from: "0x4a4962275df8c60a80d3a25faec5aa7de116a746"
  is: "0x"
  says: "the Safe sets the game contract in one call"
  for: [justification, action, evidence-3]
- id: switch-other
  call: "0x6b9e81504e961a9cdf81a06e916720fb4c273e90"
  data: "0x14f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1dffcbe4e22b813f26d2106d943c102e7cab87e"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: guardian
  call: "0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1"
  fn: "guardian()(address)"
  is: "0x4a4962275df8c60a80d3a25faec5aa7de116a746"
  says: "the guardian, which can blacklist a game or pause"
  for: [notes]
- id: maturity
  call: "0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1"
  fn: "proofMaturityDelaySeconds()(uint256)"
  is: 604800
  says: "a withdrawal waits seven days after it is proven"
  for: [evidence-1, notes]
- id: clock
  call: "0x39a002ca9ff5b77ec696740954732f1171eb1665"
  fn: "maxClockDuration()(uint64)"
  is: 302400
  says: "each side has 3.5 days to answer"
  for: [notes]
- id: payout-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/00b41231c9acb24d26a25d96691d6dd7fccce1e3/portal-payout/README.md"
  says: "the record of the fork run, with its script and output"
  for: [what, evidence-1, evidence-3, justification, notes]
- {"id": "safe-mode", "call": "0x470d87b1dae09a454a43d1fd772a561a03276ab7", "fn": "owner()(address)", "is": "0x4a4962275df8c60a80d3a25faec5aa7de116a746", "says": "the same Safe owns Mode's proxy admin", "for": ["notes"]}
- {"id": "safe-zora", "call": "0xd4ef175b9e72caee9f1fe7660a6ec19009903b49", "fn": "owner()(address)", "is": "0x4a4962275df8c60a80d3a25faec5aa7de116a746", "says": "the same Safe owns Zora's proxy admin", "for": ["notes"]}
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
  note: "tools/verify_card.py, another model, from --prepare: Zircuit portal games read PreimageOracle KZG openings (:351); lockbox holds 746 ETH, bridge 2.83B ZRC, 187 weETH; Safe 4/11 is challenger, guardian and factory owner"
  claims: "8334c7d1aa7bffa9634d16bf6d1a207003699ff639eef1f34f477af4711654e4"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 31 checks hold; the new owner() reads show the Safe 0x4a496227 owns Mode's and Zora's proxy admins, as the notes say"
  claims: "017825d3cb2bc0a7585b3a626755729e91e0054a5f2dfbd682264c585e2ecf24"
related:
- preimageoracle-1e1d7353-fault-proof-blob-opening
---

## What happens

Zircuit's portal and bridge release 746 ETH, 2.83 billion ZRC, 187 weETH and more on states its dispute games settle. Those games read batch data that counts once a KZG opening passes. With the KZG setup's secret and the proposer's key, a quantum attacker can defend a false state and take it all.

## Evidence

- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/00b41231c9acb24d26a25d96691d6dd7fccce1e3/portal-payout/README.md), a false state posted by the proposer's key stood unanswered, then paid out all but dust of the ETH and tokens.
- The [game](https://etherscan.io/address/0xe1dffcbe4e22b813f26d2106d943c102e7cab87e#code) ends disputes in a VM that reads blob values from [this oracle](https://etherscan.io/address/0x1e1d73536a081ef2f355d29794547a9770aeb1e0#code); the chain [posts blobs](https://etherscan.io/tx/0x9cc6fd62a2d18c84c455f724d50a8381cbe8bdf53f63d260a273aefcece018b5).
- Its owner, [a Safe](https://etherscan.io/address/0x4a4962275df8c60a80d3a25faec5aa7de116a746) that needs 4 of 11 signatures, is also the only challenger and can set another game contract.

## Reviewer notes

### Mechanism

Batches arrive as blobs. The fault-proof program asks for blob values by commitment and point; PreimageOracle stores the claimed value once precompile 0x0a accepts its KZG opening, and nothing else checks it. With the setup's secret, an opening for any value passes, so the VM step that ends a dispute can support a false state. A settled game lets anyone prove a withdrawal against it; the portal then makes the withdrawal's call, and through the messenger the bridge releases its tokens. Only the proposer (0x2d14057c, an ECDSA key) and the challenger (0x4a496227, the owner's Safe) may play. So the opening matters when the challenger acts; if it doesn't, the proposer's key alone wins.

### Checks

- eth_getCode at block 26,700,000: 1,823 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xb20b23af6071405c37ddda0c0640e8ebb7899645
- EIP-1967 admin slot at block 26,700,000: 0x3a317fcee068868be7628efb233170df2dd5b71d
- Sourcify for 0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1: verified, name Proxy
- Sourcify for 0xb20b23af6071405c37ddda0c0640e8ebb7899645: verified, name OptimismPortal2
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- The dispute itself was not played: the run left the false state unanswered. The portal's program hash is a real one, unlike the 0xdead placeholder of three chains.
- Guards, run: another account can't post a state. The guardian (0x4a496227) blacklisting the game stops the withdrawal. Setting another game afterwards doesn't.
- Rated MEDIUM like its siblings: only a new program ends the blob path. Blobs can't be refused by a setting.
- Value: ETH and priced tokens of its lockbox and of the bridge 0x386b76d9, as escrow. ZRC has no approved price, so value.usd leaves out 2,834,130,028.89 ZRC. The money is not counted twice: preimageoracle-1e1d7353 leaves this chain out.
- The same Safe (0x4a496227, 4 of 11) acts for chain 190415 (HPP), Mode and Zora too: one group of signers has to make the fix on each.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: finder: checks added for facts the notes stated without one.
- 2026-12-31: the owner's Safe upgraded the portal in block 26,734,753 to a contract that marked one withdrawal as already paid, and in the same transaction back to the same code. The path, the games and the owner's powers read the same at block 26,752,100 (#209).
