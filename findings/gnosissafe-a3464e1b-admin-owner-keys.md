---
id: gnosissafe-a3464e1b-admin-owner-keys
format: 2
title: "Three forged keys can send away the ETH staked for ankrETH"
status: confirmed
severity: MEDIUM
justification: "Three forged keys replace the code at once; the owners can swap to post-quantum signers in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  name: "GnosisSafe"
  project: ankr
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa3464e1b86ee6941a600f9f69c61a47322af918f#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 12369769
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
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "three of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  fn: "getOwners()(address[])"
  is: ["0xc63a2dc360707b718c534eec2f6dd09d4dd457c8", "0x922a8affe0a3f6bb8940281c05fc65f4993d64dc", "0x57f9672ba603251c9c03b36cabdbbca7ca8cfcf4", "0x39575f3413c727970e4ed642c27e801fa807dfff", "0xe088d9e0498a83f05871f8c09d6ce820586b0dd9"]
  says: "its five owners"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0xc63a2dc360707b718c534eec2f6dd09d4dd457c8"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "this owner is a plain account that delegates its code: its ECDSA key still signs"
  for: [what, evidence-1]
- id: owner-2
  code: "0x922a8affe0a3f6bb8940281c05fc65f4993d64dc"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-3
  code: "0x57f9672ba603251c9c03b36cabdbbca7ca8cfcf4"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-4
  code: "0x39575f3413c727970e4ed642c27e801fa807dfff"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: owner-5
  code: "0xe088d9e0498a83f05871f8c09d6ce820586b0dd9"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  fn: "nonce()(uint256)"
  is: 87
  says: "it has run 87 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c63a2dc360707b718c534eec2f6dd09d4dd457c8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  data: "0xe318b52b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c63a2dc360707b718c534eec2f6dd09d4dd457c8000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: owner-of-cc4e
  call: "0xcc4e08a5bfa887621ad68826a0d5913d7a2cb392"
  fn: "owner()(address)"
  is: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  says: "the Safe owns the contract's proxy admin"
  for: [what, evidence-2, notes]
- id: power-1
  call: "0xcc4e08a5bfa887621ad68826a0d5913d7a2cb392"
  data: "0x99a88ec400000000000000000000000067428de0680494e448f1a19d33c2022a51719348000000000000000000000000760f7458a99481e92fcd130509cb30fcffed34ba"
  from: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  is: "0x"
  says: "the Safe can replace the contract's code (here with the code it has)"
  for: [what, evidence-2, justification, notes]
- id: power-1-stranger
  call: "0xcc4e08a5bfa887621ad68826a0d5913d7a2cb392"
  data: "0x99a88ec400000000000000000000000067428de0680494e448f1a19d33c2022a51719348000000000000000000000000760f7458a99481e92fcd130509cb30fcffed34ba"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/validators/67428de0.tsv"
  says: "each of the pool's 251 validators with its balance: 8,035 ETH together"
  for: [what, evidence-3, notes]
- id: taken-over
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  data: "0x6a761202000000000000000000000000cc4e08a5bfa887621ad68826a0d5913d7a2cb3920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004499a88ec400000000000000000000000067428de0680494e448f1a19d33c2022a51719348000000000000000000000000760f7458a99481e92fcd130509cb30fcffed34ba0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ff79d12c182dda66e24ee3479db9448b9cbee3cdbc81d4bf8af1c2522c49b5a61e886c96151428c7c215827d28eb10e580fd38d34d861d6d55ec166abcc01a651bd8c15fa784c9868c3317a4282b6d17d3396b8d12b3fab19188c11261eb253868108c3b1879ca24ffc0afc12e3db50bbf5a176fd74bf25617f0b3e60050dfd4e21be8af11f18a3a09179d65d1c40087192d1a899777b7a90cb02dbcd6b4bae5f2d5796fb7967b1635b41fa0f2da33a89cb6c2ef067ace8100e3c2a07a374cbebdd71b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa3464e1b86ee6941a600f9f69c61a47322af918f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x3799acd484c9b84d0fe9eddb80abff556b7964a22a5d2ff3a7e35a5a7585bf6c": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with three test keys as owners, it gives the first of these orders"
  for: [what, evidence-3, justification]
- id: refused
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  data: "0x6a761202000000000000000000000000cc4e08a5bfa887621ad68826a0d5913d7a2cb3920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004499a88ec400000000000000000000000067428de0680494e448f1a19d33c2022a51719348000000000000000000000000760f7458a99481e92fcd130509cb30fcffed34ba0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c3ff79d12c182dda66e24ee3479db9448b9cbee3cdbc81d4bf8af1c2522c49b5a61e886c96151428c7c215827d28eb10e580fd38d34d861d6d55ec166abcc01a651bd8c15fa784c9868c3317a4282b6d17d3396b8d12b3fab19188c11261eb253868108c3b1879ca24ffc0afc12e3db50bbf5a176fd74bf25617f0b3e60050dfd4e21be8af11f18a3a09179d65d1c40087192d1a899777b7a90cb02dbcd6b4bae5f2d5796fb7967b1635b41fa0f2da33a89cb6c2ef067ace8100e3c2a07a374cbebdd71b0000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: one-short
  call: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  data: "0x6a761202000000000000000000000000cc4e08a5bfa887621ad68826a0d5913d7a2cb3920000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000004499a88ec400000000000000000000000067428de0680494e448f1a19d33c2022a51719348000000000000000000000000760f7458a99481e92fcd130509cb30fcffed34ba000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000082ff79d12c182dda66e24ee3479db9448b9cbee3cdbc81d4bf8af1c2522c49b5a61e886c96151428c7c215827d28eb10e580fd38d34d861d6d55ec166abcc01a651bd8c15fa784c9868c3317a4282b6d17d3396b8d12b3fab19188c11261eb253868108c3b1879ca24ffc0afc12e3db50bbf5a176fd74bf25617f0b3e60050dfd4e21b000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xa3464e1b86ee6941a600f9f69c61a47322af918f":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0xd35aa8c15912a037fcd75bd3825cd625a156fef7385d11355b0dcd416006c4ac": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer it is refused too"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/pools-output.txt"
  says: "on a fork, three keys give the contract new code, which asks for an exit and a merge; one key fewer is refused"
  for: [what, evidence-3, justification, notes]
