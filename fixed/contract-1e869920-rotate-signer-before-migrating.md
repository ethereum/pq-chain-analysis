---
id: contract-1e869920-rotate-signer-before-migrating
format: 2
title: Purchases stop if the order signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code, and the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  code: bytecode
  code_url: https://etherscan.io/address/0x1e86992042009f896b26be33f5f079202d9d20d2#code
  copies: 2
  family: ed8d7a47593ee740b60deb095ec79862
value:
  usd: 6
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: libcall
  bytecode: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  has: 7372558d1a4ec14c88ec93934f6763d3b6e0484fdc6331e3ca0b6002
  says: the purchase path calls the library's verify(address,address,uint256,string,bytes) with the value of storage
    slot 2
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x72558d1a4ec14c88ec93934f6763d3b6e0484fdc'
  has: 60018682858560405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the library calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  has: 494e56414c4944205349474e4154555245
  says: the code holds the INVALID SIGNATURE revert reason of the purchase path
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in this contract's code
  for:
  - what
- id: no1271lib
  bytecode: '0x72558d1a4ec14c88ec93934f6763d3b6e0484fdc'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the library's code
  for:
  - notes
- id: signer
  storage: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  slot: 2
  is: '0xd916731c0063e0c8d93552be0a021c9ae15ff183'
  says: the stored signer at the block
  for:
  - evidence-1
  - what
- id: signerkey
  code: '0xd916731c0063e0c8d93552be0a021c9ae15ff183'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0xd916731c0063e0c8d93552be0a021c9ae15ff183'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - evidence-2
- id: pastsigner
  storage: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  slot: 2
  is: '0xd916731c0063e0c8d93552be0a021c9ae15ff183'
  at: 12574730
  says: the same signer was stored just before the 2021 purchase
  for:
  - evidence-2
- id: pasttx
  tx: '0xada309bdf6f511f6cd183ebd1df921e28c58aa65409ec942fd10b0bc8091ce0d'
  to: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  ok: true
  says: a signed purchase with ETH attached succeeded in 2021
  for:
  - evidence-2
  - what
- id: owner
  storage: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  slot: 0
  is: '0x616e0c313ecb72f2e73bbee91939e37fea9b2cb4'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - what
- id: ownerlive
  nonce: '0x616e0c313ecb72f2e73bbee91939e37fea9b2cb4'
  is: 12
  says: the owner is an account that has sent transactions
  for:
  - action
  - evidence-3
- id: rotate-ok
  call: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  data: '0xa7ecd37e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x616e0c313ecb72f2e73bbee91939e37fea9b2cb4'
  is: 0x
  says: updateSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-3
  - justification
- id: rotate-deny
  call: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  data: '0xa7ecd37e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: NOT OWNER
  says: updateSigner called by anyone else reverts
  for:
  - evidence-3
  - justification
- id: lock
  storage: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  slot: 9
  is: 1
  says: the lock flag is set at the block
  for:
  - what
- id: locked
  call: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  data: '0xb899c169000000000000000000000000fdbf39adb0fc59693e2e04a296ebbe6d900fcc800000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000c45353534353246444442384300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ccab557a492cf11af14e48fa61ef6ea35c3b96246f8777f57a7bd7860f26f3756d5e81e063c10bb912c22416138fd499aed302cb64fe0ac4dece0e24e1e526971b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xfdbf39adb0fc59693e2e04a296ebbe6d900fcc80'
  reverts_with: PURCHASE LOCKED
  says: a purchase reverts with PURCHASE LOCKED at the block
  for:
  - what
- id: unlock
  call: '0x1e86992042009f896b26be33f5f079202d9d20d2'
  data: '0xa1f910570000000000000000000000000000000000000000000000000000000000000000'
  from: '0x616e0c313ecb72f2e73bbee91939e37fea9b2cb4'
  is: 0x
  says: updateLock(false) called by the owner succeeds at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e869920, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An unverified sale contract that sells only on orders signed by one stored signer key (slot 2),
    checked with ECDSA and no ERC-1271 path; the buyer signs nothing, so this is a rotate-signer migration notice
    (PQ-17, INFORMATIONAL), not signed-shortcut-lost: the live owner can replace the key with updateSigner first.
    Purchases are locked at the block (slot 9) and the owner can unlock them. Bytecode evidence, so a candidate;
    the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: library ecrecover vs stored signer (slot 2), INVALID SIGNATURE; owner-only updateSigner/updateLock succeed for owner; lock set; 2021 tx is payable 0xb899c169 with ETH while signer was same"
  claims: "7e92c327cd98bf036e246396c723cd33055e5871d406850439c18cf90f272780"
related: []
---

## What happens

This contract accepts ETH purchases only with an order signed by a signer key the owner sets, checked with ECDSA. Purchases are locked at the block; the owner can unlock them. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1e86992042009f896b26be33f5f079202d9d20d2#code) passes the stored signer to an ECDSA check and reverts with INVALID SIGNATURE when it fails.
- [A 2021 purchase](https://etherscan.io/tx/0xada309bdf6f511f6cd183ebd1df921e28c58aa65409ec942fd10b0bc8091ce0d) passed this check with the same signer key, which has never sent a transaction itself.
- The [owner](https://etherscan.io/address/0x616e0c313ecb72f2e73bbee91939e37fea9b2cb4) can replace the signer with updateSigner; any other caller gets NOT OWNER.

## Reviewer notes

### Mechanism

The purchase function (selector 0xb899c169, payable) first reverts with PURCHASE LOCKED while the lock flag in slot 9 is set, then checks a per-caller counter, then delegate-calls verify(address,address,uint256,string,bytes) on the library at 0x72558d1a4ec14c88ec93934f6763d3b6e0484fdc with the signer read from slot 2 and the caller, and reverts with INVALID SIGNATURE when it returns false. The library builds an eth-signed message hash, calls the ecrecover precompile (address 1) with all remaining gas, and compares the recovered address with the signer argument. updateSigner (0xa7ecd37e) requires the caller to be the owner in slot 0 (NOT OWNER otherwise) and writes slot 2. updateLock (0xa1f91057) is owner-only too. At the block the signer is 0xd916731c0063e0c8d93552be0a021c9ae15ff183 (no code, nonce 0), the owner is 0x616e0c313ecb72f2e73bbee91939e37fea9b2cb4 (no code, nonce 12), and the lock is set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e appears in neither this code nor the library's.
- Ruled out: a fixed gas amount: the library calls the precompile with all remaining gas (GAS before STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: a buyer's own signature (signed-shortcut-lost, the row's old issue): the buyer only sends the transaction; the signature checked is the stored signer's.
- Ruled out: a closed path: purchases are locked, but the owner is a live account and an owner call to updateLock(false) succeeds at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
