---
id: bridgecontract-28e80e77-bls-signatures
format: 2
title: WGNK bridge releases funds on BLS12-381 group keys a quantum computer recovers
status: confirmed
severity: CRITICAL
justification: "A forged group key pays out and mints, and can keep the owner from ever closing the bridge or changing the key."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x28e80e7746def30dd5549b7e4b224bcab2271510#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc0ef863b1c566f82da3cd2dd083c6716963452bf"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Close the bridge now, while no epoch comes in, and send users to one that checks post-quantum signatures."
evidence_level: executed
checks:
- id: withdraw
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: BridgeContract.sol
  line: 1449
  has: "function withdraw(WithdrawalCommand calldata cmd) external nonReentrant onlyNormalOperation {"
  says: withdraw releases ETH or tokens on a signed command
  for: [what, evidence-1]
- id: sig
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: BridgeContract.sol
  line: 1480
  has: "if (!_verifyBLSSignature(groupKey, messageHash, cmd.signature)) {"
  says: the command needs the epoch group's BLS signature
  for: [what, evidence-1]
- id: pay
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: BridgeContract.sol
  line: 1497
  has: "IERC20(cmd.tokenContract).safeTransfer(cmd.recipient, cmd.amount);"
  says: a verified withdrawal pays the signed recipient
  for: [what, evidence-1]
- id: mint
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: BridgeContract.sol
  line: 1551
  has: "_mint(cmd.recipient, cmd.amount);"
  says: mintWithSignature mints WGNK on the same kind of signature
  for: [what, evidence-1]
- id: rotate
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: BridgeContract.sol
  line: 1426
  has: "require(_verifyTransitionSignature(prevGroupKeyStruct, newGroupKeyStruct, validationSig, epochId - 1), \"Invalid transition signature\");"
  says: a new epoch's key is accepted on the previous group's signature
  for: [notes]
- id: pairing
  bytecode: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  has: "600f6001600160a01b"
  says: the code calls the BLS12-381 pairing precompile 0x0f
  for: [what]
- id: no-proxy
  storage: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action]
- id: gonka-chain
  call: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  fn: "GONKA_CHAIN_ID()(bytes32)"
  is: "0x27c767b59757cbc34932bb1e316f012a7360878c0b48ddd99ea1db3e6b3a63fb"
  says: the bridge's source chain is the Gonka chain
  for: [notes]
- id: wrapped-gonka
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: BridgeContract.sol
  line: 1308
  has: 'constructor(bytes32 _gonkaChainId, bytes32 _ethereumChainId) ERC20("Wrapped Gonka", "WGNK") {'
  says: the contract is the WGNK token of the Gonka bridge
  for: [notes]
- id: no-supply
  call: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  fn: "totalSupply()(uint256)"
  is: 0
  says: no WGNK has been minted at the block
  for: [notes]
- id: "owner-hands-over"
  call: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  fn: "transferOwnership(address)()"
  args: ["0xca11bde05977b3631167028862be2a173976ca11"]
  from: "0xc0ef863b1c566f82da3cd2dd083c6716963452bf"
  is: []
  at: 26700000
  says: "the owner can hand its role to a contract"
  for:
  - justification
  - action
  - notes
- id: "owner-key-set"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  lines: [1346, 1349]
  has: ") external onlyOwner onlyAdminControl {"
  says: "while the bridge is closed, only the owner installs a group key"
  for:
  - justification
  - action
  - notes
- id: "owner-opens"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  line: 1381
  has: "function resetToNormalOperation() external onlyOwner onlyAdminControl {"
  says: "only the owner opens it again"
  for:
  - justification
  - action
  - notes
- id: "state-now"
  call: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  fn: "getCurrentState()(uint8)"
  is: 1
  at: 26716000
  says: "the bridge is open"
  for: [justification, action, notes]
- id: "latest-epoch"
  call: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  fn: "epochMeta()(uint64,uint64,uint8,uint120)"
  is: [262, 1778697383, 1, 0]
  at: 26716000
  says: "its latest key is of epoch 262, set in May 2026"
  for: [justification, action, notes]
- id: "idle-30-days"
  call: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  fn: "isTimeoutReached()(bool)"
  is: true
  at: 26716000
  says: "no epoch came in the 30 days before the block"
  for: [justification, action, notes]
- id: "owner-closes-now"
  call: "0x28e80e7746def30dd5549b7e4b224bcab2271510"
  fn: "checkAndHandleTimeout()()"
  args: []
  from: "0xc0ef863b1c566f82da3cd2dd083c6716963452bf"
  is: []
  at: 26716000
  says: "so the owner, like anyone, can close the bridge at once"
  for: [justification, action, notes]
- id: "close-needs-idle"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  lines: [1606, 1607]
  has: "if (block.timestamp - epochMeta.submissionTimestamp <= TIMEOUT_DURATION) {"
  says: "within 30 days of an epoch nobody can close it"
  for: [justification, action, notes]
- id: "any-stored-epoch"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  line: 1453
  has: "GroupKey memory groupKeyStruct = epochGroupKeys[cmd.epochId];"
  says: "while open, withdraw takes the key of any stored epoch, not only the latest"
  for: [notes, what]
