---
id: gnosissafe-bfb6669e-admin-owner-keys
format: 2
title: "Two forged keys can empty LooksRare's WETH rewards"
status: confirmed
severity: MEDIUM
justification: "Two forged keys take the funds at once; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  name: "GnosisSafe"
  project: 
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 4394105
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
- id: sig-bytes
  selector: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  fn: "isValidSignature(bytes,bytes)"
  says: "the Safe code calls a contract owner through the bytes,bytes signature selector"
  for: [action, notes]
- id: sig-bytes32-absent
  selector: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "the Safe code has no bytes32,bytes signature selector"
  for: [action, notes]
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
  call: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  fn: "getOwners()(address[])"
  is: ["0x16e9d62d42e8d85302d277161c487fd9e9d3c7f6", "0x25bcf2c080b1565e999e189eac44520ec42d1635", "0x5f6542f2fc74d943a9d56f9eb824a45026768e51", "0x0d7d12852988eb4b60e34b53cfd37a0b692fbada", "0x066f64b27b2e95a09fca174dd08feaa10ae103a2"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x16e9d62d42e8d85302d277161c487fd9e9d3c7f6"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-2
  code: "0x25bcf2c080b1565e999e189eac44520ec42d1635"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x5f6542f2fc74d943a9d56f9eb824a45026768e51"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x0d7d12852988eb4b60e34b53cfd37a0b692fbada"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0x066f64b27b2e95a09fca174dd08feaa10ae103a2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  fn: "nonce()(uint256)"
  is: 66
  says: "it has run 66 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000016e9d62d42e8d85302d277161c487fd9e9d3c7f6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000016e9d62d42e8d85302d277161c487fd9e9d3c7f6000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: power-1
  call: "0x5924a28caaf1cc016617874a2f0c3710d881f3c1"
  data: "0x70e4dea000000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  is: "0x"
  says: "the Safe can give the reward contract any owner"
  for: [what, evidence-2, justification, notes]
- id: power-1-stranger
  call: "0x5924a28caaf1cc016617874a2f0c3710d881f3c1"
  data: "0x70e4dea000000000000000000000000000000000000000000000000000000000000a77ac"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: held-0-0
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbcd7254a1d759efa08ec7c3291b2e85c5dcc12ce"]
  is: 2854267465872808969212
  says: "the reward contract holds 2,854 WETH"
  for: [evidence-3, notes]
- id: taken-over
  call: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  data: "0x6a7612020000000000000000000000005924a28caaf1cc016617874a2f0c3710d881f3c10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002470e4dea000000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e917b6b0095ed9686ec309df7550a53c5dff3dfe81dfd85e585cc350dc4545e05a157caa2c96ee0e4d7ef58a45355becc4647ef405a26a7b23bc618b9b71de181b1144b0dbbc8a2a2db643d726c76c7b9fa6727195ee5c82520e22dd1358d375511c12593f63eb90b910974333ae92a8498d2e3a67e7adadab59a2a34849504b921c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys as owners, it gives the first of these orders"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  data: "0x6a7612020000000000000000000000005924a28caaf1cc016617874a2f0c3710d881f3c10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002470e4dea000000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082e917b6b0095ed9686ec309df7550a53c5dff3dfe81dfd85e585cc350dc4545e05a157caa2c96ee0e4d7ef58a45355becc4647ef405a26a7b23bc618b9b71de181b1144b0dbbc8a2a2db643d726c76c7b9fa6727195ee5c82520e22dd1358d375511c12593f63eb90b910974333ae92a8498d2e3a67e7adadab59a2a34849504b921c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: one-short
  call: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  data: "0x6a7612020000000000000000000000005924a28caaf1cc016617874a2f0c3710d881f3c10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002470e4dea000000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e917b6b0095ed9686ec309df7550a53c5dff3dfe81dfd85e585cc350dc4545e05a157caa2c96ee0e4d7ef58a45355becc4647ef405a26a7b23bc618b9b71de181b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/1f086af18e2bfbc7ad5b67e269f771f4aa1f7faa/multisig-power/fork/one-million.txt"
  says: "the run on a fork: two keys, and what leaves; one key fewer is refused"
  for: [what, evidence-3, justification, notes]
- id: key-bfb6-1-seen
  tx: "0x94070066dcbb3de1c4cb244199134316b2c83d9a7749cd174cdb5c9ebc52aae7"
  to: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-bfb6-2-seen
  tx: "0x2770a15010d903079cf819691591d719e0069c8e77ad4bef3af3385c7d43fb4d"
  to: "0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019"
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
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two of five ECDSA owners sign; the Safe holds the setter's admin role and can make its reward contract pay it 2,851 of 2,854 WETH; no guard, module or wait."
  claims: "ac317bf4f8ac87204ba55c75a530a5e98648ca1e379463237ba65c419e58d51c"
- who: "skylenet:T-01a2caef-535e-74f2-9bd3-064745bed36a, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Two of five ECDSA owners sign; the Safe holds the setter's admin role and can make its reward contract pay it 2,851 of 2,854 WETH; no guard, module or wait."
  claims: "47524ed3b34b2a0d53a72c83fecaf755b568b8b5fd8c65568a365fc7a574ada3"
related: []
---

## What happens

This Safe decides who sets the rewards of LooksRare's fee sharing, which holds 2,854 WETH for LOOKS stakers. It obeys two of its five ECDSA keys. A quantum attacker who derives two sets a reward so high that his own small stake is owed everything. Nobody else can stop it.

## Evidence

- [This Safe](https://etherscan.io/address/0xbfb6669ef4c4c71ae6e722526b1b8d7d9ff9a019) needs two of its five owners, all ECDSA keys. It has no guard, module or wait.
- Through [the setter contract](https://etherscan.io/address/0x5924a28caaf1cc016617874a2f0c3710d881f3c1) it can give [the reward contract](https://etherscan.io/address/0xbcd7254a1d759efa08ec7c3291b2e85c5dcc12ce) a new owner, who sets the reward per block.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/1f086af18e2bfbc7ad5b67e269f771f4aa1f7faa/multisig-power/fork/one-million.txt), two forged keys take all 2,854 WETH. With one fewer, the Safe refuses.

## Reviewer notes

### Mechanism

The attacker stakes LOOKS like anyone can. The Safe makes his account the owner of the reward contract, with no wait. He calls updateRewards with a sum that his share turns into all the WETH, waits one block, and harvests. In the run 10,000 LOOKS were enough.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is what the simulated runs took, or could take in full, in ETH and tokens with a price on chain, by the tool's own feeds. The Safe holds none of it. Cards of the contracts it reaches count the same money.
- The run gives each owner's approval from its own account, which stands for a forged signature. taken-over shows the same with ECDSA signatures by test keys in one call.
- The run left 2.9 WETH, because it asked for 99.9% to stay below the balance.
- Each key-seen check names a transaction whose signatures show an owner's public key.

### History

- 2026-12-31: found by reading who controls every contract that holds $1M or more (#209).

- 2026-12-31: read and confirmed for #6869.
