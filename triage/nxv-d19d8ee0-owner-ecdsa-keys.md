---
id: nxv-d19d8ee0-owner-ecdsa-keys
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
  address: "0xd19d8ee0a736bf643f53e3dc5489ac94e947a482"
  name: "NXV"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd19d8ee0a736bf643f53e3dc5489ac94e947a482#code
  proxy_of: "0x1ddd5c586317d321aa99185011d2bc8d92209297"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 88020123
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
  storage: '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000001ddd5c586317d321aa99185011d2bc8d92209297'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - proxy_of
  - notes
- id: delegate
  source: '0xd19d8ee0a736bf643f53e3dc5489ac94e947a482'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - proxy_of
  - evidence-3
  - notes
- id: ecdsa
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  line: 169
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: every entry is recovered with ECDSA; there is no other branch
  for:
  - what
  - evidence-1
  - justification
- id: ownercheck
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  line: 171
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, "error-sig");
  says: each recovered address must be a stored owner, in ascending order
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
      code: "0x620001e4620000715f395f5f620001e45f5f73d19d8ee0a736bf643f53e3dc5489ac94e947a4825af162000035573d5f5f3e3d5ffd5b62000004620002555f3960205f620000045f5f73d19d8ee0a736bf643f53e3dc5489ac94e947a4825af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d00000000000000000000000003333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000003ade68b200000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c37a0945dbb70bc32b57be2c42c81a719ab6daa9ea0c4fcbe1e3ff31ea9721ca2035590353071cb058f50b7c30c440d2861106c105d7bfb6a03d826476de4f201c1bbe4d26cdded5088347902080e2d07431bff840fcae7a531d42b0941a89900216745429d8d7e025e3e75825d404d53ccdd680ead1ac315973cdd5a9fd131b7c1a1c31e4f7c6959aeab06d43458682e29c918a7609d451d4d3ddb46f2d30e680db2f606cb202bd6f9e69c3cdded76de257471c9705c3b61cede915cd876e32eb3b621b0000000000000000000000000000000000000000000000000000000000e75235b8"
    "0x3333333333333333333333333333333333333333":
      code: "0x7344444444444444444444444444444444444444445f5500"
    "0x4444444444444444444444444444444444444444":
      code: "0x602a5f5260205ff3"
    "0xd19d8ee0a736bf643f53e3dc5489ac94e947a482":
      stateDiff:
        "0x5c1395f0f85875b3e5117ee181c5a9ac692a78d9c0aa6070747310c9a9c0a973": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8a68744dcb6cc9f2244db5acdf7c8e4a785835636604c3261da83571534fbc37": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc6d76f22f03a54637baacdb57dc0ab4afd8a921d9d699ba34f97669c9769548c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x000000000000000000000000000000000000000000000000000000000000002a"
  says: "a vote of three test owners puts other code in slot 0, and the wallet answers from it"
  for: [evidence-3, justification, action]
- id: owners
  call: "0xd19d8ee0a736bf643f53e3dc5489ac94e947a482"
  fn: getOwners()(address[])
  is: ["0x34dd9aeee48b95818d88825e08fa8c073b443939", "0x57bbad16ba4d1adbbc47ad3d40a88a08d40dcafb", "0x69bd28a1089c98ea8f0334b4a03ad3e5591b2762", "0xb2f8749a2de7b3627de2800da258bc4f4995faae", "0xb8a7330d9715ae0b327ee2e5e311e62d66bbfa89", "0xd323854eed9ee5a5e62bb807b051fb362fe03be7", "0xe3d55396e0e48ef703c878d14b2d52c40f344f76"]
  says: "the owners"
  for: [what]
