---
id: gnosissafeproxy-75c671a4-signed-shortcut-lost
format: 2
title: Safe owner whose account takes real code must approve on chain
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: an owner whose account takes real code still approves by approveHash, a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75c671a40307826749b840269d085578ff756414'
  name: GnosisSafeProxy
  code: verified
  code_url: https://etherscan.io/address/0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8#code
  proxy_of: '0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8'
  copies: 651
  family: 0775fe28d9c3f6d4fa278c83457fdcc2
value:
  usd: 52
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner approve with approveHash, or swap it out with swapOwner, before its account moves to real
  code.
evidence_level: onchain
checks:
- id: single
  storage: '0x75c671a40307826749b840269d085578ff756414'
  slot: '0x0'
  is: '0x000000000000000000000000e51abdf814f8854941b9fe8e3a4f65cab4e7a4a8'
  says: the proxy runs the singleton in slot 0
  for:
  - evidence-1
  - proxy_of
  - what
- id: ver
  call: '0x75c671a40307826749b840269d085578ff756414'
  fn: VERSION()(string)
  is: 1.3.0
  says: Safe version 1.3.0
  for:
  - what
- id: owners
  call: '0x75c671a40307826749b840269d085578ff756414'
  fn: getOwners()(address[])
  is:
  - '0x5a160e8d129acf91773371af4620c7dbf66c4f2c'
  says: one owner
  for:
  - justification
  - what
- id: thr
  call: '0x75c671a40307826749b840269d085578ff756414'
  fn: getThreshold()(uint256)
  is: '1'
  says: one approval is needed
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75c671a40307826749b840269d085578ff756414'
  is: '29007370000000000'
  says: 0.029 ETH at the block
  for:
  - what
- id: nonce
  call: '0x75c671a40307826749b840269d085578ff756414'
  fn: nonce()(uint256)
  is: '0'
  says: no Safe transaction executed
  for:
  - what
- id: nomodule
  call: '0x75c671a40307826749b840269d085578ff756414'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '10'
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled
  for:
  - notes
- id: o-code
  code: '0x5a160e8d129acf91773371af4620c7dbf66c4f2c'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: approve-sel
  selector: '0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8'
  fn: approveHash(bytes32)
  says: the singleton has approveHash
  for:
  - evidence-1
  - what
- id: approve-o
  call: '0x75c671a40307826749b840269d085578ff756414'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x5a160e8d129acf91773371af4620c7dbf66c4f2c'
  is: ''
  says: the owner can approve a hash by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-other
  call: '0x75c671a40307826749b840269d085578ff756414'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: a non-owner cannot approve
  for:
  - evidence-1
- id: swap-self
  call: '0x75c671a40307826749b840269d085578ff756414'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x5a160e8d129acf91773371af4620c7dbf66c4f2c'
  - '0x00000000000000000000000000000000000000ab'
  from: '0x75c671a40307826749b840269d085578ff756414'
  is: ''
  says: swapOwner succeeds when the Safe itself calls it
  for:
  - action
- id: swap-other
  call: '0x75c671a40307826749b840269d085578ff756414'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x5a160e8d129acf91773371af4620c7dbf66c4f2c'
  - '0x00000000000000000000000000000000000000ab'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS031
  says: swapOwner is refused to any other caller
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-75c671a4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 1-of-1 Safe 1.3.0 proxy (singleton 0xe51abdf8, slot 0): its only owner''s ECDSA signature stops
    counting if the owner''s account takes real code, but the owner can approve on chain with approveHash (patterns.md''s
    own PQ-19 example); the v=0 contract-signature path asks the old isValidSignature(bytes,bytes) with no code
    check and the signer picking the scheme, so it does not make the Safe not affected. Moved from rotate-signer-before-migrating
    to signed-shortcut-lost, INFORMATIONAL PQ-19. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes on the node and backs its claims (Safe 1.3.0, one owner and threshold one, 0.029 ETH, approveHash open to the owner and refused with GS030 to others, swapOwner only from the Safe itself); the rules name a Safe owner's approveHash as PQ-19, a migration notice rated INFORMATIONAL with impact liveness."
  claims: "0979f6f082a4cda6de52bd1270eb82cca3a1d0f86c7b5284b53f88ca214c93eb"
related: []
---

## What happens

This address is a Safe 1.3.0 wallet with one owner and a threshold of one; it holds 0.029 ETH and has run no Safe transaction. An owner whose account takes real code loses its off-chain ECDSA signature but still approves on chain with approveHash; an EIP-7702 delegation keeps working.

## Evidence

- [Safe 1.3.0 singleton](https://etherscan.io/address/0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8#code) behind this proxy has approveHash; a call from the owner succeeds at the block.

## Reviewer notes

### Mechanism

The proxy delegates every call to the singleton in storage slot 0, 0xe51abdf814f8854941b9fe8e3a4f65cab4e7a4a8, which answers VERSION 1.3.0. The Safe counts an owner's ECDSA signature by recovering it, and also counts an owner's on-chain approval made with approveHash (a non-owner is refused with GS030). The single owner has no code at the block. swapOwner succeeds only when the Safe itself calls it.

### Checks

- Header facts: this address alone, at block 26,438,999; 651 addresses run this code.
- Ruled out: the row's key-rotation issue: an owner with real code is not refused, it still approves on chain with approveHash, so what is lost is a signed shortcut.
- Ruled out: a module path around owner approvals: getModulesPaginated returns none.
- Ruled out: an owner already with real code: the owner's code is empty at the block.
- Ruled out: the other addresses running the same code: their state is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
