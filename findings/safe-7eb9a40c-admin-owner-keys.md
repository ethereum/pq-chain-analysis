---
id: safe-7eb9a40c-admin-owner-keys
format: 2
title: "Three forged keys can empty two Enzyme funds after a week"
status: confirmed
severity: MEDIUM
justification: "Three forged keys take the funds after seven days; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  name: "Safe"
  project: 
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037#code
  proxy_of: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 16035359
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 172
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 203
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 329
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 331
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/Safe.sol"
  line: 315
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: erc1271-bytes
  selector: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  fn: "isValidSignature(bytes,bytes)"
  says: "the Safe code holds the isValidSignature(bytes,bytes) selector"
  for: [action]
- id: erc1271-bytes32
  selector: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the Safe code holds no isValidSignature(bytes32,bytes) selector"
  for: [action]
- id: swap
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/base/OwnerManager.sol"
  line: 99
  has: "function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {"
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  file: "contracts/common/SelfAuthorized.sol"
  line: 10
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  fn: "getOwners()(address[])"
  is: ["0xd9249dd1ea6ef42612cacf17889326dc1d67669b", "0x91cd2bdbc6c9b4a4263895b09eef303221ec30fd", "0x6e500d3c8e294870cb1379c32aa0cea613a8f721", "0xb22a1e99b9d56645e6ff72c12dbbc0f3113084f9"]
  says: "its four owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xd9249dd1ea6ef42612cacf17889326dc1d67669b"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x91cd2bdbc6c9b4a4263895b09eef303221ec30fd"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x6e500d3c8e294870cb1379c32aa0cea613a8f721"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0xb22a1e99b9d56645e6ff72c12dbbc0f3113084f9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  fn: "nonce()(uint256)"
  is: 40
  says: "it has run 40 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  slot: "0x0"
  is: "0x00000000000000000000000041675c099f32341bf84bfc5382af534df5c7461a"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d9249dd1ea6ef42612cacf17889326dc1d67669b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d9249dd1ea6ef42612cacf17889326dc1d67669b000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: power-1
  call: "0x4f1c53f096533c04d8157efb6bca3eb22ddc6360"
  data: "0x4348ab6200000000000000000000000041713516b6a8f7a9e01806a4510f7cffb79677fe000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  is: "0x000000000000000000000000d88e19326540f41551540da5b0471b2fad8febd1"
  says: "the Safe can ask for settings without any trading rule"
  for: [what, evidence-2, justification, notes]
- id: power-1-stranger
  call: "0x4f1c53f096533c04d8157efb6bca3eb22ddc6360"
  data: "0x4348ab6200000000000000000000000041713516b6a8f7a9e01806a4510f7cffb79677fe000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: held-0-0
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x41713516b6a8f7a9e01806a4510f7cffb79677fe"]
  is: 5191555885200
  says: "contract 0x41713516 holds 5,191,556 USDC"
  for: [evidence-3, notes]
- id: held-1-0
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x58783f682bd1ea0d11e1187e28445d3185b6a173"]
  is: 3703300438268
  says: "contract 0x58783f68 holds 3,703,300 USDC"
  for: [evidence-3, notes]
- id: taken-over
  call: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  data: "0x6a7612020000000000000000000000004f1c53f096533c04d8157efb6bca3eb22ddc636000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000e44348ab6200000000000000000000000041713516b6a8f7a9e01806a4510f7cffb79677fe000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33b42dbea16b73c66c1b6604b809372410d390a3dec6743f71ab38fa7b6b55842736fdbc21da05bc8a764e08e300aafaf6653a379c5d90548137ba5d129218eb31bc24de32e4125d7b241f790fa82383412fbd0a1526182d196553a624aa707d1cb1015aee5578dbaeaa9aa91b4bfc42dc96dcfb797b86eb460c5351e65a81db9231c7e2047e909f9480063ff9b037fcc764903c4ddab8f474d85581329db211243d63ef8578ba5e362ea2a8ca7cd06957314401ef9b5d50e15a67ceeb48a31e97e011c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys as owners, it gives the first of these orders"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  data: "0x6a7612020000000000000000000000004f1c53f096533c04d8157efb6bca3eb22ddc636000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000e44348ab6200000000000000000000000041713516b6a8f7a9e01806a4510f7cffb79677fe000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c33b42dbea16b73c66c1b6604b809372410d390a3dec6743f71ab38fa7b6b55842736fdbc21da05bc8a764e08e300aafaf6653a379c5d90548137ba5d129218eb31bc24de32e4125d7b241f790fa82383412fbd0a1526182d196553a624aa707d1cb1015aee5578dbaeaa9aa91b4bfc42dc96dcfb797b86eb460c5351e65a81db9231c7e2047e909f9480063ff9b037fcc764903c4ddab8f474d85581329db211243d63ef8578ba5e362ea2a8ca7cd06957314401ef9b5d50e15a67ceeb48a31e97e011c0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: one-short
  call: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  data: "0x6a7612020000000000000000000000004f1c53f096533c04d8157efb6bca3eb22ddc636000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000026000000000000000000000000000000000000000000000000000000000000000e44348ab6200000000000000000000000041713516b6a8f7a9e01806a4510f7cffb79677fe000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000823b42dbea16b73c66c1b6604b809372410d390a3dec6743f71ab38fa7b6b55842736fdbc21da05bc8a764e08e300aafaf6653a379c5d90548137ba5d129218eb31bc24de32e4125d7b241f790fa82383412fbd0a1526182d196553a624aa707d1cb1015aee5578dbaeaa9aa91b4bfc42dc96dcfb797b86eb460c5351e65a81db9231c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c8a5b32f5f2ae93fe434c9492988ec5162e672ba/multisig-power/fork/five-million.txt"
  says: "the run on a fork: three keys, and what leaves; one key fewer is refused"
  for: [what, evidence-3, justification, notes]
