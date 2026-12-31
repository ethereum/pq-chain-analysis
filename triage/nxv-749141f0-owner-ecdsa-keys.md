---
id: nxv-749141f0-owner-ecdsa-keys
format: 2
title: "Three forged owner keys take this wallet's ETH and its validators' stake"
status: candidate
severity: MEDIUM
justification: "Three forged keys take its ETH and its validators' stake; the owners can vote in code that checks other signatures."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108"
  name: "NXV"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108#code
  proxy_of: "0x1ddd5c586317d321aa99185011d2bc8d92209297"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 16938591
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Vote new wallet code in that checks post-quantum signatures, or move the money to a wallet that does."
evidence_level: executed
checks:
- id: slot0
  storage: '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000001ddd5c586317d321aa99185011d2bc8d92209297'
  says: slot 0 of this proxy holds the NXV singleton
  for:
  - proxy_of
  - notes
- id: delegate
  source: '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
  file: XMultiSigProxy.sol
  line: 35
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - proxy_of
  - evidence-3
  - notes
- id: ecdsa
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  says: every entry is recovered with ECDSA
  has: currentOwner = ecrecover(txHash, v, r, s);
  line: 169
  for:
  - what
  - evidence-1
  - justification
- id: ownercheck
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  says: each recovered address must be a stored owner, in ascending order
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
  line: 171
  for:
  - evidence-1
- id: no-approvehash
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: approveHash(bytes32)
  absent: true
  says: the singleton has no approveHash
  for:
  - what
- id: no-1271
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton has no final ERC-1271 function
  for:
  - what
- id: executor
  source: "0x1ddd5c586317d321aa99185011d2bc8d92209297"
  file: contracts/base/Executor.sol
  line: 28
  has: "if (operation == Enum.Operation.DelegateCall) {"
  says: "a signed transaction can be a delegatecall"
  for: [evidence-3, justification, action]
- id: new-code
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001e4620000715f395f5f620001e45f5f73749141f0f58ff5bbdf7cd8baaa2fb2b7a4d381085af162000035573d5f5f3e3d5ffd5b62000004620002555f3960205f620000045f5f73749141f0f58ff5bbdf7cd8baaa2fb2b7a4d381085af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d00000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b200000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3641feb38fa5fcc0015e3cd489e9c3fbb777ed2abf4be6709115f6fa56d960d8c559cd80cc04279f2b98d6f8060dbfa77a74cce78320c8560ff970856217ee2eb1ce88f21e8f3726b6db5448c22cce95edfffbee7ff2f2324fca07fd9d8823ba0d275795b96e97ea86a6de46f814b28e61d69cf0f04980fd8378791b103eeae87f71b79c0bf243374df1a48a2ec1fcf8786f25ff517b85dd37a29ff835feed25567ed3f81a18aeb973f4680f5ed6de14f44cf606e14562690821a170bd097040bfab01b0000000000000000000000000000000000000000000000000000000000e75235b8"
    "0x3333333333333333333333333333333333333333":
      code: "0x7344444444444444444444444444444444444444445f5500"
    "0x4444444444444444444444444444444444444444":
      code: "0x602a5f5260205ff3"
    "0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108":
      stateDiff:
        "0x5c1395f0f85875b3e5117ee181c5a9ac692a78d9c0aa6070747310c9a9c0a973": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8a68744dcb6cc9f2244db5acdf7c8e4a785835636604c3261da83571534fbc37": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc6d76f22f03a54637baacdb57dc0ab4afd8a921d9d699ba34f97669c9769548c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000000000000000000000000000000000000000002a"
  says: "a vote of three test owners puts other code in slot 0, and the wallet answers from it"
  for: [evidence-3, justification, action]
- id: owners
  call: "0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108"
  fn: getOwners()(address[])
  is: ["0x3b5e729537a607480f64e97658e678df03aab4be", "0x685ac8aee5ad107929b1e9ef2af2075cc5ba187d", "0x6b46a856522310fa24b3d06286593d042b36eb61", "0x6de00e0fc9a7673208efb1653a086fa51dcbc4bc", "0x73194d6c6df7b4295d9b84c941b929cbcb2e657b", "0xa63f89df6154429a60f59069659ba881036fd5b5", "0xe5007e63a8a17c386e91d718965bcfb61efe9a99", "0xfd585015998120b517dabb2388900e059f44b876"]
  says: "the owners"
  for: [what]
