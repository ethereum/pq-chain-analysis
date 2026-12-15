---
id: hermez-a68d85df-proof-signatures
format: 2
title: "A quantum attacker can move Hermez users' funds by forging their EdDSA keys"
status: confirmed
severity: "MEDIUM"
justification: "Users' BabyJubJub keys are on chain; a forged batch moves their funds, and only a timelocked upgrade fixes it."
category: "quantum-exposure"
pattern: PQ-27
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xa68d85df56e733a06443306a095646317b5fa633"
  name: "Hermez"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa68d85df56e733a06443306a095646317b5fa633#code
  proxy_of: "0x6d85d79d69b7e190e671c16e8611997152bd3e95"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x07a00a617e1dab02aa31887eb5d521d4529a32e3"
value:
  usd: 83385
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-loss"
action: "Upgrade the rollup to a post-quantum signature in its circuit, or close it and ask users to withdraw, through the timelock."
evidence_level: "source"
checks:
- id: 'forge-auction'
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: 'contracts/hermez/Hermez.sol'
  line: 315
  has: 'hermezAuctionContract.canForge(msg.sender, block.number) == true,'
  says: 'forgeBatch asks the auction whether the sender may forge'
  for: [what, notes]
- id: 'forge-verify'
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: 'contracts/hermez/Hermez.sol'
  line: 337
  has: 'rollupVerifiers[verifierIdx].verifierInterface.verifyProof('
  says: 'a batch is accepted when its proof verifies'
  for: [what, evidence-1]
- id: 'exit-leaf'
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: 'contracts/hermez/Hermez.sol'
  lines: [572, 577]
  has: 'uint256[4] memory arrayState = _buildTreeState( tokenID, 0, amount, babyPubKey, msg.sender'
  says: 'an exit is claimed by the caller whose address and key are in the exit leaf'
  for: [evidence-1, notes]
- id: 'exit-pay'
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: 'contracts/hermez/Hermez.sol'
  line: 596
  has: '_withdrawFunds(amount, tokenID, instantWithdraw);'
  says: 'withdrawMerkleProof pays the exit'
  for: [what, evidence-1, whose]
- id: 'bjj-param'
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: 'contracts/hermez/Hermez.sol'
  line: 396
  has: 'uint256 babyPubKey,'
  says: 'an L1 transaction carries the account''s BabyJubJub key'
  for: [what, notes]
- id: 'bjj-event'
  source: '0x6d85d79d69b7e190e671c16e8611997152bd3e95'
  file: 'contracts/hermez/Hermez.sol'
  line: 810
  has: 'emit L1UserTxEvent(nextL1FillingQueue, uint8(currentPosition), l1Tx);'
  says: 'the encoded L1 transaction, key included, is logged'
  for: [evidence-3, notes]
- id: 'bjj-logged'
  logs: '0xa68d85df56e733a06443306a095646317b5fa633'
  topic: '0xdd5c7c5ea02d3c5d1621513faa6de53d474ee6f111eda6352a63e3dfe8c40119'
  from: 16934431
  to: 16934431
  has: '26b9db51446f487d6521b49a4490765f11400db42334213ab9b11ade662b174f'
  says: 'an account creation logged its full compressed BabyJubJub key'
  for: [what, evidence-3, justification]
- id: 'sig-in-circuit'
  ref: 'https://github.com/hermeznetwork/circuits/blob/9a696e34238e40ba65fb5fd3d2e1fb2086bebab9/src/rollup-tx.circom#L445-L482'
  says: 'the rollup circuit verifies an EdDSA-Poseidon signature by the sender leaf''s BabyJubJub key over the L2 transaction'
  for: [what, evidence-2, justification]
- id: 'auction'
  call: '0xa68d85df56e733a06443306a095646317b5fa633'
  fn: 'hermezAuctionContract()(address)'
  is: '0x15468b45ed46c8383f5c0b1b6cf2ecf403c2aec2'
  says: 'the auction that decides who forges'
  for: [notes]
- id: 'slot-deadline'
  call: '0x15468b45ed46c8383f5c0b1b6cf2ecf403c2aec2'
  fn: 'getSlotDeadline()(uint8)'
  is: 40
  says: 'the slot deadline equals the 40-block slot, so the branch that lets anyone forge never opens'
  for: [what, notes]
- id: 'slot-length'
  source: '0x9d62cdc389caab35ada830a7c6ae847d5e8512c6'
  file: 'contracts/auction/HermezAuctionProtocol.sol'
  line: 45
  has: 'uint8 public constant BLOCKS_PER_SLOT = 40;'
  says: 'a slot is 40 blocks'
  for: [notes]
