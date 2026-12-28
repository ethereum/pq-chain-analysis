---
id: bridgecontract-f248d5ee-bls-signatures
format: 2
title: WGNK bridge releases funds on BLS12-381 group keys a quantum computer recovers
status: confirmed
severity: MEDIUM
justification: A recovered group key signs withdrawals and mints; the contract cannot change, so users move to a new one.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf248d5ee819f625c1955a906e8900dbea53c164b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf248d5ee819f625c1955a906e8900dbea53c164b#code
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
action: Deploy a bridge that checks post-quantum signatures and move the funds; new BLS group keys do not help.
evidence_level: bytecode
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
  bytecode: "0xf248d5ee819f625c1955a906e8900dbea53c164b"
  has: "600f6001600160a01b"
  says: the code calls the BLS12-381 pairing precompile 0x0f
  for: [what]
- id: no-proxy
  storage: "0xf248d5ee819f625c1955a906e8900dbea53c164b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not an EIP-1967 proxy
  for: [justification, action]
- id: gonka-chain
  call: "0xf248d5ee819f625c1955a906e8900dbea53c164b"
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
  call: "0xf248d5ee819f625c1955a906e8900dbea53c164b"
  fn: "totalSupply()(uint256)"
  is: 0
  says: no WGNK has been minted at the block
  for: [notes]
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000f248d5ee819f625c1955a906e8900dbea53c164b"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x7cd3c5f1705e27cf10e5d45c1bfd5d3d9413c074ad2e6fa4da70a4916dc96a75"
  says: "this contract's code hashes to this"
  for: [evidence-1, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000972a7a92d92796a98801a8818bcf91f1648f2f68"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0x7cd3c5f1705e27cf10e5d45c1bfd5d3d9413c074ad2e6fa4da70a4916dc96a75"
  says: "so does the code of the contract the source lines are read at: the same code"
  for: [evidence-1, notes, what]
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
  claims: "b5d955c288278aba645d6dbaba8eee2d5d4d4f71de8a1a7a2111f72b611e3493"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim and check holds; the local read (Routescan) serves the Similar-Match twin and disagrees on name and code; Etherscan's page shows a Similar Match, which settles code: bytecode."
  claims: "dafd6db75770a3f1bc1858efaa14d71edc871b9c5cbc20463815a4a192774af0"
related: []
---

## What happens

This bridge contract holds bridged ETH and tokens and mints its wrapped WGNK token on commands signed by an epoch's
BLS12-381 group key. A quantum computer recovers the group's secret key from its public key and signs withdrawals
and mints of anything.

## Evidence

- In the [verified source](https://eth.blockscout.com/address/0xf248d5ee819f625c1955a906e8900dbea53c164b?tab=contract), withdraw and mintWithSignature run `_verifyBLSSignature` against the epoch's group key, then pay or mint to the signed recipient.

## Reviewer notes

### Mechanism

withdraw (BridgeContract.sol 1449-1511) checks the epoch, the request id and the group's BLS signature over the
command, then sends ETH or tokens; mintWithSignature (1513-1559) mints WGNK the same way. submitGroupKey accepts the next
epoch's key on a transition signature by the previous group; setGroupKey (owner) works only in admin-control mode after
a timeout. Not a proxy. Four addresses run this identical code, each filed on its own. Rated MEDIUM: a new
deployment users move to; it holds nothing at the block.

### Checks

- Etherscan shows source for 0xf248d5ee819f625c1955a906e8900dbea53c164b only as a Similar Match of 0x972a7a92d92796a98801a8818bcf91f1648f2f68 (BridgeContract), which is verified. The two codes are the same (`same-code`, `same-code-twin`), so the source lines are read there.
- Block 26,588,000: the source lines (Blockscout), the pairing marker, no implementation slot; the scaffold's value.
- Activity from XATU traces.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: both questions answered from the source and the chain: the group is the Gonka chain's validators. The contract is WGNK, "Wrapped Gonka", with GONKA_CHAIN_ID and ETHEREUM_CHAIN_ID fixed in the constructor; epoch 1's key is set by the owner through setGroupKey in admin-control mode, and later epochs are accepted on the previous group's transition signature. At block 26,588,000 every one of the four copies holds 0 ETH and has totalSupply 0, and at the head (26,595,831) still 0 ETH and 0 supply.
- 2026-12-09: confirmed at block 26,588,000: the signed withdraw and mint paths, the pairing marker, no implementation slot, no proxy and no WGNK supply; wording read for a classical BLS12-381 attacker.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
