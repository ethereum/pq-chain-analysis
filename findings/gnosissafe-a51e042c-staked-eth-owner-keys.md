---
id: gnosissafe-a51e042c-staked-eth-owner-keys
format: 2
title: "One forged key can send away the ETH this Safe has staked"
status: confirmed
severity: MEDIUM
justification: "One forged key orders the stake away over weeks; the owner can swap to a post-quantum signer in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa51e042ca04b7d7555eb94c51692e3a98c09c322#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 2355391
  whose: operator
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Swap the owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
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
  call: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  fn: "getOwners()(address[])"
  is: ["0x7b138a3127dc239551a3a880f36553b70acfac9c"]
  says: "its one owner"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x7b138a3127dc239551a3a880f36553b70acfac9c"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  fn: "nonce()(uint256)"
  is: 4
  says: "it has run 4 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007b138a3127dc239551a3a880f36553b70acfac9c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000007b138a3127dc239551a3a880f36553b70acfac9c000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: signer-form
  bytecode: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  has: "20c13b0b"
  says: "the Safe's code asks a contract owner through isValidSignature(bytes,bytes)"
  for: [action]
- id: stake-root
  call: "0x000f3df6d732807ef1319fb7b8bb8522d0beac02"
  data: "0x000000000000000000000000000000000000000000000000000000006b341ed7"
  is: "0xee2eeb14d50708a5f3168f3aeafe4bb82bcb5f9cc4027bb7b7fd9954be61572d"
  says: "the beacon block root that the validator record names"
  for: [what, evidence-2, notes]
