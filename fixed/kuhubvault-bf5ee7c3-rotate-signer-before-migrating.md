---
id: kuhubvault-bf5ee7c3-rotate-signer-before-migrating
format: 2
title: KuhubVault refuses requests once a signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer account moves to real code; the owner can replace signer keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  name: KuhubVault
  code: bytecode
  code_url: https://etherscan.io/address/0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e#code
  copies: 3
  family: 8c4245bf6944f24560fbdce829a17c53
  admin: '0xabc50aee89c1b38d4ddc4ac0aee43647215ff7fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Add a new signer with addSigner and remove the old one with removeSigner before any signer account takes
  real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  bytecode: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  has: 7f059f08e7d7ba1c82eddc57afae67f80df851baf38a099607a779825038c3ce5b
  says: the code reads the SIGNER_ROLE membership mapping (keccak of the role and slot 0) for the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: caller-slot
  bytecode: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  has: 7f77ec717f1f7485a1bcd9d7f4ea0224ced4e6368fd7dfde49c906de383b228faa
  says: the code reads the caller role membership mapping for msg.sender
  for:
  - what
- id: invalid-signer
  bytecode: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  has: 7f815e1d64
  says: the code reverts with InvalidSigner() when the recovered address is not a signer
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: caller-role
  call: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8bfe560567f5ef297bfc2e8728847602f0c6320d642aeacddefd0ce5222ab6f8'
  - '0x0a09626764d9d50c7a6be57e9cc1294ca300dd74'
  is: true
  says: the router that calls the vault holds the caller role
  for:
  - what
- id: is-signer
  call: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  fn: isSigner(address)(bool)
  args:
  - '0xe2a855aafdb01e28e02786870341cf0a7ec45ebd'
  is: true
  says: the key that signed the cited request is a listed signer at the block
  for:
  - evidence-2
- id: tx
  tx: '0x6c64ddbba6c297ee886da07e0f6e30b36b4fc529d298a2775959cd3ce65d0e9b'
  to: '0x0a09626764d9d50c7a6be57e9cc1294ca300dd74'
  ok: true
  says: a request through the router succeeded
  for:
  - evidence-2
- id: event
  logs: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  topic: '0x6d8f61cdad90d215dc6ba44707dcfb4988d37e75d5755610c80edf4d6ce59d75'
  from: 26426417
  to: 26426417
  has: e2a855aafdb01e28e02786870341cf0a7ec45ebd
  says: the vault emitted its accepted-signature event naming the signer key in that block
  for:
  - evidence-2
  - what
- id: paused
  call: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  fn: paused()(bool)
  is: false
  says: the vault is not paused
  for:
  - what
- id: owner
  call: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  fn: owner()(address)
  is: '0xabc50aee89c1b38d4ddc4ac0aee43647215ff7fc'
  says: the owner that can add and remove signers
  for:
  - action
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xabc50aee89c1b38d4ddc4ac0aee43647215ff7fc'
  min: 1
  says: the owner key has sent transactions
  for:
  - action
  - evidence-3
- id: add-owner
  call: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xabc50aee89c1b38d4ddc4ac0aee43647215ff7fc'
  is: 0x
  says: the owner can add a signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rm-owner
  call: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  data: '0x0e316ab7000000000000000000000000e2a855aafdb01e28e02786870341cf0a7ec45ebd'
  from: '0xabc50aee89c1b38d4ddc4ac0aee43647215ff7fc'
  is: 0x
  says: the owner can remove a signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: add-other
  call: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  data: '0xeb12d61e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe9a8bac655d2d89a95697782f07534a94a581e3c'
  reverts_with: 'KuhubCommon: caller is not the owner'
  says: another caller cannot add a signer
  for:
  - evidence-3
- id: domain
  call: '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - KuhubVault
  - 1.0.0
  - 1
  - '0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract names itself KuhubVault in its signing domain
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf5ee7c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KuhubVault (unverified): requests need an ECDSA signature from a SIGNER_ROLE holder, no ERC-1271
    path; the owner (EOA, nonce 169, default admin) can replace signers with addSigner and removeSigner, and the
    vault is not paused. Migration notice: INFORMATIONAL PQ-17 (re-rated from LOW), candidate (bytecode). The family''s
    copy 0x2a41ffd5 (owner 0x703f..., holds nothing) is listed on the task. Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover, signer-slot and invalid-signer hold in the bytecode; add-owner, rm-owner and add-other show only the live owner rotates signers"
  claims: "8ccca9fc147c60173a06ef204ce28224ae4bce263eff9984ab5d9f56ee0d3746"
related: []
---

## What happens

For an approved caller, this vault checks with ECDSA that a key in its stored signer list signed each request. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The vault is not paused, and its owner can add and remove signers.

## Evidence

- The [contract code](https://etherscan.io/address/0xbf5ee7c3713850e458a6d4b810dcf45d6080bd7e#code) recovers the signer with ECDSA and rejects it unless it holds the signer role.
- In [this transaction](https://etherscan.io/tx/0x6c64ddbba6c297ee886da07e0f6e30b36b4fc529d298a2775959cd3ce65d0e9b) the vault accepts a request signed by a listed signer key.
- The [owner](https://etherscan.io/address/0xabc50aee89c1b38d4ddc4ac0aee43647215ff7fc) can add and remove signer keys; another caller is refused.

## Reviewer notes

### Mechanism

Read from bytecode (unverified; a decompiler output was used as a guide). Function 0x8d4e9f86(bytes32 nonce, uint256 deadline, address, address, uint256, uint256, bytes signature) reverts when paused, requires the caller to hold role 0x8bfe5605... (AccessControl mapping at slot 0, inner slot 0x77ec717f...), requires the deadline not passed and the nonce unused (mapping at slot 7), builds an EIP-712 digest (typehash 0x1eeb3c05...), recovers the signer with a STATICCALL to the ecrecover precompile forwarding all gas (PUSH1 0x01 GAS STATICCALL), reverts InvalidSigner (0x815e1d64) unless the recovered address holds SIGNER_ROLE 0xe2f4eaae... (inner slot 0x059f08e7...), marks the nonce used and emits an event with the signer. addSigner (0xeb12d61e) and removeSigner (0x0e316ab7) grant and revoke SIGNER_ROLE and revert for anyone but owner() with 'KuhubCommon: caller is not the owner'. owner() is the default admin, an EOA that has sent 169 transactions. The router 0x0a09626764d9d50c7a6be57e9cc1294ca300dd74, owned by the same EOA, holds the caller role and is the contract that called the vault in the cited transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: the bytecode has no isValidSignature selector (0x1626ba7e) and no EXTCODESIZE.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (PUSH1 0x01 GAS STATICCALL), so nothing breaks under the change with nobody migrating.
- Ruled out: a closed path: paused() is false at the block and the vault accepted signed requests in block 26,426,417; the owner can pause or unpause it.
- Ruled out: the family replay 0xead8fc04... runs on the copy 0x2a41ffd50918a05a37d4b48c6c8f337eb4a5efc6 (same 10,970-byte code, own owner 0x703f954b1d1e2fe928e9808cf6b57609a7c5dd32, nonce 1, holds no ETH or USDT at the block), not on this address; it is not cited. That copy is in use and is its own row; the family's third address was not identified.
- Ruled out: value: this address holds no ETH or priced tokens at the block, and the copy above holds no ETH or USDT, so neither holds more; the listed signer keys have sent no transactions, so who holds them is not shown and the action is addressed to the owner who can replace them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
