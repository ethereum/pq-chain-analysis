---
id: multisigcold-eb0b836d-rotate-manager-before-migrating
format: 2
title: "Armed MultiSigCold clone: its manager keys must rotate before migrating"
status: confirmed
severity: INFORMATIONAL
justification: "Signed changes stop only once two of three managers move to real code; until then two can replace a key."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-29
block: 26734881
contract:
  address: "0xeb0b836dd414b26f45001899bc1832fcbd092e7b"
  name: "MultiSigCold"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeb0b836dd414b26f45001899bc1832fcbd092e7b#code
  proxy_of: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  copies: 3
  family: 6bd9d641ffcdd4229c3db0eda7725aa5
  upgradeable: "no"
  admin: "0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Before a manager's account takes real code, have two managers add its new account."
evidence_level: executed
checks:
- id: code
  code: "0xeb0b836dd414b26f45001899bc1832fcbd092e7b"
  is: contract
  bytes: 45
  says: "the address is an EIP-1167 clone, not an empty account"
  for: [what, notes]
- id: managers
  call: "0xeb0b836dd414b26f45001899bc1832fcbd092e7b"
  fn: getManagerInfo()(uint,uint,address[])
  is: ["2", "86400", ["0x06477c030faac90367a6adc7b88b32f470e3160e", "0x0b29c7ec546b21970e71d48f6e125c1ade01ce77", "0xc2deade7d5375fc577e949a4096492f8c7186abd"]]
  says: "the clone's manager list holds three accounts with a 2-of-3 threshold at the block"
  for: [what, evidence-2, justification]
- id: owner
  call: "0xeb0b836dd414b26f45001899bc1832fcbd092e7b"
  fn: owner()(address)
  is: "0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8"
  says: "the owner is the AgentFactory, which can only initialize the clone once"
  for: [notes]
- id: manager-1-code
  code: "0x06477c030faac90367a6adc7b88b32f470e3160e"
  is: empty
  says: "the first manager is a plain account"
  for: [what, evidence-2]
- id: manager-2-code
  code: "0x0b29c7ec546b21970e71d48f6e125c1ade01ce77"
  is: empty
  says: "the second manager is a plain account"
  for: [what, evidence-2]
- id: manager-3-code
  code: "0xc2deade7d5375fc577e949a4096492f8c7186abd"
  is: empty
  says: "the third manager is a plain account"
  for: [what, evidence-2]
- id: recovery
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSig.sol
  lines: [227, 232]
  has: "if (currentOwner != managers[j]) revert InvalidSignature();"
  says: "each recovered signer must match a stored manager"
  for: [what, evidence-1]
- id: replace
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSig.sol
  lines: [134, 137]
  has: "_consumeMultisig(signatures"
  says: "addManager needs the current managers' signatures, so the set replaces a migrated key"
  for: [what, action, evidence-3]
- id: replace-rm
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSig.sol
  lines: [157, 159]
  has: "_consumeMultisig(signatures"
  says: "rmManager needs the current managers' signatures too"
  for: [action, evidence-3, notes]
- id: two-sign
  call: "0xeb0b836dd414b26f45001899bc1832fcbd092e7b"
  data: "0x2b8b1990000000000000000000000000fffffffffffffffffffffffffffffffffffffffe0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c41dc96576f29a39fb4921e358aad1fe536845b566e7192ee38512c570766aa7c8495ecbfc050ef2905a2455f393030accf307c5de117830007d81d755f5e35fb2000000000000000000000000000000000000000000000000000000006b3373fb001c58e4e742fe0ed7ae8085612ad4a3da7eacbb4f9a4c4a7fd9e69f53b74e78fbbd2961f82f94d9cc448c06bc44cd312ce58cd677dcc8d6f36ffece59ce26eb37d9000000000000000000000000000000000000000000000000000000006b3373fb011b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xeb0b836dd414b26f45001899bc1832fcbd092e7b":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x00000000000000000000000003a1bba60b5aa37094cf16123add674c01589488"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x00000000000000000000000004929bb86076e09f248b254931491e361d3b4e54"
  is: "0x"
  says: "with test keys in two managers' places, two signatures add a manager, whoever sends them"
  for: [what, justification, action, evidence-3, notes]
