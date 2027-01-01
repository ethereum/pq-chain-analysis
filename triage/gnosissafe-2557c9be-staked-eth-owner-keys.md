---
id: gnosissafe-2557c9be-staked-eth-owner-keys
format: 2
title: "One forged key can send away the ETH this Safe has staked"
status: candidate
severity: MEDIUM
justification: "One forged key orders the stake away over weeks; the owner can swap to a post-quantum signer in place."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  name: "GnosisSafe"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 651691
  whose:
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
  call: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  fn: "getThreshold()(uint256)"
  is: 1
  says: "one of its owners run a transaction"
  for: [what, evidence-1, justification, action]
- id: owners
  call: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  fn: "getOwners()(address[])"
  is: ["0x04d3d9d24ed1e8cbc066fba63943f56077bf3462"]
  says: "its one owner"
  for: [what, evidence-1, justification, action]
- id: owner-1
  code: "0x04d3d9d24ed1e8cbc066fba63943f56077bf3462"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-1]
- id: nonce
  call: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  fn: "nonce()(uint256)"
  is: 63
  says: "it has run 63 transactions, so its owners act"
  for: [action, notes]
- id: singleton
  storage: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the Safe code it runs, whose source is cited"
  for: [proxy_of, notes]
- id: modules
  call: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled"
  for: [notes]
- id: guard
  storage: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [notes]
- id: swap-run
  call: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000004d3d9d24ed1e8cbc066fba63943f56077bf3462000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  is: "0x"
  says: "on its owners' approval it can put a contract in an owner's place"
  for: [justification, action]
- id: swap-stranger
  call: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d"
  data: "0xe318b52b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000004d3d9d24ed1e8cbc066fba63943f56077bf3462000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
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
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/2557c9be.tsv"
  says: "its 6 validators with 425 ETH, all of which can be ordered out"
  for: [what, evidence-2, justification, notes]
- id: order-exit
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002557c9bef1ed4c250efe08dd0e2ffa16aa74b38d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b09f82f465edc3b217f5cdf7f48e8949bb4f0bcf879ec75ab501be7cbf1a4a4792a1a56d71c646724eed8a7aefaf499e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411722abf4927eb2b1b639610e5563036cc3e28cbc2e7eff58f5cbf835a55f8e4009baf40138b281d32d45f46c4626479dbc733fdbe356379555363f8d8e0e31051b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38db09f82f465edc3b217f5cdf7f48e8949bb4f0bcf879ec75ab501be7cbf1a4a4792a1a56d71c646724eed8a7aefaf499e0000000000000000"
  says: "with one test key as owner, the Safe orders a validator to exit, and the system contract passes it on"
  for: [what, evidence-3, justification]
- id: order-refused
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002557c9bef1ed4c250efe08dd0e2ffa16aa74b38d00000000000000000000000000000961ef480eb55e80d19ad83579a64c0070026a76120200000000000000000000000000000961ef480eb55e80d19ad83579a64c0070020000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000038b09f82f465edc3b217f5cdf7f48e8949bb4f0bcf879ec75ab501be7cbf1a4a4792a1a56d71c646724eed8a7aefaf499e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411722abf4927eb2b1b639610e5563036cc3e28cbc2e7eff58f5cbf835a55f8e4009baf40138b281d32d45f46c4626479dbc733fdbe356379555363f8d8e0e31051b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
  reverts: true
  says: "with the real owners the same signatures are refused"
  for: [notes]