- id: "route-run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/2e90895877ee49d74ca89296b3890e5380ada107/gonka-bridges/README.md"
  says: "on a fork, one new epoch from the latest key's holder stops the owner from closing the bridge or setting a key"
  for: [justification, action, notes]
- id: "signers-reset-clock"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  line: 1426
  has: "require(_verifyTransitionSignature(prevGroupKeyStruct, newGroupKeyStruct, validationSig, epochId - 1), \"Invalid transition signature\");"
  says: "whoever signs with the latest group key can submit a new epoch"
  for: [justification, action, notes]
- id: "clock-restarts"
  source: "0x972a7a92d92796a98801a8818bcf91f1648f2f68"
  file: "BridgeContract.sol"
  line: 1434
  has: "submissionTimestamp: uint64(block.timestamp),"
  says: "each new epoch starts the 30 days again"
  for: [justification, action, notes]
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x00000000000000000000000028e80e7746def30dd5549b7e4b224bcab2271510"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x7cd3c5f1705e27cf10e5d45c1bfd5d3d9413c074ad2e6fa4da70a4916dc96a75"
  says: "this contract's code hashes to this"
  for: [action, evidence-1, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000972a7a92d92796a98801a8818bcf91f1648f2f68"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x7cd3c5f1705e27cf10e5d45c1bfd5d3d9413c074ad2e6fa4da70a4916dc96a75"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [action, evidence-1, justification, notes, what]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and mintWithSignature check the epoch group's BLS12-381 signature (BridgeContract.sol:1480) before paying or minting; not a proxy, and the four copies hold 0 ETH and 0 WGNK."
  claims: "bb92e54e6df12a07c5c578367a739b12bff82356e7659622e8be21b2a6a42baa"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: 27 checks pass; the fork log shows one new epoch stops the owner closing the bridge or setting a key, and an older epoch key pays out while open."
  claims: "b529bcc4227c7561cfbd05ca60e5da44214a5859c4eb7a4af4b4cf33c744f748"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on name and code; Etherscan's page shows a Similar Match, which settles code: bytecode."
  claims: "795bc75d5e03c22362696c6f65047ea15a301f87857428a5d4fe2458f1a2850b"
related: []
---

## What happens

This bridge contract holds bridged ETH and tokens and mints its wrapped WGNK token on commands signed by an epoch's
BLS12-381 group key. A quantum computer recovers the group's secret key from its public key and signs withdrawals
and mints of anything.

## Evidence

- In the [source](https://eth.blockscout.com/address/0x28e80e7746def30dd5549b7e4b224bcab2271510?tab=contract), withdraw and mintWithSignature run `_verifyBLSSignature` against the epoch's group key, then pay or mint to the signed recipient.

## Reviewer notes

### Mechanism

withdraw (BridgeContract.sol 1449-1511) checks the epoch, the request id and the group's BLS signature over the
command, then sends ETH or tokens; mintWithSignature (1513-1559) mints WGNK the same way. submitGroupKey accepts the next
epoch's key on a transition signature by the previous group; setGroupKey (owner) works only in admin-control mode after
a timeout. Not a proxy. Four addresses run this identical code, each filed on its own. It still takes ETH in. Rated CRITICAL: a route that the forger can block is not a fix (the owner's census session, 2026-12-26).

No fix can be counted on. The owner can only install another BLS key, and only while the bridge is closed. It can close the bridge only after 30 days without a new epoch. Whoever holds the latest group key, a forger too, can submit an epoch and start the 30 days again. Run on a fork from block 26,716,000: after one such epoch the owner could neither close the bridge nor set a key. At that block the bridge had been idle since May, so anyone could close it; that chance ends with the next epoch. Users can take nothing out without the group's signature.

### Checks

- Etherscan shows source for 0x28e80e7746def30dd5549b7e4b224bcab2271510 only as a Similar Match of 0x972a7a92d92796a98801a8818bcf91f1648f2f68 (BridgeContract), which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Block 26,588,000: the source lines (Blockscout), the pairing marker, no implementation slot; the scaffold's value.
- Activity from XATU traces.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: both questions answered from the source and the chain: the group is the Gonka chain's validators. The contract is WGNK, "Wrapped Gonka", with GONKA_CHAIN_ID and ETHEREUM_CHAIN_ID fixed in the constructor; epoch 1's key is set by the owner through setGroupKey in admin-control mode, and later epochs are accepted on the previous group's transition signature. At block 26,588,000 every one of the four copies holds 0 ETH and has totalSupply 0, and at the head (26,595,831) still 0 ETH and 0 supply.
- 2026-12-09: confirmed at block 26,588,000: the signed withdraw and mint paths, the pairing marker, no implementation slot, no proxy and no WGNK supply; wording read for a classical BLS12-381 attacker.
- 2026-12-26: MEDIUM kept (the owner's census session, 2026-12-26: rate by design); the reason is now the owner's one-time-key route, run on a fork. Etherscan has the source of a contract with the same bytecode (0x972a7a92), so the code is marked bytecode.
- 2026-12-26: the census reader doubted the owner's route (#5633). Run again from the owner's real position, no time skipped: the owner can close the bridge today, and only while no epoch comes in. MEDIUM kept on that.
- 2026-12-26: MEDIUM to CRITICAL (step 3): the owner's one-time-key route counts only where nothing can block it, and a forger's own epochs block it (the owner's census session, #5633).
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