- id: threshold
  call: "0xd19d8ee0a736bf643f53e3dc5489ac94e947a482"
  fn: getThreshold()(uint256)
  is: 3
  says: "signatures a payment needs"
  for: [what, evidence-1, justification]
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0xd19d8ee0a736bf643f53e3dc5489ac94e947a482"]
  is: 517181758535420194909
  says: "the wallet holds 517 ETH"
  for: [what, notes]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001e4620000715f395f5f620001e45f5f73d19d8ee0a736bf643f53e3dc5489ac94e947a4825af162000035573d5f5f3e3d5ffd5b62000024620002555f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d000000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000001b80c89bd3fe535bc600000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a56eb90166d6941f7509a6295b477a8f3bc59391d2f8f6b744eeafaf1b30b84e7064a492242308e0d42e1aa5cfd7ec77ee3793ac7b485e2710e60d6528be08e41c169d42ee26575327a756925cc8b2a90ef87457b2190a09417c876e4870c89678136c4600af3dba8c9ef0fdcb858ea3aa386987f2614d42fd7daeaad6c374d17c1c2251647b84c27f1d42efcaefc69397c7a43916427b010ae7d601435f83ebe26373518222783085b7ddbef438e9f39c620f143cb1ab52ce28a9f09f55e609b81e1c00000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0xd19d8ee0a736bf643f53e3dc5489ac94e947a482":
      stateDiff:
        "0x5c1395f0f85875b3e5117ee181c5a9ac692a78d9c0aa6070747310c9a9c0a973": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x8a68744dcb6cc9f2244db5acdf7c8e4a785835636604c3261da83571534fbc37": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xc6d76f22f03a54637baacdb57dc0ab4afd8a921d9d699ba34f97669c9769548c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x00000000000000000000000000000000000000000000001b80c89bd3fe535bc6"
  says: "with three test keys listed as signers, their signatures send 507.34 of the wallet's ETH to the attacker"
  for: [what, evidence-2, justification]
- id: one-short
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x620001a4620000715f395f5f620001a45f5f73d19d8ee0a736bf643f53e3dc5489ac94e947a4825af162000035573d5f5f3e3d5ffd5b62000024620002155f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d000000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000001b80c89bd3fe535bc600000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082a56eb90166d6941f7509a6295b477a8f3bc59391d2f8f6b744eeafaf1b30b84e7064a492242308e0d42e1aa5cfd7ec77ee3793ac7b485e2710e60d6528be08e41c169d42ee26575327a756925cc8b2a90ef87457b2190a09417c876e4870c89678136c4600af3dba8c9ef0fdcb858ea3aa386987f2614d42fd7daeaad6c374d17c1c0000000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0xd19d8ee0a736bf643f53e3dc5489ac94e947a482":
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
      code: "0x620001e4620000715f395f5f620001e45f5f73d19d8ee0a736bf643f53e3dc5489ac94e947a4825af162000035573d5f5f3e3d5ffd5b62000024620002555f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d000000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000001b80c89bd3fe535bc600000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a56eb90166d6941f7509a6295b477a8f3bc59391d2f8f6b744eeafaf1b30b84e7064a492242308e0d42e1aa5cfd7ec77ee3793ac7b485e2710e60d6528be08e41c169d42ee26575327a756925cc8b2a90ef87457b2190a09417c876e4870c89678136c4600af3dba8c9ef0fdcb858ea3aa386987f2614d42fd7daeaad6c374d17c1c169d42ee26575327a756925cc8b2a90ef87457b2190a09417c876e4870c89678136c4600af3dba8c9ef0fdcb858ea3aa386987f2614d42fd7daeaad6c374d17c1c00000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
    "0xd19d8ee0a736bf643f53e3dc5489ac94e947a482":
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
      code: "0x620001e4620000715f395f5f620001e45f5f73d19d8ee0a736bf643f53e3dc5489ac94e947a4825af162000035573d5f5f3e3d5ffd5b62000024620002555f3960205f620000245f5f73ca11bde05977b3631167028862be2a173976ca115af16200006c573d5f5f3e3d5ffd5b60205ff3f6cc15d000000000000000000000000000000000000000000000000000000000000a77ad00000000000000000000000000000000000000000000001b80c89bd3fe535bc600000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ade68b100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3a56eb90166d6941f7509a6295b477a8f3bc59391d2f8f6b744eeafaf1b30b84e7064a492242308e0d42e1aa5cfd7ec77ee3793ac7b485e2710e60d6528be08e41c169d42ee26575327a756925cc8b2a90ef87457b2190a09417c876e4870c89678136c4600af3dba8c9ef0fdcb858ea3aa386987f2614d42fd7daeaad6c374d17c1c2251647b84c27f1d42efcaefc69397c7a43916427b010ae7d601435f83ebe26373518222783085b7ddbef438e9f39c620f143cb1ab52ce28a9f09f55e609b81e1c00000000000000000000000000000000000000000000000000000000004d2301cc00000000000000000000000000000000000000000000000000000000000a77ad"
  reverts: true
  says: "without the test keys on the list, the same call is refused"
  for: [notes]