- id: one-signs
  call: "0xeb0b836dd414b26f45001899bc1832fcbd092e7b"
  data: "0x2b8b1990000000000000000000000000fffffffffffffffffffffffffffffffffffffffe0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c41dc96576f29a39fb4921e358aad1fe536845b566e7192ee38512c570766aa7c8495ecbfc050ef2905a2455f393030accf307c5de117830007d81d755f5e35fb2000000000000000000000000000000000000000000000000000000006b3373fb001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xeb0b836dd414b26f45001899bc1832fcbd092e7b":
      stateDiff:
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85b": "0x00000000000000000000000003a1bba60b5aa37094cf16123add674c01589488"
        "0xc2575a0e9e593c00f959f8c92f12db2869c3395a3b0502d05e2516446f71f85c": "0x00000000000000000000000004929bb86076e09f248b254931491e361d3b4e54"
  reverts: true
  says: "one signature with an empty second one is refused"
  for: [what, justification, notes]
- id: real-managers
  call: "0xeb0b836dd414b26f45001899bc1832fcbd092e7b"
  data: "0x2b8b1990000000000000000000000000fffffffffffffffffffffffffffffffffffffffe0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c41dc96576f29a39fb4921e358aad1fe536845b566e7192ee38512c570766aa7c8495ecbfc050ef2905a2455f393030accf307c5de117830007d81d755f5e35fb2000000000000000000000000000000000000000000000000000000006b3373fb001c58e4e742fe0ed7ae8085612ad4a3da7eacbb4f9a4c4a7fd9e69f53b74e78fbbd2961f82f94d9cc448c06bc44cd312ce58cd677dcc8d6f36ffece59ce26eb37d9000000000000000000000000000000000000000000000000000000006b3373fb011b00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts_with: "0x8baa579f"
  says: "with the real managers stored, the same signatures are refused (InvalidSignature)"
  for: [what, evidence-1, notes]
- id: loop
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSig.sol
  lines: [227, 227]
  has: "for (uint i; i < managerNumber; ++i)"
  says: "only as many signatures as the threshold are read, so any two managers do"
  for: [what, justification, evidence-1]
- id: cold-pool
  call: "0xac8eb6d2d22a60e284ed19b4ed8037da209fafdb"
  fn: owner()(address)
  is: "0xeb0b836dd414b26f45001899bc1832fcbd092e7b"
  says: "the clone's cold pool obeys the clone"
  for: [what, notes]
- id: cold-pool-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xac8eb6d2d22a60e284ed19b4ed8037da209fafdb"]
  is: 0
  says: "the cold pool holds no ETH"
  for: [notes]
- id: hot-pool-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x1ec14cb36f04bc2d30d5780b3b8ed564c4b775a5"]
  is: 0
  says: "the hot pool holds no ETH"
  for: [notes]
- id: direct
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSig.sol
  lines: [79, 80]
  has: "_requireManagerAt(_index)"
  says: "a manager sets an operator by a direct call, without a signature"
  for: [notes]
- id: never-signed
  call: "0xeb0b836dd414b26f45001899bc1832fcbd092e7b"
  fn: nonce()(uint256)
  is: 0
  says: "the managers have never signed anything here"
  for: [notes]
- id: own-pools
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSigCold.sol
  line: 14
  has: "商户冷池多签"
  says: "the source calls it a merchant's cold-pool multisig: the pools are the merchant's"
  for: [what, notes]
- id: payout-unsigned
  source: "0x48182cd3643849aef7ab12b13e92ebb8f002ed1c"
  file: MultiSigCold.sol
  lines: [289, 290]
  has: "_checkOperator(msg.sender);"
  says: "moving money from the cold to the hot pool checks an operator, no signature"
  for: [notes]
- id: hot-pool-owner
  call: "0x1ec14cb36f04bc2d30d5780b3b8ed564c4b775a5"
  fn: owner()(address)
  is: "0x72d1cd2b9a53df0f874ffc0b89d904ac00b3ce52"
  says: "the hot pool obeys a separate multisig"
  for: [notes]
- id: cold-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xac8eb6d2d22a60e284ed19b4ed8037da209fafdb"]
  is: 0
  says: "the cold pool holds no USDT"
  for: [notes]
- id: hot-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1ec14cb36f04bc2d30d5780b3b8ed564c4b775a5"]
  is: 0
  says: "the hot pool holds no USDT"
  for: [notes]
- id: cold-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xac8eb6d2d22a60e284ed19b4ed8037da209fafdb"]
  is: 0
  says: "the cold pool holds no USDC"
  for: [notes]
- id: hot-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1ec14cb36f04bc2d30d5780b3b8ed564c4b775a5"]
  is: 0
  says: "the hot pool holds no USDC"
  for: [notes]
- id: cold-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0xac8eb6d2d22a60e284ed19b4ed8037da209fafdb"]
  is: 0
  says: "the cold pool holds no DAI"
  for: [notes]
- id: hot-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x1ec14cb36f04bc2d30d5780b3b8ed564c4b775a5"]
  is: 0
  says: "the hot pool holds no DAI"
  for: [notes]