- id: order-merge
  call: "0xfffffffffffffffffffffffffffffffffffffffe"
  data: "0x0000000000000000000000002557c9bef1ed4c250efe08dd0e2ffa16aa74b38d0000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072516a7612020000000000000000000000000000bbddc7ce488642fb579f8b00f3a5900072510000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060b09f82f465edc3b217f5cdf7f48e8949bb4f0bcf879ec75ab501be7cbf1a4a4792a1a56d71c646724eed8a7aefaf499e958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad120000000000000000000000000000000000000000000000000000000000000041c7826b07e20743d9a8f7e491c682551e2a9355e6658fb981e645697c9ee222695e83d44c58ee3f441ae3f078b025fa272a6bfec64c4413775fd21fef708a16eb1c00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0xfffffffffffffffffffffffffffffffffffffffe":
      code: "0x600060006000600060006020355af1506040360360406000376000600060403603600060006000355af160325760006000fd5b600060006000600060006020355af1503d600060003e3d6000f3"
    "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d":
      stateDiff:
        "0x03be5d3c2d0b496f7391dd3400b7cf4c820201877c9260984fb9c066c34c8f57": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38db09f82f465edc3b217f5cdf7f48e8949bb4f0bcf879ec75ab501be7cbf1a4a4792a1a56d71c646724eed8a7aefaf499e958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e4498f359dc9c127fa671436c04f9ad12"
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
- id: paid-in
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/9f6a692467bff9725ed508718ebfb4259b6913ab/validator-withdrawals/paid.tsv"
  says: "who paid the stake's deposits: 96 ETH from one account"
  for: [notes]
- id: stakers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b231195c2cbec0d1d86050b26e2885fd98c913b4/validator-withdrawals/stakers.md"
  says: "who paid for the validators staked today, matched by public key"
  for: [notes]
- id: owners-deposits
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/afd6a6fec430a47058f5a976d07ae0adeb62c8f2/whose-7049/owners.txt"
  says: "a reader's list of where the owners' deposits came from"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe is the withdrawal address of validators with 425 ETH staked. It obeys one ECDSA key. A quantum attacker who derives it has the stake merged into his own validators, or exits it to the Safe and takes it, over weeks.

## Evidence

- [This Safe](https://etherscan.io/address/0x2557c9bef1ed4c250efe08dd0e2ffa16aa74b38d) has one owner, an ECDSA key. It has no guard.
- The [validator record](https://github.com/ethereum/pq-chain-analysis/blob/19826af2d9dfab21547854874f970950b5f9ab26/validator-withdrawals/validators/2557c9be.tsv) lists its 6 validators with 425 ETH; all are active and can be ordered to exit or merge.
- In a simulated call on the real [exit](https://etherscan.io/address/0x00000961ef480eb55e80d19ad83579a64c007002) and [merge](https://etherscan.io/address/0x0000bbddc7ce488642fb579f8b00f3a590007251) contracts, one test key in the owners' place order both for one validator.

## Reviewer notes

### Mechanism

execTransaction checks the owners' signatures and then makes any call they signed. An owner's signature is recovered with ecrecover, so whoever derives the key signs for him.

The Safe is the withdrawal address of its validators. The system contracts take orders from that address alone, without the validator's own key: exit (EIP-7002), after which the ETH arrives in the Safe, or merge into another validator (EIP-7251), which may be a stranger's. The ETH then never passes through the Safe.

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

- `value.usd` is the stake that can be ordered out, 425.08 ETH at $1,533.11. The simulation orders one validator; the same order works for each, because the withdrawal address is all that is checked (EIP-7002 and EIP-7251).
- What the Safe holds itself isn't in `value.usd`: $656 at the block. The same keys take it at once.
- How fast it goes, by the consensus spec, since no simulation runs the beacon chain: at that block exits had a queue of about 20 days and merges one of about 17. This stake needs less than a day more. An accepted request can't be taken back.
- Who paid for the validators staked today, matched by public key (stakers): 0x939565b8, never an owner, 320 ETH; 0x04d3d9d2, an owner, 96 ETH. That ETH came to it in the week before from two other accounts and the Safe (owners-deposits).
- The test keys take owners' places in the Safe's storage and sign with real ECDSA signatures. The Safe pays 1 wei with each order.

### Questions

- Whose money is the stake? The owner's 96 ETH came from other accounts and the Safe, and the rest from an account that was never an owner. The rating doesn't depend on it.

### History

- 2026-12-31: found by reading who controls the withdrawal address of every validator (#209).
- 2026-12-31: who paid the deposits read from the ETH itself, not from who sent them; their total was 128 ETH, because the source repeats rows (#7049).
- 2027-01-01: who paid is read for the validators staked today, and by who owned the wallet then (#7054).
- 2027-01-01: where the owner's 96 ETH came from (#7049).
