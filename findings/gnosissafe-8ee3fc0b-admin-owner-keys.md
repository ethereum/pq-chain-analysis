---
id: gnosissafe-8ee3fc0b-admin-owner-keys
format: 2
title: "Four forged keys can send away the ETH staked for LsETH"
status: confirmed
severity: MEDIUM
justification: "Four forged keys replace the code at once; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  name: "GnosisSafe"
  project: 
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 371516439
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
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 145
  has: "checkSignatures(txHash, txHashData, signatures);"
  says: "execTransaction checks the owners' signatures before it executes"
  for: [what, justification]
- id: execute
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 176
  has: "success = execute(to, value, data, operation, gasPrice == 0 ? (gasleft() - 2500) : safeTxGas);"
  says: "then it executes the signed call"
  for: [what, justification]
- id: ecdsa
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 299
  has: "currentOwner = ecrecover(dataHash, v, r, s);"
  says: "an owner is recovered with ecrecover from the transaction hash"
  for: [what, evidence-1, justification]
- id: member
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 301
  has: "require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS, \"GS026\");"
  says: "the recovered address only has to be an owner"
  for: [what, evidence-1, justification]
- id: contract-owner
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/GnosisSafe.sol"
  line: 285
  has: "require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE, \"GS024\");"
  says: "an owner that is a contract is asked through isValidSignature(bytes,bytes)"
  for: [action, justification, notes]
- id: swap
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/base/OwnerManager.sol"
  line: 94
  has: "function swapOwner("
  says: "swapOwner replaces an owner"
  for: [action, justification]
- id: selfauth
  source: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  file: "contracts/common/SelfAuthorized.sol"
  line: 8
  has: "require(msg.sender == address(this), \"GS031\");"
  says: "only the Safe itself can call it"
  for: [action, justification]
- id: threshold
  call: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "four of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  fn: "getOwners()(address[])"
  is: ["0x024c73b5c26c974899de791b67e700e84ff91f76", "0x3a4e3df77fe58e2fb2cdc5740c1ce62a2badabef", "0x355849b81da205e3d0ff8af6dae1bb06c1c84940", "0x40490576a8972302002258b434a6e0be9075623f", "0x256e1cd4777d0b47e530173bd78674515300631c", "0x555cae74d729230cf60cc4a3e4a97ce0f1212e40", "0x63baef68c57a7ba8a41a681423506ddbeead6b8f"]
  says: "its seven owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x024c73b5c26c974899de791b67e700e84ff91f76"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x3a4e3df77fe58e2fb2cdc5740c1ce62a2badabef"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x355849b81da205e3d0ff8af6dae1bb06c1c84940"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x40490576a8972302002258b434a6e0be9075623f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x256e1cd4777d0b47e530173bd78674515300631c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-6
  code: "0x555cae74d729230cf60cc4a3e4a97ce0f1212e40"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-7
  code: "0x63baef68c57a7ba8a41a681423506ddbeead6b8f"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  fn: "nonce()(uint256)"
  is: 51
  says: "it has run 51 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000024c73b5c26c974899de791b67e700e84ff91f76000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000024c73b5c26c974899de791b67e700e84ff91f76000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: pool-1
  call: "0x0afd81862eea47322cf85db39d3d07e8a3c25154"
  fn: "getRiver()(address)"
  is: "0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549"
  says: "the contract pays out to this staking pool"
  for: [what, notes]
- id: pool-2
  call: "0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549"
  fn: "symbol()(string)"
  is: "LsETH"
  says: "whose token is LsETH"
  for: [what, notes]
- id: power-1
  call: "0x0afd81862eea47322cf85db39d3d07e8a3c25154"
  data: "0x3659cfe60000000000000000000000000c3c4b761ab0d6ff500bc9a49f5ea2f7b79af4f6"
  from: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  is: "0x"
  says: "the Safe can replace the contract's code (here with the code it has)"
  for: [what, evidence-2, justification, notes]
- id: power-1-stranger
  call: "0x0afd81862eea47322cf85db39d3d07e8a3c25154"
  data: "0x3659cfe60000000000000000000000000c3c4b761ab0d6ff500bc9a49f5ea2f7b79af4f6"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  at: 26738500
  says: "the beacon block root that the validator record names"
  for: [what, evidence-3, notes]
