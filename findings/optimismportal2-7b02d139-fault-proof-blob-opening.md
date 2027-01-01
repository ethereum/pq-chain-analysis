---
id: optimismportal2-7b02d139-fault-proof-blob-opening
format: 2
title: "Boba's portal pays out if a forged blob opening wins a dispute"
status: confirmed
severity: MEDIUM
justification: "A forged blob opening can win a dispute; the owner's Safe can set another game, but a blob-free one must be built."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7b02d13904d8e6e0f0efaf756ab14cb0ff21ee7e"
  name: "OptimismPortal2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7b02d13904d8e6e0f0efaf756ab14cb0ff21ee7e#code
  proxy_of: "0xe89f13c5ee4033b2d3cd76c9d6958efbfe26d3c2"
  copies: 11
  family: '0x8352c8b920e2d04c4d91ca0607b4ebd7346f6219f040958ed8b431c00ff5ac14'
  upgradeable: "yes"
  admin: "0x6e598cec2701ffaa3c06175dc3af0317a749a0dc"
value:
  usd: 3152981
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
  call: "0x7b02d13904d8e6e0f0efaf756ab14cb0ff21ee7e"
  fn: "respectedGameType()(uint32)"
  is: 1
  says: "the portal accepts dispute games of type 1"
  for: [what, notes]
- id: game
  call: "0xf45a5f1e36fcea3cc830a98c6c3c5cea7d6af852"
  fn: "gameImpls(uint32)(address)"
  args: [1]
  is: "0xe1dffcbe4e22b813f26d2106d943c102e7cab87e"
  says: "games of that type run this contract"
  for: [what, evidence-2, notes]
- id: chain
  call: "0x85a0d7ec18fdfe1c5a03be7fb9dec45e09027976"
  fn: "l2ChainId()(uint256)"
  is: 288
  says: "a recent game is for chain 288, Boba"
  for: [what, notes]
- id: vm
  call: "0x85a0d7ec18fdfe1c5a03be7fb9dec45e09027976"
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
  call: "0x85a0d7ec18fdfe1c5a03be7fb9dec45e09027976"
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
  call: "0x85a0d7ec18fdfe1c5a03be7fb9dec45e09027976"
  fn: "proposer()(address)"
  is: "0xf115011037999b39f0f89a40722ac8887a5f0515"
  says: "the one account that can post a state"
  for: [what, evidence-3, notes]
- id: proposer-key
  code: "0xf115011037999b39f0f89a40722ac8887a5f0515"
  is: "empty"
  says: "the proposer is an account without code, so an ECDSA key"
  for: [what, notes]
- id: challenger
  call: "0x85a0d7ec18fdfe1c5a03be7fb9dec45e09027976"
  fn: "challenger()(address)"
  is: "0x67b2426fb1ba42c6168e53e1e40e116a4e963d60"
  says: "the one account that can challenge it, also a plain account"
  for: [evidence-3, notes]
- id: blob-batch
  tx: "0xfe303db4ed2f206186a568d49854024d946f08f688ed6071f8d9e082e9e7c5e2"
  to: "0xfff0000000000000000000000000000000000288"
  ok: true
  says: "one of the batcher's blob batches just before the block"
  for: [what, evidence-2, notes]
- id: batcher
  call: "0x158fd5715f16ac1f2dc959a299b383aaaf9b59eb"
  fn: "batcherHash()(bytes32)"
  is: "0x000000000000000000000000a4ed58737fc5c4861c33410c29ecb1e2af29d960"
  says: "the sender of that batch is the chain's batcher"
  for: [notes]
- id: eth-held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7b02d13904d8e6e0f0efaf756ab14cb0ff21ee7e"]
  is: 1164008495061878071089
  says: "the portal holds 1,164.01 ETH"
  for: [what, evidence-1, whose, notes]
- id: held-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdc1664458d2f0b6090bea60a8793a4e66c2f1c00"]
  is: 733721147013
  says: "the chain's bridge holds 733,721.15 USDC"
  for: [what, evidence-1, whose, notes]
- id: held-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdc1664458d2f0b6090bea60a8793a4e66c2f1c00"]
  is: 691853097
  says: "the chain's bridge holds 6.92 WBTC"
  for: [what, evidence-1, whose, notes]
- id: held-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdc1664458d2f0b6090bea60a8793a4e66c2f1c00"]
  is: 134707763441096799196869
  says: "the chain's bridge holds 134,707.76 DAI"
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
  call: "0xf45a5f1e36fcea3cc830a98c6c3c5cea7d6af852"
  fn: "owner()(address)"
  is: "0x56121a8612474c3eb65d69a3b871f284705b9bc4"
  says: "this Safe owns the factory that names the game contract"
  for: [justification, action, evidence-3]
- id: safe
  call: "0x56121a8612474c3eb65d69a3b871f284705b9bc4"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the Safe acts on 2 of 7 signatures"
  for: [evidence-3, notes]