- id: stake
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a51e042c.tsv"
  says: "its 48 validators with 1,536 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a51e042ca04b7d7555eb94c51692e3a98c09c32200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b1f4db8563ad8211b3a5c22d83c8713bb5f171c9d7b6b136228adfd82018a03b358ecd502a79dc87bb09f7d7340b3623000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d624e801fd757956263bd99c8360d54f5affe75c49916429a7126b4d6f02a17f7d32a9f80113e47ab0241134a419b1f1e75ccb76653d5f245d6aff180b8e018e1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa51e042ca04b7d7555eb94c51692e3a98c09c322":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322b1f4db8563ad8211b3a5c22d83c8713bb5f171c9d7b6b136228adfd82018a03b358ecd502a79dc87bb09f7d7340b36230000000000000000"
  says: "with one test key as owner, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a51e042ca04b7d7555eb94c51692e3a98c09c32200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b1f4db8563ad8211b3a5c22d83c8713bb5f171c9d7b6b136228adfd82018a03b358ecd502a79dc87bb09f7d7340b3623000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d624e801fd757956263bd99c8360d54f5affe75c49916429a7126b4d6f02a17f7d32a9f80113e47ab0241134a419b1f1e75ccb76653d5f245d6aff180b8e018e1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x000000000000000000000000a51e042ca04b7d7555eb94c51692e3a98c09c3220000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b1f4db8563ad8211b3a5c22d83c8713bb5f171c9d7b6b136228adfd82018a03b358ecd502a79dc87bb09f7d7340b3623958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041c1389f4ec2bb5e653c1e4742641359c3caa7c0f520fa55abd6dab934b1870b707b32e905c830cfc909a1d44ec2017a03712d1def4bb32dbd99b525868a4f80321c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0xa51e042ca04b7d7555eb94c51692e3a98c09c322":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322b1f4db8563ad8211b3a5c22d83c8713bb5f171c9d7b6b136228adfd82018a03b358ecd502a79dc87bb09f7d7340b3623958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
  says: "with one test key as owner, the Safe orders a validator to merge into a stranger's, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: queue
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/README.md"
  says: "how long the queues for exits and merges were at the block, and how that was read"
  for: [what, notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/wallets.tsv"
  says: "the list of these wallets with how each was tested"
  for: [evidence-3, notes]
- id: holds-1
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa51e042ca04b7d7555eb94c51692e3a98c09c322"]
  is: 205399779289521082717
  says: "the Safe holds 205 ETH"
  for: [what, notes]
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "deposits that named this wallet, exited validators included: 512 ETH from one account"
  for: [whose, notes]
- id: paid-from
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/51e7de06479641c3e01bb51c274eb7be96f8b19a/validator-withdrawals/who-paid.md"
  says: "where the payers had that ETH from"
  for: [whose, notes]
- id: paid-0174e509-bd2db078
  tx: "0xca64473650ff0aaa7e82763da6fa664ea004261c229745ff095bfecdab900ca7"
  to: "0x0174e509dd97794f4aaebc7ebc6b26099b3d5a98"
  ok: true
  says: "0xbd2db078 also paid the staking account before: 992 ETH, block 16,387,583"
  for: [whose, notes]
- id: paid-7b138a31-bd2db078
  tx: "0x2cb638628da3b4ea5360ff14a8af9ca254a09335c1be039c8b3374cba0218127"
  to: "0x7b138a3127dc239551a3a880f36553b70acfac9c"
  ok: true
  says: "0xbd2db078 gave the only owner 0.1 ETH, all it ever got, block 16,646,680"
  for: [whose, notes]
- id: owner-then
  call: "0xa51e042ca04b7d7555eb94c51692e3a98c09c322"
  fn: "isOwner(address)(bool)"
  args: ["0x7b138a3127dc239551a3a880f36553b70acfac9c"]
  at: 16703913
  is: true
  says: "0x7b138a31 is the owner"
  for: [whose, notes]
- id: stake-today
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/bc8c8c0a9c24f0a26981637b0b89b54284454671/validator-withdrawals/stake-today.tsv"
  says: "today's stake by validator key: 1,536 ETH in 48 deposits, all sent by 0x0174e509"
  for: [whose, notes]
- id: paid-first
  tx: "0x19556cc4bfee4adfd67a6bdbbd049e7670c9d043d1279569fa204ff42c207a72"
  to: "0x0174e509dd97794f4aaebc7ebc6b26099b3d5a98"
  ok: true
  says: "0xbd2db078 paid the staking account 32.01 ETH, block 16,380,586"
  for: [whose, notes]
- id: paid-third
  tx: "0x3ca847195f1ee112588b7c9f3b556d0a90be3aaf14453a01e1e68ed60b9e4b39"
  to: "0x0174e509dd97794f4aaebc7ebc6b26099b3d5a98"
  ok: true
  says: "0xbd2db078 paid it 256.2 ETH, block 16,703,899"
  for: [whose, notes]
- id: paid-fourth
  tx: "0x13558babe58ede6632a844222e0a852aec225356817c166f09d9cea717848225"
  to: "0x0174e509dd97794f4aaebc7ebc6b26099b3d5a98"
  ok: true
  says: "0xbd2db078 paid it 256 ETH, block 16,723,002"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 28 checks re-ran ok: 0xbd2db078 paid for all 48 validators and for the only owner's runs, so the stake is the owner's. Matches my trace."
  claims: "7957f81adbae2c006e3ab3dab40a9315396df5c2a4c922d029213d67a2c88514"
related: []
---

## What happens

This Safe is the withdrawal address of validators with 1,536 ETH staked. It obeys one ECDSA key. A quantum attacker who derives it has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks. It also holds $314,901 itself.

## Evidence

- [This Safe](https://etherscan.io/address/0xa51e042ca04b7d7555eb94c51692e3a98c09c322) has one owner, an ECDSA key. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/a51e042c.tsv) lists its 48 validators with 1,536 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, one test key in the owners' place order both for one validator.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 1,536.34 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $314,901 at the block (205 ETH). The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for today's stake: `0x0174e509`, not an owner, all 1,536 ETH, for 48 validators. 32 of them were deposited without naming this Safe, which became their withdrawal address later. Read from Etherscan's lists and the deposit contract's logs up to block 26,738,500; who paid what is in the record stake-today. Whose money: the owner's own. `0xbd2db078` sent `0x0174e509` the ETH for all of these deposits, each time minutes to hours before. The same account gave the only owner, `0x7b138a31`, the ETH for all its runs of this Safe, so it counts as the owner's. All but 0.2% at most of the stake is the owner's. Read for the stake, not for what the Safe holds.
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 896 ETH, because the source repeats rows (#7049).
- 2026-12-31: `whose` is operator now, after the helper's trace on #7039 and a second reading of the same transfers.
- 2027-01-01: the shares of the stake added, after the helper's recheck (#6921).
- 2027-01-01: who paid read again by validator key, for the stake of today only, after the helper's second recheck (#7039).
