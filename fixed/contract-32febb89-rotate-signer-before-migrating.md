---
id: contract-32febb89-rotate-signer-before-migrating
format: 2
title: MTS withdrawal signer key must be rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  code: bytecode
  code_url: https://etherscan.io/address/0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x999776652544fda60b42e5f1e9f1422410ac4512'
value:
  usd: 16
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with updateSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  fn: signer()(address)
  is: '0x41228a3cdcc5315da5aa850bfff9681a33400f0b'
  says: the stored signer key
  for:
  - action
  - what
- id: signer-code
  code: '0x41228a3cdcc5315da5aa850bfff9681a33400f0b'
  is: empty
  says: the signer key's account has no code
  for:
  - notes
- id: owner
  call: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  fn: owner()(address)
  is: '0x999776652544fda60b42e5f1e9f1422410ac4512'
  says: the owner
  for:
  - action
  - evidence-3
- id: owner-code
  code: '0x999776652544fda60b42e5f1e9f1422410ac4512'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - justification
- id: rotate
  call: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  data: '0xa7ecd37e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x999776652544fda60b42e5f1e9f1422410ac4512'
  is: ''
  says: updateSigner succeeds when the owner calls it
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-denied
  call: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  data: '0xa7ecd37e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x14ffb2233370423338ef3ea66c5a828af049042f'
  reverts_with: 'AccessAdmins: caller is not the owner'
  says: updateSigner refuses anyone but the owner
  for:
  - evidence-3
- id: notsign
  call: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  fn: withdrawToken(address,uint256,uint256,bytes)()
  args:
  - '0x14ffb2233370423338ef3ea66c5a828af049042f'
  - 1
  - 999999
  - '0x76930d64d2e5eb4b3f4572ce806eda50e1e2329d51d9ca5a713a9befcb9d20883e3d4885c3c5eaf775fc8c9fcf4882a28b582b427bc0270565f3294d935549221b'
  from: '0x14ffb2233370423338ef3ea66c5a828af049042f'
  reverts_with: not of sign
  says: a valid signature from a key other than the stored signer is refused
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code carries OpenZeppelin ECDSA's revert strings
  for:
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the signed hash uses the Ethereum signed message prefix
  for:
  - evidence-1
- id: no1271
  selector: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: paused
  storage: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  slot: 8
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pause flag that setPause writes is off
  for:
  - what
- id: minter
  call: '0xcd4562425f5392f642dd56d1c967d9c35b5a83a8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  is: true
  says: the contract holds MTS's minter role
  for:
  - what
- id: tx
  tx: '0x37f4eafddb266e747338638040cacbfa34ea310ac610ea9039e66e8f68b2d61c'
  to: '0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1'
  ok: true
  says: a signed withdrawal succeeded
  for:
  - evidence-2
  - what
- id: mint-log
  logs: '0xcd4562425f5392f642dd56d1c967d9c35b5a83a8'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 14363900
  to: 14363900
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000014ffb2233370423338ef3ea66c5a828af049042f'
  count: 1
  says: that withdrawal minted MTS from the zero address to its caller
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-32febb89, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified MTS withdrawal contract: withdrawToken mints MTS (it holds the minter role) only for
    orders signed by one stored signer key (slot 4), with no ERC-1271 path; the owner, a live account without code,
    replaces it with updateSigner. Not paused at the block. PQ-17, re-rated LOW to INFORMATIONAL as a migration
    notice. Fix: rotate the signer with updateSigner before its account takes real code. Read from bytecode; candidate.
    Author and refuter agree; no correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawToken refuses keys other than signer() with 'not of sign'; the cited tx minted 1e17 MTS to its caller; updateSigner works from the codeless owner and refuses others"
  claims: "96ddb2c516a2f6872eaf13cc6c44b5a9eaf14b2eebe8c2038e01e4509240b7bc"
related: []
---

## What happens

Users withdraw MTS tokens here with an order signed by one stored signer key; the contract mints them and is not paused. If that key's account takes real code, withdrawals fail until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1#code) recovers an ECDSA signature, rejects any other key with "not of sign", and has no ERC-1271 call.
- [A withdrawal](https://etherscan.io/tx/0x37f4eafddb266e747338638040cacbfa34ea310ac610ea9039e66e8f68b2d61c) on a signed order minted 0.1 MTS to its caller.
- [updateSigner](https://etherscan.io/address/0x32febb899a4ee85eb4d7e3d89673e0369f56c5d1#code) lets the owner, an account without code, replace the signer key; other callers are refused.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. withdrawToken(address,uint256,uint256,bytes) hashes the order with the Ethereum signed message prefix, recovers the signer with OpenZeppelin ECDSA (the precompile is called with all remaining gas), and reverts with 'not of sign' unless the recovered address equals the stored signer (signer(), slot 4). It then marks the order id used and mints the token mts() (MTS), on which this contract holds the minter role. updateSigner(address) is owner-only ('AccessAdmins: caller is not the owner') and writes the signer. The pause flag set by setPause is in slot 8 and is zero at the block. The signer key is an account without code that has never sent a transaction; the owner is an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount: the recovery STATICCALL passes GAS (offset 0x2a26), so the higher EIP-8151 price breaks nothing by itself; the dossier lists no replay.
- Ruled out: a closed path: the contract is not paused (slot 8 is zero), the token is supported and it still holds MTS's minter role; a valid signature from another key reaches the 'not of sign' check.
- Ruled out: withdrawToken also refuses callers that are contracts ('caller can't be a contract'); that concerns users moving to real code, not the signer, and is not part of this notice.
- Ruled out: who holds the signer key is not shown on chain; it is also listed as an admin (isAdmin is true). The action is addressed to the owner, who can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