- id: 'outsider-cannot-forge'
  call: '0x15468b45ed46c8383f5c0b1b6cf2ecf403c2aec2'
  fn: 'canForge(address,uint256)(bool)'
  args: ['0x000000000000000000000000000000000000dEaD', 26438999]
  is: false
  says: 'an outside address may not forge at the block'
  for: [what, notes]
- id: 'boot-branch'
  source: '0x9d62cdc389caab35ada830a7c6ae847d5e8512c6'
  file: 'contracts/auction/HermezAuctionProtocol.sol'
  lines: [785, 788]
  has: '} else if ( (_bootCoordinator == forger) && ((slots[slotToForge].bidAmount < minBid) || (slots[slotToForge].bidAmount == 0))'
  says: 'the boot coordinator forges a slot nobody bid on'
  for: [what, notes]
- id: 'boot-coordinator'
  call: '0x15468b45ed46c8383f5c0b1b6cf2ecf403c2aec2'
  fn: 'getBootCoordinator()(address)'
  is: '0xc3867da55e14b722ab2a8e9fa4e39f51f5e03de5'
  says: 'the boot coordinator at the block'
  for: [what, notes]
- id: 'boot-plain'
  code: '0xc3867da55e14b722ab2a8e9fa4e39f51f5e03de5'
  is: 'empty'
  says: 'the boot coordinator is a plain key'
  for: [what, notes]
- id: 'boot-signed'
  nonce: '0xc3867da55e14b722ab2a8e9fa4e39f51f5e03de5'
  min: 1
  says: 'the boot coordinator has signed transactions, so its public key is known'
  for: [what, notes]
- id: 'boot-can-forge'
  call: '0x15468b45ed46c8383f5c0b1b6cf2ecf403c2aec2'
  fn: 'canForge(address,uint256)(bool)'
  args: ['0xc3867da55e14b722ab2a8e9fa4e39f51f5e03de5', 26438999]
  is: true
  says: 'the boot coordinator may forge at the block'
  for: [what, notes]
- id: 'last-l1l2-batch'
  call: '0xa68d85df56e733a06443306a095646317b5fa633'
  fn: 'lastL1L2Batch()(uint64)'
  is: 17039009
  says: 'the last L1-L2 batch was forged at block 17,039,009'
  for: [notes]
- id: 'last-batch'
  call: '0xa68d85df56e733a06443306a095646317b5fa633'
  fn: 'lastForgedBatch()(uint32)'
  is: 7631
  says: 'batches forged so far'
  for: [notes]
- id: 'proxyadmin-owner'
  call: '0x07a00a617e1dab02aa31887eb5d521d4529a32e3'
  fn: 'owner()(address)'
  is: '0xf7b20368fe3da5cd40ea43d61f52b23145544ec3'
  says: 'the ProxyAdmin is owned by the timelock'
  for: [justification, action]
- id: 'timelock-admin'
  call: '0xf7b20368fe3da5cd40ea43d61f52b23145544ec3'
  fn: 'admin()(address)'
  is: '0xf1b3b124842555782f98be08d1357abb8013f11c'
  says: 'the timelock''s admin is HermezGovernance'
  for: [justification, action]
- id: 'timelock-delay'
  call: '0xf7b20368fe3da5cd40ea43d61f52b23145544ec3'
  fn: 'delay()(uint256)'
  is: 604800
  says: 'an upgrade waits seven days in the timelock'
  for: [justification]
- id: 'queue-role'
  call: '0xf1b3b124842555782f98be08d1357abb8013f11c'
  fn: 'getRoleMember(bytes32,uint256)(address)'
  args: ['0x2a014c40bb365c3adddd7a6f937e1962301a8eaddf79547d0032268dcd9e886c', 0]
  is: '0xb6d3f1056c015962fa66a4020e50522b58292d1e'
  says: 'the governance role that queues timelock transactions is held by 0xb6d3f105'
  for: [justification, action]
- id: 'queue-role-count'
  call: '0xf1b3b124842555782f98be08d1357abb8013f11c'
  fn: 'getRoleMemberCount(bytes32)(uint256)'
  args: ['0x2a014c40bb365c3adddd7a6f937e1962301a8eaddf79547d0032268dcd9e886c']
  is: 1
  says: 'that role has one holder'
  for: [justification]
- id: 'queuer-live'
  nonce: '0xb6d3f1056c015962fa66a4020e50522b58292d1e'
  min: 1
  says: 'the role holder is a key that has acted'
  for: [justification, action]