- id: switch
  call: "0xf45a5f1e36fcea3cc830a98c6c3c5cea7d6af852"
  data: "0x14f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1dffcbe4e22b813f26d2106d943c102e7cab87e"
  from: "0x56121a8612474c3eb65d69a3b871f284705b9bc4"
  is: "0x"
  says: "the Safe sets the game contract in one call"
  for: [justification, action, evidence-3]
- id: switch-other
  call: "0xf45a5f1e36fcea3cc830a98c6c3c5cea7d6af852"
  data: "0x14f6b1a30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000e1dffcbe4e22b813f26d2106d943c102e7cab87e"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: guardian
  call: "0x7b02d13904d8e6e0f0efaf756ab14cb0ff21ee7e"
  fn: "guardian()(address)"
  is: "0x56121a8612474c3eb65d69a3b871f284705b9bc4"
  says: "the guardian, which can blacklist a game or pause"
  for: [notes]
- id: maturity
  call: "0x7b02d13904d8e6e0f0efaf756ab14cb0ff21ee7e"
  fn: "proofMaturityDelaySeconds()(uint256)"
  is: 604800
  says: "a withdrawal waits seven days after it is proven"
  for: [evidence-1, notes]
- id: clock
  call: "0x85a0d7ec18fdfe1c5a03be7fb9dec45e09027976"
  fn: "maxClockDuration()(uint64)"
  is: 302400
  says: "each side has 3.5 days to answer"
  for: [notes]
- id: payout-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/00b41231c9acb24d26a25d96691d6dd7fccce1e3/portal-payout/README.md"
  says: "the record of the fork run, with its script and output"
  for: [what, evidence-1, evidence-3, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Boba portal games read PreimageOracle KZG openings (:351); portal holds 1,164 ETH, bridge 733,721 USDC, 6.9 WBTC, 134,708 DAI; Safe 2/7 owns the factory and is guardian"
  claims: "0e5a925622d239d23e81c212ae48045ed0e6287c3922e3707ec3ec750367489e"
related: [preimageoracle-1e1d7353-fault-proof-blob-opening, safe-56121a86-admin-owner-keys]
---

## What happens

Boba's portal and bridge release 1,164 ETH, 733,721 USDC, 6.9 WBTC and 134,708 DAI on states its dispute games settle. Those games read batch data that counts once a KZG opening passes. With the KZG setup's secret and the proposer's key, a quantum attacker can defend a false state and take it all.

## Evidence

- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/00b41231c9acb24d26a25d96691d6dd7fccce1e3/portal-payout/README.md), a false state posted by the proposer's key stood unanswered, then paid out all but dust of the ETH and tokens.
- The [game](https://etherscan.io/address/0xe1dffcbe4e22b813f26d2106d943c102e7cab87e#code) ends disputes in a VM that reads blob values from [this oracle](https://etherscan.io/address/0x1e1d73536a081ef2f355d29794547a9770aeb1e0#code); the chain [posts blobs](https://etherscan.io/tx/0xfe303db4ed2f206186a568d49854024d946f08f688ed6071f8d9e082e9e7c5e2).
- Its owner, [a Safe](https://etherscan.io/address/0x56121a8612474c3eb65d69a3b871f284705b9bc4) that needs 2 of 7 signatures, can set another game contract.

## Reviewer notes

### Mechanism

Batches arrive as blobs. The fault-proof program asks for blob values by commitment and point; PreimageOracle stores the claimed value once precompile 0x0a accepts its KZG opening, and nothing else checks it. With the setup's secret, an opening for any value passes, so the VM step that ends a dispute can support a false state. A settled game lets anyone prove a withdrawal against it; the portal then makes the withdrawal's call, and through the messenger the bridge releases its tokens. Only the proposer (0xf1150110, an ECDSA key) and the challenger (0x67b2426f, a plain account) may play. So the opening matters when the challenger acts; if it doesn't, the proposer's key alone wins.

### Checks

- eth_getCode at block 26,700,000: 2,059 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xe89f13c5ee4033b2d3cd76c9d6958efbfe26d3c2
- EIP-1967 admin slot at block 26,700,000: 0x6e598cec2701ffaa3c06175dc3af0317a749a0dc
- Sourcify for 0x7b02d13904d8e6e0f0efaf756ab14cb0ff21ee7e: verified, name Proxy
- Sourcify for 0xe89f13c5ee4033b2d3cd76c9d6958efbfe26d3c2: verified, name OptimismPortal2
- value at block 26,700,000: 1,164.01 ETH + 1 priced token = $1,815,106
- The dispute itself was not played: the run left the false state unanswered. The portal's program hash is a real one, unlike the 0xdead placeholder of three chains.
- Guards, run: another account can't post a state. The guardian (0x56121a86) blacklisting the game stops the withdrawal. Setting another game afterwards doesn't.
- Rated MEDIUM like its siblings: only a new program ends the blob path. Blobs can't be refused by a setting.
- Value: ETH and priced tokens of the portal and of the bridge 0xdc166445, as escrow. The money is not counted twice: preimageoracle-1e1d7353 leaves this chain out.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
