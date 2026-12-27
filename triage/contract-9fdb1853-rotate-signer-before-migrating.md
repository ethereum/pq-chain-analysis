---
id: contract-9fdb1853-rotate-signer-before-migrating
format: 2
title: Quote-signing gas sponsor stops if its signer moves to real code first
status: candidate
severity: INFORMATIONAL
justification: Sponsored operations stop only if the signer's account takes real code; the owner can name another first.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-26
block: 26716700
contract:
  address: '0x9fdb185345dc256c9f463a5dafb89300d96ee2ef'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x9fdb185345dc256c9f463a5dafb89300d96ee2ef#code
  proxy_of: '0x704d5c401e454b204c61535025bec920031e8efb'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x9d30b2f14a2d4f7fa5320342c98f571cb8a218e4'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Pause the sponsor and name another signer (selector 0xcb7e8feb) before the current signer's account takes real code.
evidence_level: bytecode
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews: []
related: []
unfixed: no-vouch
checks:
- id: recover
  bytecode: '0x704d5c401e454b204c61535025bec920031e8efb'
  has: 606082015282805260015afa15613241575f5160
  says: the code recovers a signature with the ecrecover precompile, in one place
  for:
  - what
  - evidence-1
  - justification
- id: compare
  bytecode: '0x704d5c401e454b204c61535025bec920031e8efb'
  has: 5b60065460401c6001600160a01b039081169116141590505f613b4656
  says: validation compares the recovered address with the signer in slot 6
  for:
  - what
  - evidence-1
  - justification
- id: validate
  bytecode: '0x704d5c401e454b204c61535025bec920031e8efb'
  has: 52b7512c
  says: the code has validatePaymasterUserOp
  for:
  - what
  - notes
- id: no-1271
  bytecode: '0x704d5c401e454b204c61535025bec920031e8efb'
  has: 1626ba7e
  absent: true
  says: the code never asks an account with code for its answer (no ERC-1271 selector)
  for:
  - what
  - evidence-1
  - justification
- id: signer
  call: '0x9fdb185345dc256c9f463a5dafb89300d96ee2ef'
  fn: quoteSigner()(address)
  is: '0x730e455d5cf1df0a051e409944fef1588f47ecca'
  says: the signer
  for:
  - what
  - evidence-2
- id: signer-code
  code: '0x730e455d5cf1df0a051e409944fef1588f47ecca'
  is: empty
  says: 'the signer has no code: an ECDSA key controls it'
  for:
  - what
  - evidence-2
  - justification
- id: owner
  call: '0x9fdb185345dc256c9f463a5dafb89300d96ee2ef'
  fn: owner()(address)
  is: '0x26e57780ae48a3c4c1f285115c2b2ac70afb8eb7'
  says: the owner
  for:
  - action
  - justification
- id: pause
  call: '0x9fdb185345dc256c9f463a5dafb89300d96ee2ef'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x26e57780ae48a3c4c1f285115c2b2ac70afb8eb7'
  is: '0x'
  says: the owner can pause the sponsor
  for:
  - action
  - evidence-2
- id: set
  call: '0x9fdb185345dc256c9f463a5dafb89300d96ee2ef'
  data: '0xcb7e8feb0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000b707e700af503ed37b9d36f050bcb9e78d5867de'
  from: '0x26e57780ae48a3c4c1f285115c2b2ac70afb8eb7'
  override:
    '0x9fdb185345dc256c9f463a5dafb89300d96ee2ef':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000010000000000000000000000000000000000000000'
  is: '0x'
  says: with the sponsor paused, the owner can name another signer
  for:
  - action
  - justification
  - evidence-2
  - what
- id: set-running
  call: '0x9fdb185345dc256c9f463a5dafb89300d96ee2ef'
  data: '0xcb7e8feb0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000b707e700af503ed37b9d36f050bcb9e78d5867de'
  from: '0x26e57780ae48a3c4c1f285115c2b2ac70afb8eb7'
  reverts_with: '0x8dfc202b'
  says: without the pause the change is refused
  for:
  - notes
- id: set-other
  call: '0x9fdb185345dc256c9f463a5dafb89300d96ee2ef'
  data: '0xcb7e8feb0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000b707e700af503ed37b9d36f050bcb9e78d5867de'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x118cdaa70000000000000000000000002222222222222222222222222222222222222222'
  says: another account cannot
  for:
  - notes
- id: deposit
  call: '0x433709009b8330fda32311df1c2afa402ed8d009'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9fdb185345dc256c9f463a5dafb89300d96ee2ef'
  is: '2400000000000000'
  says: the operator has 0.0024 ETH deposited at EntryPoint v0.9
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: a vouch is set by the signer's own code, in the same transaction, before the check
  for:
  - what
  - justification
---

## What happens

This sponsor pays gas for wallet operations that its signing key approved. If that key's account takes real code, its signatures stop counting and sponsored operations fail until the owner names another signer. The check runs in the bundler's validation, where the key's own code can't vouch.

## Evidence

- [The code](https://etherscan.io/address/0x704d5c401e454b204c61535025bec920031e8efb#code) recovers one ECDSA signature in validatePaymasterUserOp and compares it with the stored signer; it never asks an account with code.
- The signer is [0x730e…ecca](https://etherscan.io/address/0x730e455d5cf1df0a051e409944fef1588f47ecca), an account without code; the owner can pause [the sponsor](https://etherscan.io/address/0x9fdb185345dc256c9f463a5dafb89300d96ee2ef#code) and replace it.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. validatePaymasterUserOp hashes the operation, recovers the paymaster signature (the only call to the ecrecover precompile) and compares the result with the address in slot 6 at pc 0x40b6. The owner replaces the signer with the function 0xcb7e8feb(signer, treasury), which asks for the pause first. The recovery runs before any code of the signer, so no vouch can be set.

### Checks

- eth_getCode at block 26,716,700: 731 bytes
- EIP-1967 implementation slot at block 26,716,700: 0x704d5c401e454b204c61535025bec920031e8efb
- EIP-1967 admin slot at block 26,716,700: 0x9d30b2f14a2d4f7fa5320342c98f571cb8a218e4
- Sourcify and Etherscan (a Similar Match only) for 0x9fdb185345dc256c9f463a5dafb89300d96ee2ef: not verified; Etherscan shows only a Similar Match of 0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5, a lead
- Sourcify and Routescan for 0x704d5c401e454b204c61535025bec920031e8efb: not verified
- value at block 26,716,700: 0.00 ETH + 0 priced tokens = $0
- Read, not run: the layout of its paymaster data is not published, so no operation was validated.
- No operation has used this sponsor yet; its owner funded and started it at blocks 26,674,525 and 26,674,925.
- Not a loss: users can send the operation without a sponsor and pay their own gas.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26716700.
- 2026-12-26: #5644: found by reading the validation calls of blocks 26,660,000 to 26,716,700; judged and executed.