sources:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27964-ffe6-74f6-82ea-ff154a3bdd79, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: canForge is true for the boot coordinator at the block, forgeBatch verifies a circuit that checks the sender's EdDSA signature, and the timelocked upgrade is live."
  claims: "b6cc586765b893942a9d52efe39e015cc70f46476453bc553f2fcf3f0fd803a3"
related:
- hermez-a68d85df-signed-shortcut-lost
- rollupprocessorv3-ff1f2b4a-proof-signatures
---

## What happens

Hermez pays out exits of a batch whose proof it verifies. The proof checks each transfer's EdDSA signature by the sender's BabyJubJub key, shown on chain when an account is made. A quantum attacker derives that key and the boot coordinator's ECDSA key, forges a batch and withdraws users' funds.

## Evidence

- [forgeBatch](https://etherscan.io/address/0x6d85d79d69b7e190e671c16e8611997152bd3e95#code) stores a batch's exit root once its proof verifies, and withdrawMerkleProof pays exits under that root.
- The [rollup circuit](https://github.com/hermeznetwork/circuits/blob/9a696e34238e40ba65fb5fd3d2e1fb2086bebab9/src/rollup-tx.circom#L445-L482) checks an EdDSA-Poseidon signature by the sender's BabyJubJub key.
- An [account creation](https://etherscan.io/tx/0x70598a3d8103b570afc223eb29e648bcfa259651f988f83207a35460fab5a7d6) logs the account's full compressed BabyJubJub public key.

## Reviewer notes

### Mechanism

forgeBatch (Hermez lines 291-364) asks the auction whether the sender may forge (line 315), verifies the batch proof (lines 337-343) and stores its state and exit roots; withdrawMerkleProof builds the exit leaf from the caller and the BabyJubJub key (lines 572-578), checks it under a stored exit root and pays the caller (line 596, _withdrawFunds). Inside the proof, rollup-tx.circom (lines 445-482) verifies an EdDSA-Poseidon signature by the sender leaf's key over the L2 transaction. Account keys are public: addL1Transaction takes babyPubKey (line 396) and L1UserTxEvent logs the encoded L1 transaction with it (line 810). Forging is not open to anyone: the slot deadline equals BLOCKS_PER_SLOT (40), so the open branch of _canForge never fires, and the boot coordinator forges while nobody bids (auction lines 785-788); canForge returns true for it at the block. The coordinator is a plain key that has sent transactions, so its public key is known too. No batch has been forged since block 17,039,009, where the last L1-L2 batch landed (a batch that is not an L1 batch needs block.number below lastL1L2Batch + forgeL1L2BatchTimeout, line 321), so the rollup is dormant; nothing halts it, and the coordinator can forge now. A quantum attacker derives a user's BabyJubJub key and the coordinator's key, signs a transfer from the user's account to its own, forges an L1 batch, then exits and withdraws. Governance can change the boot coordinator and the slot deadline (auction lines 214-225, 380-384) and upgrade the proxy through the timelock.

### Checks

- eth_getCode at block 26,438,999: 1,581 bytes; EIP-1967 implementation 0x6d85d79d, admin 0x07a00a61. Verified: AdminUpgradeabilityProxy, Hermez.
- value at block 26,438,999: 27.78 ETH + 14 priced tokens = $83,385
- Auction: hermezAuctionContract() 0x15468b45 (AdminUpgradeabilityProxy of 0x9d62cdc3), getSlotDeadline() 40, getBootCoordinator() 0xc3867da5 (no code, nonce 7,662). canForge is false for 0x...dEaD and true for the coordinator at the block.
- lastForgedBatch() 7,631; lastL1L2Batch() 17,039,009.
- Upgrade path: ProxyAdmin 0x07a00a61 owner() Timelock 0xf7b20368; admin() HermezGovernance 0xf1b3b124, delay() 604,800 (7 days); the queueTransaction role has one member, 0xb6d3f105 (no code, nonce 95).
- Key published: L1UserTxEvent at block 16,934,431 (tx 0x70598a3d) carries 0x26b9db51...174f.
- Circuit: hermeznetwork/circuits at 9a696e34 (last commit); no tag ties it to verifier 0x3daa0b2a.
- Ruled out: L1 coordinator transactions recover an ECDSA signature on chain (_checkSig, line 894), a different issue.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: judgment written for issue #2818.
- 2026-12-15: checked for issue #2849: canForge is true for the boot coordinator at the block, the rollup has forged no batch since block 17,039,009, and the upgrade path through the seven-day timelock is live.
