---
id: contract-12cdb359-rotate-signer-before-migrating
format: 2
title: Pool quotes fail if its signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the operations account can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12cdb359af88e63f0e1a30ce1dc0d917300c0637'
  code: bytecode
  code_url: https://etherscan.io/address/0x12cdb359af88e63f0e1a30ce1dc0d917300c0637#code
  proxy_of: '0x37ab5e12d9bef0daa4399eae9cac62c6ba9e904b'
  copies: 5
  family: 7cb4c09f4c1fd178f3b913b4c5a54eb6
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the operations account call updateSigner with a new key before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer-cmp
  bytecode: '0x37ab5e12d9bef0daa4399eae9cac62c6ba9e904b'
  has: 6035546001600160a01b0316620035b2838363ffffffff620039aa16565b6001600160a01b031614
  says: trade loads the stored signer (slot 0x35), recovers the quote signer and compares the two
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  call: '0x12cdb359af88e63f0e1a30ce1dc0d917300c0637'
  data: '0x58ca9a58000000000000000000000000000000000000000000000000000000000000002000000000000000000000000012cdb359af88e63f0e1a30ce1dc0d917300c063700000000000000000000000000000000000000000000000000000000000000000000000000000000000000002057cfb9fd11837d61b294d514c5bd03e5e7189a0000000000000000000000002057cfb9fd11837d61b294d514c5bd03e5e7189a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000005f5e1000000000000000000000000000000000000000000000000000000000005f5e1000000000000000000000000000000000000000000000000056bc75e2d631000000000000000000000000000000000000000000000000000000000000000009c4000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041b3d1bf7627bdacff2c808e0946b932f1d77eea730285a4faa49cede4173efa6a0c44f0c8853f54cbfb93e6137c815ee4878917b24d7b30c7a052e12d36b28eb61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7e277614644409a69ea70df5cfcb114e4a51676d'
  reverts_with: 'HashflowSpotPubPool: Invalid signer'
  says: a trade from the router signed by another key is refused as an invalid signer
  for:
  - evidence-1
  - what
- id: router-guard
  call: '0x12cdb359af88e63f0e1a30ce1dc0d917300c0637'
  data: '0x58ca9a58000000000000000000000000000000000000000000000000000000000000002000000000000000000000000012cdb359af88e63f0e1a30ce1dc0d917300c063700000000000000000000000000000000000000000000000000000000000000000000000000000000000000002057cfb9fd11837d61b294d514c5bd03e5e7189a0000000000000000000000002057cfb9fd11837d61b294d514c5bd03e5e7189a000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000000000000000000000000000000000005f5e1000000000000000000000000000000000000000000000000000000000005f5e1000000000000000000000000000000000000000000000000056bc75e2d631000000000000000000000000000000000000000000000000000000000000000009c4000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041b3d1bf7627bdacff2c808e0946b932f1d77eea730285a4faa49cede4173efa6a0c44f0c8853f54cbfb93e6137c815ee4878917b24d7b30c7a052e12d36b28eb61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'HashflowSpotPubPool: Unauthorized router'
  says: trade is open only to authorized routers
  for:
  - what
- id: signer
  call: '0x12cdb359af88e63f0e1a30ce1dc0d917300c0637'
  fn: getSigner()(address)
  is: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  says: the stored signer key
  for:
  - what
- id: signer-eoa
  code: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  is: empty
  says: the signer is an account without code at the block, so it signs today
  for:
  - what
- id: ops
  call: '0x12cdb359af88e63f0e1a30ce1dc0d917300c0637'
  fn: getOperations()(address)
  is: '0x377be7e1fd5f25933e23eae5b3c73e0fb52a6ad6'
  says: the operations account
  for:
  - action
- id: ops-eoa
  code: '0x377be7e1fd5f25933e23eae5b3c73e0fb52a6ad6'
  is: empty
  says: the operations account is an account without code, able to send transactions
  for:
  - justification
- id: rotate-ok
  call: '0x12cdb359af88e63f0e1a30ce1dc0d917300c0637'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x377be7e1fd5f25933e23eae5b3c73e0fb52a6ad6'
  is: 0x
  says: updateSigner called by the operations account succeeds
  for:
  - action
  - justification