- id: stake-1
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/validators/0afd8186.tsv"
  says: "each of the pool's 7,540 validators with its balance: 241,325 ETH together"
  for: [what, evidence-3, notes]
- id: taken-over
  call: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  data: "0x6a7612020000000000000000000000000afd81862eea47322cf85db39d3d07e8a3c251540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243659cfe60000000000000000000000000c3c4b761ab0d6ff500bc9a49f5ea2f7b79af4f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104fd677c95e9f32dd02d58ebc011df7a14501c21a85b670c0a6cd85d7d2bc0504531310a3c5ad1df7e45ab8be4d068717069b9ba51142b8e67f7c82a392eca9c8c1ba05c24a95c835a3d7438101530296f95ebce3f3e7e4d419bb6355878e94b96c3132bf5deb03d5eaf03ff447f23173c158434005ea444bedbd47f98c8d9e1bf011bffd624a9e3db213a69566cccc3c37de984d4d92c13d9439d29b80a74806dabf248a5e83ade005718da6d8b59b354e35fe4cf45b4563307c36c8f234924704d0e1b773246d138d900212f433f8418476427489d61e4956c0fd6945251e45163740949762b918bc6581c66ad4a49d08b764854cffab54d975d5ef5eef635c7912e8a1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xb3d6501a5a2ba26305ea8834c489eac53b8fac8aa9580589d9fadc468bb6f1a6": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with four test keys as owners, it gives the first of these orders"
  for: [what, evidence-3, justification]
- id: refused
  call: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  data: "0x6a7612020000000000000000000000000afd81862eea47322cf85db39d3d07e8a3c251540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243659cfe60000000000000000000000000c3c4b761ab0d6ff500bc9a49f5ea2f7b79af4f6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000104fd677c95e9f32dd02d58ebc011df7a14501c21a85b670c0a6cd85d7d2bc0504531310a3c5ad1df7e45ab8be4d068717069b9ba51142b8e67f7c82a392eca9c8c1ba05c24a95c835a3d7438101530296f95ebce3f3e7e4d419bb6355878e94b96c3132bf5deb03d5eaf03ff447f23173c158434005ea444bedbd47f98c8d9e1bf011bffd624a9e3db213a69566cccc3c37de984d4d92c13d9439d29b80a74806dabf248a5e83ade005718da6d8b59b354e35fe4cf45b4563307c36c8f234924704d0e1b773246d138d900212f433f8418476427489d61e4956c0fd6945251e45163740949762b918bc6581c66ad4a49d08b764854cffab54d975d5ef5eef635c7912e8a1c00000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: one-short
  call: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  data: "0x6a7612020000000000000000000000000afd81862eea47322cf85db39d3d07e8a3c251540000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000243659cfe60000000000000000000000000c3c4b761ab0d6ff500bc9a49f5ea2f7b79af4f60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3fd677c95e9f32dd02d58ebc011df7a14501c21a85b670c0a6cd85d7d2bc0504531310a3c5ad1df7e45ab8be4d068717069b9ba51142b8e67f7c82a392eca9c8c1ba05c24a95c835a3d7438101530296f95ebce3f3e7e4d419bb6355878e94b96c3132bf5deb03d5eaf03ff447f23173c158434005ea444bedbd47f98c8d9e1bf011bffd624a9e3db213a69566cccc3c37de984d4d92c13d9439d29b80a74806dabf248a5e83ade005718da6d8b59b354e35fe4cf45b4563307c36c8f234924704d0e1b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/pools-output.txt"
  says: "on a fork, four keys give the contract new code, which asks for an exit and a merge; one key fewer is refused"
  for: [what, evidence-3, justification, notes]