- id: threshold
  call: "0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108"
  fn: getThreshold()(uint256)
  is: 3
  says: "signatures a payment needs"
  for: [what, evidence-1, justification]
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108"]
  is: 212551418083370538418
  says: "the wallet holds 213 ETH"
  for: [what, evidence-2, notes]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001e4620000715f395f5f620001e45f5f73749141f0f58ff5bbdf7cd8baaa2fb2b7a4d381085af162000035573d5f5f3e3d5ffd5b62000024620002555f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d000000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000b85be5499e4d715b200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c35590e7f3c3cecafafddc89689bd8b0d723a49759acf452f4cb51f9b1fc9a38dc5ec44af2dc064e01c59c5268be8a7eae5cc2b9d06b0252a1dc46950c5d844b571c0cd857a904cdc4ed3f25dc4d671e1e2d93da69050f154e4258bc29e35e1726527c1f0f7a8d6c270597ec359a2bc2b3a658165ea259b1e848c087f813eafad4c91c581d4d415566d6f05eab69c68896bbe3023f302ac552a1cb5121c74d110d279c77caafd41e35c51d23338b21cb893457fd96620cd09d2bdc0eace802426f3fd81c00000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108":
      stateDiff:
        "0x5c1395f0f85875b3e5117ee181c5a9ac692a78d9c0aa6070747310c9a9c0a973": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8a68744dcb6cc9f2244db5acdf7c8e4a785835636604c3261da83571534fbc37": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc6d76f22f03a54637baacdb57dc0ab4afd8a921d9d699ba34f97669c9769548c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000000000000000000000000000b85be5499e4d715b2"
  says: "with three test keys listed as signers, their signatures send the wallet's whole ETH to the attacker"
  for: [what, evidence-2, justification]
- id: one-short
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001a4620000715f395f5f620001a45f5f73749141f0f58ff5bbdf7cd8baaa2fb2b7a4d381085af162000035573d5f5f3e3d5ffd5b62000024620002155f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d000000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000b85be5499e4d715b200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000825590e7f3c3cecafafddc89689bd8b0d723a49759acf452f4cb51f9b1fc9a38dc5ec44af2dc064e01c59c5268be8a7eae5cc2b9d06b0252a1dc46950c5d844b571c0cd857a904cdc4ed3f25dc4d671e1e2d93da69050f154e4258bc29e35e1726527c1f0f7a8d6c270597ec359a2bc2b3a658165ea259b1e848c087f813eafad4c91c0000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108":
      stateDiff:
        "0x5c1395f0f85875b3e5117ee181c5a9ac692a78d9c0aa6070747310c9a9c0a973": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8a68744dcb6cc9f2244db5acdf7c8e4a785835636604c3261da83571534fbc37": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc6d76f22f03a54637baacdb57dc0ab4afd8a921d9d699ba34f97669c9769548c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one signature fewer the payment is refused"
  for: [evidence-2]
- id: same-twice
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001e4620000715f395f5f620001e45f5f73749141f0f58ff5bbdf7cd8baaa2fb2b7a4d381085af162000035573d5f5f3e3d5ffd5b62000024620002555f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d000000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000b85be5499e4d715b200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c35590e7f3c3cecafafddc89689bd8b0d723a49759acf452f4cb51f9b1fc9a38dc5ec44af2dc064e01c59c5268be8a7eae5cc2b9d06b0252a1dc46950c5d844b571c0cd857a904cdc4ed3f25dc4d671e1e2d93da69050f154e4258bc29e35e1726527c1f0f7a8d6c270597ec359a2bc2b3a658165ea259b1e848c087f813eafad4c91c0cd857a904cdc4ed3f25dc4d671e1e2d93da69050f154e4258bc29e35e1726527c1f0f7a8d6c270597ec359a2bc2b3a658165ea259b1e848c087f813eafad4c91c00000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108":
      stateDiff:
        "0x5c1395f0f85875b3e5117ee181c5a9ac692a78d9c0aa6070747310c9a9c0a973": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8a68744dcb6cc9f2244db5acdf7c8e4a785835636604c3261da83571534fbc37": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "one signature given twice does not count as two"
  for: [notes]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001e4620000715f395f5f620001e45f5f73749141f0f58ff5bbdf7cd8baaa2fb2b7a4d381085af162000035573d5f5f3e3d5ffd5b62000024620002555f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d000000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000000b85be5499e4d715b200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c35590e7f3c3cecafafddc89689bd8b0d723a49759acf452f4cb51f9b1fc9a38dc5ec44af2dc064e01c59c5268be8a7eae5cc2b9d06b0252a1dc46950c5d844b571c0cd857a904cdc4ed3f25dc4d671e1e2d93da69050f154e4258bc29e35e1726527c1f0f7a8d6c270597ec359a2bc2b3a658165ea259b1e848c087f813eafad4c91c581d4d415566d6f05eab69c68896bbe3023f302ac552a1cb5121c74d110d279c77caafd41e35c51d23338b21cb893457fd96620cd09d2bdc0eace802426f3fd81c00000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "without the test keys on the list, the same call is refused"
  for: [notes]