- id: rotate-guard
  call: '0x12cdb359af88e63f0e1a30ce1dc0d917300c0637'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  reverts_with: 'HashflowPool: Account not authorized to perform this operation'
  says: updateSigner refuses any other caller, the signer included
  for:
  - action
  - justification
- id: pause-check
  bytecode: '0x37ab5e12d9bef0daa4399eae9cac62c6ba9e904b'
  has: 603a54600160a01b900460ff16156200169c57
  says: trade reverts as paused when the byte at bit 160 of slot 0x3a is set
  for:
  - what
- id: pause-slot
  storage: '0x12cdb359af88e63f0e1a30ce1dc0d917300c0637'
  slot: 58
  is: '0x000000000000000000000100bcf096cd593f656fee04f54df955ebcf6e21d6d9'
  says: the trading-paused byte (bit 160) of slot 0x3a is zero
  for:
  - what
- id: trade-tx
  tx: '0x87636c8359e4443fdc2c53563078b39d11433d0eff4ae813b440124a87d74a30'
  to: '0x1111111254fb6c44bac0bed2854e76f90643097d'
  ok: true
  says: the January 2022 aggregator trade succeeded
  for:
  - evidence-2
- id: trade-log
  logs: '0x12cdb359af88e63f0e1a30ce1dc0d917300c0637'
  topic: '0xb709ddcc6550418e9b89df1f4938071eeaa3f6376309904c77e15d46b16066f5'
  from: 13982282
  to: 13982282
  count: 1
  has: 0267616e64616c6674686562726f776e67786d786e69000ee92bbc52893b
  says: the pool logged one trade in that block, with the quote id of that transaction
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12cdb359, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x12cdb359 is a Hashflow pool clone of unverified code 0x37ab5e12 that
    accepts a trade only when the quote''s ECDSA signer equals its stored key 0x244abe1c (no code, 1,122 transactions),
    with no ERC-1271 and no fixed gas; the operations account 0x377be7e1 (no code, 156 transactions) can replace
    it with updateSigner: PQ-17 migration notice, INFORMATIONAL. Trading is not paused and an authorized router
    still reaches the check; the pool holds about $2. Bytecode evidence only, so it stays a candidate; whose and
    project are empty. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node confirms the slot 0x35 signer compare and Invalid signer revert from the router, pause byte zero, and updateSigner callable by the code-less operations account only."
  claims: "181794c4f06e88d9099d0c2c3eee8eeff455e2b67d1f8f42e0ebb332a61333c8"
related: []
---

## What happens

This Hashflow pool fills a trade from an authorized router only when the quote carries an ECDSA signature of its stored signer key. If that key's account takes real code, every quote is refused; an EIP-7702 delegation keeps working. Trading is not paused at the block.

## Evidence

- The [pool's code](https://etherscan.io/address/0x37ab5e12d9bef0daa4399eae9cac62c6ba9e904b#code) compares the recovered address with the stored signer and reverts with "Invalid signer".
- A [trade in January 2022](https://etherscan.io/tx/0x87636c8359e4443fdc2c53563078b39d11433d0eff4ae813b440124a87d74a30) succeeded and the pool logged its fill.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x37ab5e12. trade (0x58ca9a58) first requires the caller to be an authorized router (mapping at slot 0x3c; the router 0x7e277614 is authorized) and the trading-paused byte of slot 0x3a (bit offset 160) to be zero, else 'Trading is paused'. It then recovers the quote signer with OpenZeppelin ECDSA (helper at 0x39aa, STATICCALL forwarding all gas) and requires it to equal the address in slot 0x35 (getSigner, 0x244abe1c), else 'HashflowSpotPubPool: Invalid signer'. A simulated trade from the router with a foreign signature reverts with that reason at the block, so the signature check is live. updateSigner(address) writes slot 0x35 and is gated to msg.sender == operations (slot 0x36, 0x377be7e1, an account without code); a simulated call from it succeeds and one from the signer reverts. The signer and operations keys are both accounts without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: every STATICCALL in the implementation passes GAS.
- Ruled out: a paused pool: slot 0x3a has the trading-paused byte at zero, and the simulated trade gets past the pause check to the signature check.
- Ruled out: an ERC-1271 or second path for a signer with code: the recovered address is compared directly with the stored signer, with no other branch to accept it.
- Ruled out: a rated issue: the signer can stop quoting at any time; no one else holds a signature the pool rechecks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