- id: key-a346-1-seen
  tx: "0x92ae2dceeaafebbd1babe7d2e19be00b6bc46930a16768ff46ea27764e7be5de"
  to: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-a346-2-seen
  tx: "0xabfcd9157a82bdeed4c107415bd7e3b35815afc2ff0e6a6ef7e5d5e00cc69b34"
  to: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: key-a346-3-seen
  tx: "0xabfcd9157a82bdeed4c107415bd7e3b35815afc2ff0e6a6ef7e5d5e00cc69b34"
  to: "0xa3464e1b86ee6941a600f9f69c61a47322af918f"
  ok: true
  says: "a transaction of this Safe that carries this owner's signature, which shows the public key"
  for: [justification, notes]
- id: pool
  call: "0x67428de0680494e448f1a19d33c2022a51719348"
  fn: "getPool()(address)"
  is: "0x84db6ee82b7cf3b47e8f19270abde5718b936670"
  says: "the withdrawal contract serves this staking pool"
  for: [what, whose, notes]
- id: project
  source: "0x0da3f9b08d80172c4516e9d855b10a86e5fa12ca"
  file: "contracts/upgrades/GlobalPool_R48.sol"
  line: 136
  has: "/// @notice Ankr Treasury wallet"
  says: "whose verified source names Ankr"
  for: [project, what]
- id: ankr-shares
  call: "0xe95a203b1a91a908f9b9ce46459d101078c2c3cb"
  fn: "totalSupply()(uint256)"
  is: 6376768270786703300139
  says: "ankrETH outstanding: 6,377"
  for: [whose, notes]
- id: ankr-ratio
  call: "0xe95a203b1a91a908f9b9ce46459d101078c2c3cb"
  fn: "ratio()(uint256)"
  is: 803685784492949602
  says: "one ETH is 0.8037 ankrETH, so they stand for 7,934 ETH"
  for: [whose, notes]
- id: holders
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/55a8f3807cafa4bb99d19f97b7ba474cac0644c4/pool-money/README.md"
  says: "1,619 accounts hold ankrETH"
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
  note: "tools/verify_card.py, another model, from --prepare: All checks re-read; pinned runs and validator list match; 3 of 5 ECDSA keys upgrade Ankr's payout contract at once; whose users: ankrETH holders. MEDIUM, owners can swap keys."
  claims: "c88941eb60ebae908cd7bd58119669945a494e19c6752955927395b96f7e4ed0"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: New sentence true: the Safe owns the ProxyAdmin (owner() read, no pending owner) of the withdrawal contract, the run shows exit and merge logged, and 3 of 5 keys replace all owners."
  claims: "e79bec6be9315b5bdd4cc46910ea78000d403a60ff3ce9c693447c0fb09f3eee"
related: []
---

## What happens

This Safe can replace the code of the contract to which the validators of Ankr's staking pool pay out, with 8,035 ETH staked. It obeys three of its five ECDSA keys. A quantum attacker who derives three orders the stake into his own validators over the next weeks.

## Evidence

- [This Safe](https://etherscan.io/address/0xa3464e1b86ee6941a600f9f69c61a47322af918f) needs three of its five owners, all ECDSA keys. It has no guard or module.
- It owns [the proxy admin](https://etherscan.io/address/0xcc4e08a5bfa887621ad68826a0d5913d7a2cb392) of [the withdrawal contract](https://etherscan.io/address/0x67428de0680494e448f1a19d33c2022a51719348), which can replace its code with no wait.
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/5d1819cc428227764d230d6455450b283cb4bb98/validator-withdrawals/pools-output.txt), three forged keys make [the contract](https://etherscan.io/address/0x67428de0680494e448f1a19d33c2022a51719348) ask for a validator's exit and for a merge into a stranger's. With one fewer, the Safe refuses.

## Reviewer notes

### Mechanism

The contract is the withdrawal address of the pool's validators. New code in it can ask the beacon chain to exit them, and the ETH then arrives in the contract. Or it asks for a merge into any other validator, the attacker's included, and then the ETH never arrives there.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- Whose money: the holders of ankrETH. 1,619 accounts hold 6,377 ankrETH, which stand for 7,934 ETH by the token's own ratio.
- `value.usd` is the staked ETH of the 251 validators at block 26,738,500, at the tool's ETH price. The run asks for one of them; the new code works for all.
- How fast it goes, by the consensus spec, since a fork can't run the beacon chain: at block 26,738,500 exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back. The new code can order exits and merges from its first block. Nobody can undo that: only this Safe could put the old code back, and with no wait the forged keys put new owners in the real ones' places first (owners-replaced).
- The run gives each owner's approval from its own account, which stands for a forged signature. taken-over shows the same with ECDSA signatures by test keys in one call.
- Not looked at: what else this Safe controls.
- Each key-seen check names a transaction whose signatures show an owner's public key.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: whose stake it is, read from the pool's own books and its holders (#7003).
- 2027-01-01: this Safe's real owners can't cancel or undo an order made with their forged keys, which can replace them first (#6869).