- id: key-8ee3-1-seen
  tx: "0xcb0a7e1e057b4250bb4b7eaf6f740bf4b5943537a29b4cf91f8d01cdd0865709"
  to: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-8ee3-2-seen
  tx: "0x28784441dcc46b911bb733469400b58031f5018cb27ecab7d3da9ba34f9069aa"
  to: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-8ee3-3-seen
  tx: "0x5180ea40a8fade6cae7aabc4067a5dbba984629976a80792629fa5d6852548e3"
  to: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-8ee3-4-seen
  tx: "0xcb0a7e1e057b4250bb4b7eaf6f740bf4b5943537a29b4cf91f8d01cdd0865709"
  to: "0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: river-shares
  call: "0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549"
  fn: "totalSupply()(uint256)"
  is: 214432258655061851018640
  says: "LsETH outstanding: 214,432"
  for: [whose, notes]
- id: river-eth
  call: "0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549"
  fn: "totalUnderlyingSupply()(uint256)"
  is: 241376451110462995099020
  says: "the pool counts 241,376 ETH for them"
  for: [whose, notes]
- id: holders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/55a8f3807cafa4bb99d19f97b7ba474cac0644c4/pool-money/README.md"
  says: "678 accounts hold LsETH, the largest 29% of it"
  for: [whose, notes]
- id: owners-replaced
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/34f9a3952ff39c0edb694968c5234769f20ce993/multisig-power/fork/replaced-owners.txt"
  says: "on a fork, as many forged keys as the Safe needs replace all its owners in one block; the old owners' next order is refused"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-read; pinned runs and validator list match; 4 of 7 ECDSA keys upgrade the payout contract at once; whose users: LsETH holders. MEDIUM, owners can swap keys."
  claims: "11d5f5bf71164729d2e9c9487a73a91702a513f7946d44de47482bc10c60911e"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New sentence true: the Safe is the withdrawal contract's own proxy admin (slot read), the run has exit and merge logged, and 4 of 7 keys replace all owners, old ones refused."
  claims: "668b7f8adf99b64b3929e98c7a141013a1a05bc68df1c027edb1d5584738c3df"
related: []
---

## What happens

This Safe can replace the code of the contract to which LsETH's validators pay out, with 241,325 ETH staked. It obeys four of its seven ECDSA keys. A quantum attacker who derives four orders the stake into his own validators over the next weeks.

## Evidence

- [This Safe](https://etherscan.io/address/0x8ee3fc0bcd7b57429203751c5be5fdf1ab8409f3) needs four of its seven owners, all ECDSA keys. It has no guard or module.
- It is the proxy admin of [the withdrawal contract](https://etherscan.io/address/0x0afd81862eea47322cf85db39d3d07e8a3c25154) itself and can replace its code with no wait.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/pools-output.txt), four forged keys make [the contract](https://etherscan.io/address/0x0afd81862eea47322cf85db39d3d07e8a3c25154) ask for a validator's exit and for a merge into a stranger's. With one fewer, the Safe refuses.

## Reviewer notes

### Mechanism

The contract is the withdrawal address of the pool's validators. New code in it can ask the beacon chain to exit them, and the ETH then arrives in the contract. Or it asks for a merge into any other validator, the attacker's included, and then the ETH never arrives there.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- Whose money: the holders of LsETH. The pool counts 241,376 ETH for 214,432 LsETH, which 678 accounts hold, the largest 29%.
- `value.usd` is the staked ETH of the 7,540 validators at block 26,738,500, at the tool's ETH price. The run asks for one of them; the new code works for all.
- How fast it goes, by the consensus spec, since a fork can't run the beacon chain: at block 26,738,500 exits had a queue of about 20 days and merges one of about 17. This stake needs two to four days more. An accepted request can't be taken back. The new code can order exits and merges from its first block. Nobody can undo that: only this Safe could put the old code back, and with no wait the forged keys put new owners in the real ones' places first (owners-replaced).
- The run gives each owner's approval from its own account, which stands for a forged signature. taken-over shows the same with ECDSA signatures by test keys in one call.
- LsETH is Liquid Collective's token.
- Not looked at: what else this Safe controls.
- Each key-seen check names a transaction whose signatures show an owner's public key.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: whose stake it is, read from the pool's own books and its holders (#7003).
- 2027-01-01: this Safe's real owners can't cancel or undo an order made with their forged keys, which can replace them first (#6869).