sources:
- who: "skylenet:T-01a2c0e9-501b-722c-837f-76793daccede"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "fixed: only the managers' signatures are checked here, and every signed function configures the managers' own pools. The pools are the merchant's whose managers sign; no payout and no user's claim needs a signature, so nobody but the managers loses."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 live plain-key managers (getManagerInfo, code reads); MultiSig.sol 227-232 compares ecrecover with managers; addManager 134-137 replay passes with two test keys, refuses one"
  claims: "dca3d8277c0c116fe88fcbf5299ebcd9de3ed4db2cfeebe1bf8ab0ccae4d7415"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Asks met: the `fixed:` note and Mechanism now rest on the managers' own pools (own-pools, payout-unsigned, hot-pool-owner, zero balances). PQ-17 INFORMATIONAL liveness, no unfixed, fixed/."
  claims: "76bd981eeb2a2df719ea2f55020e0d26d3b2c0244205a7bf6b0ad1380d9c64bf"
related: []
---

## What happens

This contract sets the rules for a payment business's cold and hot pools. Its signed changes, such as a new pool or manager, need ECDSA signatures from two of three managers. Once two of them have moved to real code, no change of that kind passes and nobody can replace a manager.

## Evidence

- [MultiSigCold's check](https://etherscan.io/address/0x48182cd3643849aef7ab12b13e92ebb8f002ed1c#code) recovers each signer and compares it with the stored manager list (MultiSig.sol 227-232).
- [The clone's state](https://etherscan.io/address/0xeb0b836dd414b26f45001899bc1832fcbd092e7b) has three managers with a 2-of-3 threshold at block 26,734,881; each manager account has no code.
- [addManager](https://etherscan.io/address/0x48182cd3643849aef7ab12b13e92ebb8f002ed1c#code) needs two managers' signatures (MultiSig.sol 134-137). Two others can still replace one migrated key; a second migrated key ends that.

## Reviewer notes

### Mechanism

The 45-byte EIP-1167 clone delegatecalls MultiSigCold at 0x48182cd3 and keeps its own manager list. verifyMultiSigSignature reads as many signatures as the threshold (two), recovers each with ecrecover and compares it with the stored manager it names. So one migrated manager of three stops nothing: the other two still sign. Once two have real code, every function that needs the managers' signatures fails, addManager and rmManager included. Three settings stay open to one manager's direct call: setOperator, setAssetPaused and the helper's token list.

addManager works with three managers; rmManager needs more than three, so a replacement adds the new account first. No sender is checked. The owner, AgentFactory, could only seed the list once (initManagers). The pools' payouts (balFundsToProHot) need no signature. Covered by the amended EIP-8151: the signed functions only configure the managers' own pools, no payout or user claim needs a signature, and so only the managers lose by a refused one.

### Checks

- eth_getCode at block 26,734,881: 45 bytes, an EIP-1167 clone of 0x48182cd3643849aef7ab12b13e92ebb8f002ed1c.
- getManagerInfo() at block 26,734,881: 2, 86400, and the three manager addresses in the header checks; each has empty code.
- owner() at block 26,734,881: 0xa4cc882f50d98a1a8866170b0195c97b22f1d2e8 (AgentFactory, verified).
- Sourcify source of the implementation: MultiSig.sol 227-232 (recovery compare), 134-137 and 157-159 (manager replacement by multisig); MultiSigCold.sol 95 (initManagers is owner-only).
- Sibling clones of the same implementation: 0x82d891b7 has a review row in reader-88; 0xe5cf33ae is filed separately in this task.
- Found by the #6383 code-hash search of #6305's multisigcold removal: the removal's "no key is set" reason fails at this armed clone.
- value at block 26,734,881: 0.00 ETH + 0 priced tokens = $0. Its pools 0xac8eb6d2d22a60e284ed19b4ed8037da209fafdb (cold) and 0x1ec14cb36f04bc2d30d5780b3b8ed564c4b775a5 (hot) hold no ETH, USDT, USDC or DAI either. No operator is set, and the managers have never signed here.
- The runs with test keys put two of them in the manager list (slot 3) and leave the third manager as stored.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26734881.
- 2026-12-29: found by the #6383 copy search of #6305's multisigcold removal; the clone is armed, so the removal's reason does not hold here.
- 2026-12-29: confirmed by a second reader (#6444). Corrected: one migrated manager stops nothing, because two of three sign; it takes two. The replacement was run. Covered by the amended EIP-8151, which is why it moves to fixed/.
- 2026-12-29: the reason it is covered is reworded after the census's reading (#6455): the money is the managers' own. Checks added for the pools.
