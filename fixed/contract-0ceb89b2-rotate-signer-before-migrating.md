---
id: contract-0ceb89b2-rotate-signer-before-migrating
format: 2
title: Bridge owner and miner keys must be rotated before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner or a miner moves to real code; the owner can replace those keys by direct call
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  code: bytecode
  code_url: https://etherscan.io/address/0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4'
value:
  usd: 32
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Transfer ownership, and swap out any miner key with addMiner and removeMiner, before that account moves
  to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: miner-str
  bytecode: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  has: 5369676e6572206973206e6f7420612076616c6964206d696e6572
  says: the code reverts with 'Signer is not a valid miner' for a recovered signer outside the miner list
  for:
  - evidence-1
  - what
- id: owner-sig
  bytecode: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  has: 4f776e6572207369676e6174757265206973207265717569726564
  says: the code reverts with 'Owner signature is required' when the owner has not signed
  for:
  - evidence-1
  - justification
  - what
- id: refund-str
  bytecode: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  has: 4465706f73697420616c726561647920726566756e646564
  says: the code keeps deposits it can refund ('Deposit already refunded')
  for:
  - whose
- id: no-1271
  bytecode: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 selector
  for:
  - what
- id: required
  call: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  fn: requiredSignatures()(uint256)
  is: 2
  says: two signatures are required at the block
  for:
  - what
- id: miners
  call: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  fn: getMiners()(address[])
  is:
  - '0x81c7b27512ffbe8407b3b9527858d6d9189003b5'
  - '0xf116b6019d5dd2d1c61119597b7eb89080d4aac9'
  - '0x24edfe09b7660f3097ae00b9d04d76baf9920365'
  - '0x14c8097fd7d6409c7899938010df1245dd79651a'
  - '0xd488fec8f95cbebbf19e081e187681be5fa66316'
  - '0x263624b7f88cab6c33f71cb2085e9b34878b64f6'
  - '0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4'
  says: seven miners are listed at the block
  for:
  - what
- id: owner
  call: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  fn: owner()(address)
  is: '0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4'
  is: 0
  says: 'the owner key has a nonce of 0: it has never sent a transaction and is presumed live'
  for:
  - notes
- id: paused
  call: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - notes
- id: add-miner
  call: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  data: '0xf3982e5e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4'
  is: 0x
  says: the owner can add a miner by direct call
  for:
  - action
  - evidence-2
  - justification
- id: remove-miner
  call: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  data: '0x10242590000000000000000000000000f116b6019d5dd2d1c61119597b7eb89080d4aac9'
  from: '0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4'
  is: 0x
  says: the owner can remove a miner by direct call
  for:
  - action
  - evidence-2
  - justification
- id: xfer-owner
  call: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4'
  is: 0x
  says: the owner can hand ownership to a new key by direct call
  for:
  - action
  - evidence-2
  - justification
- id: not-owner
  call: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  data: '0xf3982e5e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x72e58684bf87c7e56deefae0311e04cc67d80ef2'
  reverts_with: Not owner
  says: another sender cannot change the miner list
  for:
  - evidence-2
- id: deposit-tx
  tx: '0x65ca0b5bb57d052ed7a09b50c14d0c1ef33f79cfc15a9fc6a0ae6bfc19634b17'
  to: '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  ok: true
  says: a user's deposit of 0.001 ETH into the bridge succeeded
  for:
  - evidence-3
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124'
  is: 6900000000000000
  says: the bridge holds 0.0069 ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ceb89b2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bridge owner and miner keys: ecrecover only, owner can rotate; PQ-17 INFORMATIONAL, candidate
    on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. Bridge owner and miner keys: ecrecover only, owner can rotate; PQ-17 INFORMATIONAL, candidate on bytecode. Refuter agreed."
  claims: "909f97d97121096f36b26433efa4f661d390a5b43d5cc59f12d134f0e67d671f"
related: []
---

## What happens

This bridge pays withdrawals and refunds when at least two of its seven listed miners sign with ECDSA, the owner among them. If the owner or a miner moves its account to real code, its signature no longer counts; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x0ceb89b27db3107c7d8dbdb7fe7e4f3008a61124#code) recovers each signer with ECDSA and rejects one that is not a listed miner, or a set the owner did not sign.
- The [owner](https://etherscan.io/address/0x6784bf2aab6e9f814c394f9fe8e78e39a26582e4), an account with no code, can add and remove miners and hand over ownership by direct call.
- A user [deposit](https://etherscan.io/tx/0x65ca0b5bb57d052ed7a09b50c14d0c1ef33f79cfc15a9fc6a0ae6bfc19634b17) of 0.001 ETH into the bridge succeeded.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and a decompiler's reading. Three signed functions (selectors 0x9ec04bec and 0x6efc8f3b pay a withdrawal, 0x5f6888e2 refunds a deposit) require at least requiredSignatures signatures (2 at the block), then call the ecrecover precompile with all remaining gas (PUSH1 0x01 GAS STATICCALL, three sites at 0x0a8c, 0x0fd7, 0x13b1). After each recovery the code reverts with 'Invalid signature' on a zero address, 'Signer is not a valid miner' unless miners[signer] (slot 2 mapping) is set, and 'Signature already used' on a repeat; it flags the signer that equals owner (slot 1, shifted by 8 bits) and reverts with 'Owner signature is required' when the owner did not sign. Under EIP-8151 a signer whose account has real code recovers to nothing, so the call reverts with 'Invalid signature'. The owner (0x6784...82e4, a miner too, a nonce of 0, no code) can call addMiner, removeMiner, setRequiredSignatures, transferOwnership and pause; each succeeds from the owner at the block and reverts with 'Not owner' from another sender. The contract is not paused at the block. The seven miners hold no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the code; recovery is the bare precompile, no signature-checker library.
- Ruled out: a fixed gas amount: all three precompile calls forward GAS, so the higher recovery price breaks nothing by itself.
- Ruled out: a direct path for the same act (PQ-19 step 3): the owner-only functions are pause, unpause, addMiner, removeMiner, setRequiredSignatures and transferOwnership; none moves funds, so withdrawals and refunds open only by signature.
- Ruled out: a closed path: paused() is false at the block, the owner key has no code and is presumed live, and a user deposit called the contract in the 90 days to the block.
- Ruled out: a proxy or clones: the dossier lists no copies or proxies of this code; the address runs its own code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
