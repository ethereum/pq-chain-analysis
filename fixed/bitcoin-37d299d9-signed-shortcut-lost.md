---
id: bitcoin-37d299d9-signed-shortcut-lost
format: 2
title: BITCOIN relayed calls stop for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed relayed calls need an ecrecover match; a direct call does not, so only the relayed path is
  lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  name: BITCOIN
  code: verified
  code_url: https://etherscan.io/address/0x37d299d9900209c3566254cfe59bfe6ff8f8c295#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Send transfers directly from the account, not through executeMetaTransaction, before moving that account
  to real code.
evidence_level: source
checks:
- id: name
  source: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  file: BITCOIN.sol
  line: 1549
  has: contract BITCOIN is
  says: the contract is named BITCOIN
  for:
  - what
- id: exec
  source: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  file: BITCOIN.sol
  line: 954
  has: function executeMetaTransaction(
  says: a signed call is submitted through executeMetaTransaction
  for:
  - action
  - what
- id: rec
  source: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  file: BITCOIN.sol
  lines:
  - 1019
  - 1026
  has: ecrecover(
  says: the named user must equal the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  file: BITCOIN.sol
  lines:
  - 967
  - 970
  has: Signer and signature do not match
  says: a mismatch reverts
  for:
  - evidence-1
- id: selfcall
  source: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  file: BITCOIN.sol
  line: 982
  has: address(this).call(
  says: the signed call is then run by the contract on itself
  for:
  - what
- id: ok
  call: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0xa9059cbb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  - '0xe490a6f70286b86612e06251f04a8510f0e5ad28a7fb3c994f7939bcf2fa0963'
  - '0x4a53380c483d405999cfd51fa1a13a93c8592af956f8fef91b5ff7ad433f2267'
  - 27
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a valid signature by a throwaway key executes the relayed call
  for:
  - justification
  - what
- id: bad
  call: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0xa9059cbb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  - '0x47f7a5cf0b3d4c4ffeaaa319960badfd748020e8c67a5fcef16dba581dbb78ac'
  - '0x5796c3a00419eba5c575edac1ac6d94a4764ca6462cff4560e902e0dcbd03d52'
  - 28
  reverts_with: Signer and signature do not match
  says: another key's signature for the same user reverts
  for:
  - what
- id: badstub
  call: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0xa9059cbb00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  - '0x47f7a5cf0b3d4c4ffeaaa319960badfd748020e8c67a5fcef16dba581dbb78ac'
  - '0x5796c3a00419eba5c575edac1ac6d94a4764ca6462cff4560e902e0dcbd03d52'
  - 28
  override:
    '0x267228fc1e0cdd70e5907fdd47451f0bdaa6186c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: the same bad signature still reverts when the user has code answering the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0x37d299d9900209c3566254cfe59bfe6ff8f8c295'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 0
  from: '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  is: true
  says: the same account's direct transfer call succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x37d299d9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed relay path accepts only an ecrecover match while the direct transfer
    still works; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover-only check BITCOIN.sol:1019-1026 with revert at 967-970; ok runs relayed call today, badstub shows no ERC-1271, direct transfer succeeds from the same account"
  claims: "8892b6b2c1e528e0e378e4091118d8e16f68873e43747d2835f7a35b4fba8ec6"
related: []
---

## What happens

BITCOIN runs a user's call when the user signs it and a relayer submits it. The signature is checked only by ecrecover, so an owner whose account takes real code loses this path. The owner's own direct transfer still runs, and the relayed path runs today for a valid signature.

## Evidence

- [verify](https://etherscan.io/address/0x37d299d9900209c3566254cfe59bfe6ff8f8c295#code) accepts only a signature whose ecrecover result equals the named user.

## Reviewer notes

### Mechanism

rec: the signed call is accepted only when ecrecover returns the named user. req: otherwise executeMetaTransaction reverts. selfcall: on a match the contract calls itself with the signed call. ok and bad show a valid signature passes and another key's fails; badstub shows the same bad signature still fails when the named user has code that answers the ERC-1271 magic value, so no ERC-1271 branch is asked. direct shows the owner's own transfer succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: badstub (same bad signature, with and without answering code at the user, reverts alike) and rec show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