- id: key-7eb9-1-seen
  tx: "0x5d87e2739564f6746b473f06e6004cab06c00b125326b44d6312eb86fd2adfe4"
  to: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-7eb9-2-seen
  tx: "0x5d87e2739564f6746b473f06e6004cab06c00b125326b44d6312eb86fd2adfe4"
  to: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-7eb9-3-seen
  tx: "0x5d87e2739564f6746b473f06e6004cab06c00b125326b44d6312eb86fd2adfe4"
  to: "0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2cad3-def3-7759-9ac1-da1ff570de1f, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three of four owners, seven-day wait and settings power read; pinned run matches 8.9M USDC, 1,557 WETH and 521,558 UNI; whose reading not contradicted."
  claims: "1f3305c23745ab5b3af6ef841b567bf2365c752561eda30654f9e4e90747de0d"
- who: "skylenet:T-01a2cad3-def3-7759-9ac1-da1ff570de1f, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three of four owners, seven-day wait and settings power read; pinned run matches 8.9M USDC, 1,557 WETH and 521,558 UNI; Safe code asks only isValidSignature(bytes,bytes); whose not contradicted."
  claims: "f4a65a1848ffb93108755b038f8c37f6d07b762ad675b95a0aeceada915e78e7"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the action changed, to (bytes,bytes); singleton 0x41675c09 (1.4.1) and contract-owner (Safe.sol:315, same singleton) back it; no guard or module, swap-run works; MEDIUM stands."
  claims: "6239d4b0453a16926fb73b61eaa46cbdee46f95d4bb202afb5a90b915e357c53"
related: []
---

## What happens

This Safe manages two Enzyme funds that hold 8.9 million USDC, 1,557 WETH and 521,558 UNI of their investors. It obeys three of its four ECDSA keys. A quantum attacker who derives three gives the funds settings without trading rules and, seven days later, trades everything away to himself.

## Evidence

- [This Safe](https://etherscan.io/address/0x7eb9a40c39c0b8b2ef1ecb11a0238198915aa037) needs three of its four owners, all ECDSA keys. It has no guard or module.
- It owns [one fund](https://etherscan.io/address/0x41713516b6a8f7a9e01806a4510f7cffb79677fe) and [the other](https://etherscan.io/address/0x58783f682bd1ea0d11e1187e28445d3185b6a173), and [Enzyme](https://etherscan.io/address/0x4f1c53f096533c04d8157efb6bca3eb22ddc6360) lets an owner replace a fund's settings after seven days.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/c8a5b32f5f2ae93fe434c9492988ec5162e672ba/multisig-power/fork/five-million.txt), three forged keys take 8.9 million USDC, 1,557 WETH and 521,558 UNI. With one fewer, the Safe refuses.

## Reviewer notes

### Mechanism

Today the funds trade only through listed adapters, and a trade with another adapter was refused in the run. The owner can ask for new settings without that rule and switch to them after seven days. The forged owners then trade with an adapter of their own, which takes the tokens and gives nothing back.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is what the simulated runs took, or could take in full, in ETH and tokens with a price on chain, by the tool's own feeds. The Safe holds none of it. Cards of the contracts it reaches count the same money.
- The run gives each owner's approval from its own account, which stands for a forged signature. taken-over shows the same with ECDSA signatures by test keys in one call.
- Investors can redeem their shares during the seven days, if they notice.
- The Safe holds no shares of the funds.
- Each key-seen check names a transaction whose signatures show an owner's public key.

### History

- 2026-12-31: found by reading who controls the contracts that hold $1M or more (#209).
