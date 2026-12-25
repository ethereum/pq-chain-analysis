---
id: contract-65637ad0-rotate-signer-before-migrating
format: 2
title: Owner key of this account must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  code: bytecode
  code_url: https://etherscan.io/address/0x65637ad049554751c030869b2312cac0e9e8a50f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf9f269678aa8ccc8a6a86d63e2367afe8bec8c60'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the owner key with a call from the current owner before that owner's account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  is: contract
  says: the address has contract code
  for:
  - evidence-1
- id: owner
  call: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  fn: owner()(address)
  is: '0xf9f269678aa8ccc8a6a86d63e2367afe8bec8c60'
  says: the stored owner is this address
  for:
  - evidence-1
  - what
- id: ownercode
  code: '0xf9f269678aa8ccc8a6a86d63e2367afe8bec8c60'
  is: empty
  says: the owner account has no code
  for:
  - evidence-1
- id: ownernonce
  nonce: '0xf9f269678aa8ccc8a6a86d63e2367afe8bec8c60'
  min: 1
  says: the owner account has sent transactions
  for:
  - evidence-1
- id: ep
  call: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  fn: entryPoint()(address)
  is: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  says: the contract names one entry point address
  for:
  - what
- id: valid
  call: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x65637ad049554751c030869b2312cac0e9e8a50f'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0x10f5362dd795f96f53da6b379dff894e8d2377531e1170757d8931fee2fe8d6665ae617f1486192c525346101b8a9acfd69ef81bb10a24761f1ffb0d2d8334f41b'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0
  from: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  is: '0'
  override:
    '0x65637ad049554751c030869b2312cac0e9e8a50f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: with the owner replaced by a throwaway key, a signature by that key is accepted (returns 0) when called
    from the entry point
  for:
  - evidence-2
  - what
- id: wrong
  call: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x65637ad049554751c030869b2312cac0e9e8a50f'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0xc6bec7d5b395192ab5f3d67b66f1e1550c8af386b694d99b5822315cc93c24ca3ae12c480b973f914db2523df722ecb7c148a91151507044c5fbe2a3ce9bde711c'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0
  from: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  is: '1'
  override:
    '0x65637ad049554751c030869b2312cac0e9e8a50f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: the same call with a signature by another key is rejected (returns 1)
  for:
  - evidence-2
  - what
- id: stub
  call: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x65637ad049554751c030869b2312cac0e9e8a50f'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0xc6bec7d5b395192ab5f3d67b66f1e1550c8af386b694d99b5822315cc93c24ca3ae12c480b973f914db2523df722ecb7c148a91151507044c5fbe2a3ce9bde711c'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0
  from: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  is: '1'
  override:
    '0x65637ad049554751c030869b2312cac0e9e8a50f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with ERC-1271-answering code at the owner is still rejected, so the owner is not asked through
    ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: notep
  call: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0x65637ad049554751c030869b2312cac0e9e8a50f'
    - 0
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0x10f5362dd795f96f53da6b379dff894e8d2377531e1170757d8931fee2fe8d6665ae617f1486192c525346101b8a9acfd69ef81bb10a24761f1ffb0d2d8334f41b'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - 0
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'account: not from EntryPoint'
  override:
    '0x65637ad049554751c030869b2312cac0e9e8a50f':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: called from any other address the same function reverts
  for:
  - what
- id: xferown
  call: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xf9f269678aa8ccc8a6a86d63e2367afe8bec8c60'
  is: 0x
  says: a call from the owner to replace the owner succeeds
  for:
  - action
  - justification
  - what
- id: xferother
  call: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: the same call from another address reverts
  for:
  - action
  - justification
  - what
- id: validate-sel
  bytecode: '0x65637ad049554751c030869b2312cac0e9e8a50f'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x65637ad0, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL candidate at bytecode level (finding with the gaps the author named: seven
    unidentified selectors, so a second owner setter is not excluded); refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: valid/wrong/stub show owner-only ERC-4337 validation with no ERC-1271 path; xferown/xferother show owner-only replacement, matching PQ-17; owner is codeless with nonce 14."
  claims: "4654fb21edd3847c0e0b089a87e5d6919a0a9000837693d475b082f7791c9435"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the validation recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the owner's direct self-replacement call is the card's own point."
  claims: "e8109b68215676bdf297f7fe065095a9d8f9eefae4cef6944ba73318b8efec3b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "a6aea32211451baa485868bcd9c03a30fd29a209bd986761b8400264cfebce40"
related: []
---

## What happens

This contract accepts a signature only from its stored owner, and only when its entry point calls. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches. The owner can also replace itself directly.

## Evidence

- [Unverified code](https://etherscan.io/address/0x65637ad049554751c030869b2312cac0e9e8a50f#code) stores an owner with no code that has sent transactions.
- [A call](https://etherscan.io/address/0x65637ad049554751c030869b2312cac0e9e8a50f#code) accepts a throwaway owner's signature, and rejects another key's even with ERC-1271 code.

## Reviewer notes

### Mechanism

valid, wrong and stub show a signed-request function that returns 0 for the stored owner's signature and 1 otherwise, with no ERC-1271 branch. xferown and xferother show the owner replaces itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