- id: owners-act
  tx: "0xb2095dd344d9bb21d6e155abdd6b970bfcc4d10aaba9d681bd9ba524303ba68e"
  to: "0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108"
  ok: true
  says: "the wallet carried out a transaction its owners signed in block 25,586,651, so they are live"
  for: [action, justification, notes]
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/749141f0.tsv"
  says: "the wallet's 18 active validators at the block, with 11,048 ETH; the credentials name this wallet"
  for: [what, evidence-3, justification, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "three test keys order all 18 validators to exit, then send away the ETH and the stake; with one key fewer it is refused"
  for: [what, evidence-3, justification, notes]
- id: exits-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/All.t.sol"
  says: "the test behind that output"
  for: [notes]
- id: merge-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/output.txt"
  says: "three test keys order one of its validators merged into another wallet's validator, and the request goes out"
  for: [notes]
- id: exit-queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/README.md"
  says: "how long exits and merges wait, by the consensus spec and the exits scheduled at the block"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews: []
related: [nxv-749141f0-rotate-signer-before-migrating]
---

## What happens

This wallet obeys three of its eight owners, all ECDSA keys. A quantum attacker who derives three takes the 213 ETH it holds. It can also order the wallet's validators to exit, and their 11,048 ETH arrives three to five weeks later. The owners can replace the wallet's code by the same vote.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) recovers every signature with ecrecover and requires three stored owners.
- In a simulation, three test keys send all 212.55 ETH of [the wallet](https://etherscan.io/address/0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108) to the attacker; with one signature fewer it fails.
- The [active validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/749141f0.tsv) pay out to this wallet. On a fork, three test keys in the owners' places order [all 18](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; with one key fewer it's refused.

## Reviewer notes

### Mechanism

execTransaction (NXV.sol 105) is open to any caller. It checks the signatures over the transaction and an unused number, then makes the call. checkNSignatures (157) has one branch, ecrecover: no contract signature, no approved hash and no owner's direct call. A swapped-in owner would sign with ECDSA too.

The fix is in place: a signed transaction may be a delegatecall (Executor.sol 28), and that can write slot 0, which names the code the proxy runs. In the simulation the wallet then answers from the new code. The owners vote it, a contract upgrade by several parties: MEDIUM.

The wallet is also the withdrawal address of 18 validators. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, this wallet's own take 0.2 more at 256 ETH an epoch, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the wallet when the ETH arrives.

The wallet can also order the stake merged into a validator of the attacker's (EIP-7251), and then it never passes through the wallet. An order for one of its validators ran on a fork. What the beacon chain does with either order follows from its spec and wasn't run.

### Checks

- `value.usd` is the stake the run orders out, 11,048.49 ETH at $1,533.11 (census ruling on #209, 2026-12-31). The wallet itself holds 212.55 ETH.
- eth_getCode at block 26,732,540: 169 bytes
- Safe proxy: slot 0 at block 26,732,540 holds the singleton 0x1ddd5c586317d321aa99185011d2bc8d92209297
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108: verified, name XMultiSigProxy
- Sourcify for 0x1ddd5c586317d321aa99185011d2bc8d92209297: verified, name NXV
- value at block 26,732,540: 212.55 ETH + 0 priced tokens = $334,529
- The rating follows the split proposed to the census on #209 on 2026-12-29.

### Questions

Whose money is it: the owners' own, or deposits of other people? The rating does not depend on it, because the owners can replace the code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: a check for the party that makes the fix.
- 2026-12-31: the validators' stake added, and every state read again at block 26,738,500 (#6709).
