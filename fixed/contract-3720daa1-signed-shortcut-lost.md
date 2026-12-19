---
id: contract-3720daa1-signed-shortcut-lost
format: 2
title: Multisig owner's signed confirmation stops if the owner takes real code
status: candidate
severity: INFORMATIONAL
justification: A migrated owner loses the signed confirmation and keeps the direct confirm call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  code: bytecode
  code_url: https://etherscan.io/address/0x3720daa1237708d9014776027b3ef1f547fb9fe1#code
  copies: 5
  family: 01d3cc36ec0b4a4b773fa416d06ba272
  upgradeable: 'no'
value:
  usd: 1215
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Confirm pending operations with the direct confirm call, not a signature, once an owner's account takes
  real code.
evidence_level: bytecode
checks:
- id: req
  call: '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  fn: m_required()(uint256)
  is: '2'
  says: two confirmations are required
  for:
  - what
- id: nowners
  call: '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  fn: m_numOwners()(uint256)
  is: '2'
  says: the wallet has two owners
  for:
  - what
- id: owner0
  call: '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  fn: getOwner(uint256)(address)
  args:
  - '0'
  is: '0x5aEa73c916ceD85872C601f0717e931EdD206A41'
  says: the first owner slot holds this address
  for:
  - evidence-2
- id: owner1
  call: '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  fn: getOwner(uint256)(address)
  args:
  - '1'
  is: '0xBFc15F060924e3C6372F6160e24f9382dfB9B403'
  says: the second owner slot holds this address
  for:
  - evidence-2
- id: owner0-code
  code: '0x5aea73c916ced85872c601f0717e931edd206a41'
  is: empty
  says: owner 1 holds no code at the block
  for:
  - evidence-2
- id: owner1-code
  code: '0xbfc15f060924e3c6372f6160e24f9382dfb9b403'
  is: empty
  says: owner 2 holds no code at the block
  for:
  - evidence-2
- id: ecrec
  bytecode: '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  has: 60018a838686604051806000526020016040526000604051602001526040518085600019166000191681526020018460ff1660ff1681526020018360001916600019168152602001826000191660001916815260200194505050505060206040516020810390808403906000866161da5a03f1151561
  says: the code calls precompile 1 (ecrecover) with the gas left minus 25,050 (0x61da)
  for:
  - evidence-1
- id: sigpath
  bytecode: '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  has: 61254f8a826120c5565b96505b505050505050939250505056
  says: after the recovery the recovered address goes to the routine at 0x20c5, the same routine confirm uses
  for:
  - evidence-1
  - justification
  - what
- id: confirm-direct
  bytecode: '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  has: 5b6000611d0482336120c5565b90505b91905056
  says: the routine behind confirm(bytes32) passes msg.sender (CALLER) to that same routine at 0x20c5
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  is: '673130952000000000'
  says: the wallet holds 0.673 ETH at the block
  for:
  - what
- id: bal-old
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3720daa1237708d9014776027b3ef1f547fb9fe1'
  at: 15000000
  is: '673130952000000000'
  says: the same balance at block 15,000,000
  for:
  - what
- id: owner0-nonce-old
  nonce: '0x5aea73c916ced85872c601f0717e931edd206a41'
  at: 15000000
  is: 43
  says: owner 1 had sent 43 transactions at block 15,000,000
  for:
  - what
- id: owner0-nonce
  nonce: '0x5aea73c916ced85872c601f0717e931edd206a41'
  is: 43
  says: owner 1 has sent the same 43 at the pinned block
  for:
  - what
- id: owner1-nonce-old
  nonce: '0xbfc15f060924e3c6372f6160e24f9382dfb9b403'
  at: 15000000
  is: 3
  says: owner 2 had sent 3 transactions at block 15,000,000
  for:
  - what
- id: owner1-nonce
  nonce: '0xbfc15f060924e3c6372f6160e24f9382dfb9b403'
  is: 3
  says: owner 2 has sent the same 3 at the pinned block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3720daa1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/dormancy: the card must say the multisig is dormant: neither owner has sent a transaction
    since block 15,000,000 (nonces 43 and 3 unchanged) and every wallet function is owner-only; say it is a notice
    for a dormant wallet an owner could restart (the card was edited after this answer)'
- who: reader-32, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Multisig owner''s signed confirmation stops if the owner takes real code. This multisig has two owners
    and needs both to confirm. An owner confirms by calling confirm, or by an ECDSA signature another owner submits.
    An owner whose account takes real code loses the signature path; confirm stays open. It holds 0.673 ETH; neither
    owner has sent a transaction since block 15M. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness,
    whose None. Refuter: disagree. Refuter''s objection applied.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show the signed ecrecover path and confirm(bytes32) both feed routine 0x20c5; direct confirm stays, as PQ-19 describes; two owners, no code."
  claims: "380056b4321ff2d3582a0c903fd370ecdf21fbb53de9419be5db68615a2a6f58"
related: []
---

## What happens

This multisig has two owners and needs both to confirm. An owner confirms by calling confirm, or by an ECDSA signature another owner submits. An owner whose account takes real code loses the signature path; confirm stays open. It holds 0.673 ETH; neither owner has sent a transaction since block 15M.

## Evidence

- [Contract code](https://etherscan.io/address/0x3720daa1237708d9014776027b3ef1f547fb9fe1#code): the signed function recovers a signer and hands it to the routine that confirm calls with the caller.
- [Owner 1](https://etherscan.io/address/0x5aEa73c916ceD85872C601f0717e931EdD206A41) and [owner 2](https://etherscan.io/address/0xBFc15F060924e3C6372F6160e24f9382dfB9B403) are both listed owners and hold no code today.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode (a decompiler's reading was a lead). A Parity-style wallet: execute(address,uint256,bytes) opens a pending operation, confirm(bytes32) calls the confirmation routine at 0x20c5 with msg.sender, which looks the address up in the owner-index map and sets that owner's bit; at the required count the operation runs. Function b945d1f6(address,uint256,bytes,uint256,uint256,bytes) takes an expiry, a sequence id and a 65-byte signature, runs ecrecover (gas left minus 25,050, not a fixed amount) and passes the recovered address to the same routine 0x20c5. So a signature is one owner's confirmation, submitted by another owner. Under EIP-8151 a recovered owner with real code gives nothing, the signed path fails for that owner, and that owner can still call confirm or execute itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the only call to a precompile is the ecrecover call; nothing asks the owner's code.
- Ruled out: a fixed gas amount for ecrecover (PQ-14): the call forwards gas left minus 25,050.
- Ruled out: a signature-free loss for the owners: confirm and execute check msg.sender, not a recovered address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