- id: owners-act
  tx: "0x78bac083bc9338d728cc001817075791326b2d5c6673a558699da449a2ea8cf6"
  to: "0xd19d8ee0a736bf643f53e3dc5489ac94e947a482"
  ok: true
  says: "the wallet carried out a transaction its owners signed in block 25,880,943, so they are live"
  for: [action, justification, notes]
- id: validators
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/d19d8ee0.tsv"
  says: "the wallet's 1,794 active validators at the block, with 57,413 ETH; the credentials name this wallet"
  for: [what, evidence-3, justification, notes]
- id: beacon-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the chain names the same beacon block as the validators' record"
  for: [notes]
- id: exits-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt"
  says: "three test keys order all 1,794 validators to exit, then send away the ETH and the stake; with one key fewer it is refused"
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
related: [nxv-d19d8ee0-rotate-signer-before-migrating]
---

## What happens

This wallet obeys three of its seven owners, all ECDSA keys. A quantum attacker who derives three takes the 517 ETH it holds. It can also order the wallet's validators to exit, and their 57,413 ETH arrives three to five weeks later. The owners can replace the wallet's code by the same vote.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) recovers every signature with ecrecover and requires three stored owners.
- In a simulation, three test keys send 507.34 ETH of [the wallet](https://etherscan.io/address/0xd19d8ee0a736bf643f53e3dc5489ac94e947a482) to the attacker; with one signature fewer it fails.
- The [active validators](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/validators/d19d8ee0.tsv) pay out to this wallet. On a fork, three test keys in the owners' places order [all 1,794](https://github.com/ethereum/pq-chain-analysis/blob/c4665a9439485c1e5ceafdb5700693579dd07aea/validator-withdrawals/exits-all.txt) to exit; with one key fewer it's refused.

## Reviewer notes

### Mechanism

execTransaction (NXV.sol 105) is open to any caller. It checks the signatures over the transaction and an unused number, then makes the call. checkNSignatures (157) has one branch, ecrecover: no contract signature, no approved hash and no owner's direct call. A swapped-in owner would sign with ECDSA too.

The fix is in place: a signed transaction may be a delegatecall (Executor.sol 28), and that can write slot 0, which names the code the proxy runs. In the simulation the wallet then answers from the new code. The owners vote it, a contract upgrade by several parties: MEDIUM.

The wallet is also the withdrawal address of 1,794 validators. A withdrawal address can order an exit without the validator's key (EIP-7002). The exits already scheduled fill about 20 days, this wallet's own take 1.0 more at 256 ETH an epoch, then come a fixed delay of 1.1 days and up to about six days until the sweep pays it out. The wait is no defence: nothing in the spec undoes an accepted exit, and the attacker holds the wallet when the ETH arrives.

The wallet can also order the stake merged into a validator of the attacker's (EIP-7251), and then it never passes through the wallet. An order for one of its validators ran on a fork. What the beacon chain does with either order follows from its spec and wasn't run.

### Checks

- `value.usd` is the stake the run orders out, 57,412.63 ETH at $1,533.11 (census ruling on #209, 2026-12-31). The wallet itself holds 517.18 ETH.
- eth_getCode at block 26,732,540: 169 bytes
- Safe proxy: slot 0 at block 26,732,540 holds the singleton 0x1ddd5c586317d321aa99185011d2bc8d92209297
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,732,540: no answer
- Sourcify for 0xd19d8ee0a736bf643f53e3dc5489ac94e947a482: verified, name NXVProxy
- Sourcify for 0x1ddd5c586317d321aa99185011d2bc8d92209297: verified, name NXV
- value at block 26,732,540: 507.34 ETH + 2 priced tokens = $798,498
- The rating follows the split proposed to the census on #209 on 2026-12-29.

### Questions

Whose money is it: the owners' own, or deposits of other people? The rating does not depend on it, because the owners can replace the code.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: a check for the party that makes the fix.
- 2026-12-31: the validators' stake added, and every state read again at block 26,738,500 (#6709).
