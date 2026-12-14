---
id: contract-019fe7d9-rotate-signer-before-migrating
format: 2
title: Pool stops trading if its quote signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the operations account can replace
  the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  code: bytecode
  code_url: https://etherscan.io/address/0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1#code
  proxy_of: '0x29bfd2e66e430826b0d0a4629c251bcd1a261dbc'
  copies: 6
  family: c38772ff68a4d6be181b7df95134e4ab
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the quote signer with updateSigner from the operations account before that signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  has: 363d3d373d3d3d363d7329bfd2e66e430826b0d0a4629c251bcd1a261dbc5af4
  says: the address's code is a minimal clone that delegates every call to 0x29bfd2e66e430826b0d0a4629c251bcd1a261dbc
  for:
  - evidence-1
  - what
- id: invalid-signer
  bytecode: '0x29bfd2e66e430826b0d0a4629c251bcd1a261dbc'
  has: 48617368666c6f77506f6f6c3a20496e76616c6964207369676e6572
  says: 'the implementation''s code holds the revert text ''HashflowPool: Invalid signer'''
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x29bfd2e66e430826b0d0a4629c251bcd1a261dbc'
  has: 6035546001600160a01b031662003c4d838363ffffffff6200404216565b6001600160a01b03161462003c765760405162461bcd60e51b815260040162000a999062005adc56
  says: the code loads storage slot 0x35, compares it with the result of the routine at 0x4042, and otherwise reverts
    with the message at 0x5adc
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x29bfd2e66e430826b0d0a4629c251bcd1a261dbc'
  has: 6001868686866040516000815260200160405260405162004344949392919062004ec1565b6020604051602081039080840390855afa
  says: the code makes a STATICCALL to precompile 1 (ecrecover) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x29bfd2e66e430826b0d0a4629c251bcd1a261dbc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - what
- id: no1271-legacy
  selector: '0x29bfd2e66e430826b0d0a4629c251bcd1a261dbc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation's code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: signer
  storage: '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  slot: 53
  is: '0xf18c4daad6db901e84dd6c10c9a76977235cfae0'
  says: storage slot 0x35 holds the signer 0xf18c4daad6db901e84dd6c10c9a76977235cfae0
  for:
  - what
- id: signer-code
  code: '0xf18c4daad6db901e84dd6c10c9a76977235cfae0'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: ops
  call: '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  fn: getOperations()(address)
  is: '0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d'
  says: getOperations returns 0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ops-nonce
  nonce: '0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d'
  is: 219
  says: the operations account has sent 219 transactions
  for:
  - what
- id: rotate-ok
  call: '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d'
  is: 0x
  says: updateSigner(0x…dead) called from the operations account succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-others
  call: '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  data: '0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: Account not authorized
  says: updateSigner called from another address reverts with 'Account not authorized'
  for:
  - action
  - evidence-2
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  is: 1
  says: USDT balanceOf the pool is 1 base unit
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  is: 0
  says: USDC balanceOf the pool is 0
  for:
  - what
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  is: 0
  says: DAI balanceOf the pool is 0
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  is: 0
  says: the pool's ETH balance is 0
  for:
  - what
- id: recent
  logs: '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  topic: '0xb709ddcc6550418e9b89df1f4938071eeaa3f6376309904c77e15d46b16066f5'
  from: 26437000
  count: 0
  says: the pool emitted no trade event in blocks 26,437,000 to 26,438,999
  for:
  - what
- id: router
  call: '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  fn: _authorizedRouter(address)(bool)
  args:
  - '0x7e277614644409a69ea70df5cfcb114e4a51676d'
  is: true
  says: _authorizedRouter returns true for 0x7e277614644409a69ea70df5cfcb114e4a51676d
  for:
  - evidence-3
- id: trade-tx
  tx: '0xc3263a22b679b4875450b4f145756de9de903aadcb60f58a1838a9b01d89dbee'
  to: '0x7e277614644409a69ea70df5cfcb114e4a51676d'
  ok: true
  says: the transaction to 0x7e277614644409a69ea70df5cfcb114e4a51676d succeeded
  for:
  - evidence-3
- id: trade-log
  logs: '0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1'
  topic: '0xb709ddcc6550418e9b89df1f4938071eeaa3f6376309904c77e15d46b16066f5'
  from: 14479176
  to: 14481175
  min: 1
  says: the pool emitted at least one trade event in blocks 14,479,176 to 14,481,175
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-019fe7d9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: Hashflow pool clone trades need one stored quote
    signer, which the operations account can replace with updateSigner today. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "1ce3b533483e92989b473e156d01d1ff9526a51bf97db36200b59358e81118aa"
related: []
---

## What happens

This pool trades only on quotes its one stored signer signs with ECDSA; if that account takes real code, every trade fails. An EIP-7702 delegation keeps working. Its operations account can replace the signer. It is dormant: it holds 1 base unit of USDT and no ETH, USDC or DAI.

## Evidence

- The [pool code](https://etherscan.io/address/0x29bfd2e66e430826b0d0a4629c251bcd1a261dbc#code) recovers the quote's signer with ECDSA and reverts with "Invalid signer" unless it is the stored signer.
- [updateSigner](https://etherscan.io/address/0x019fe7d9a69e3b2ee8a55ef89430a4311c300cd1) runs when the operations account 0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d calls it, and reverts for anyone else.
- A [trade](https://etherscan.io/tx/0xc3263a22b679b4875450b4f145756de9de903aadcb60f58a1838a9b01d89dbee) reached the pool through the router 0x7e277614644409a69ea70df5cfcb114e4a51676d in block 14,481,175.

## Reviewer notes

### Mechanism

The address is a 45-byte clone of 0x29bfd2e66e430826b0d0a4629c251bcd1a261dbc (unverified; its revert strings say HashflowPool). The trade path at 0x3c19 loads the signer from slot 0x35, calls the ECDSA recover routine at 0x4042 (65-byte signature, then STATICCALL to precompile 1 with all gas at 0x4350), and reverts with 'HashflowPool: Invalid signer' (0x5adc) unless they match; both branches of the path (0x3c30 and 0x3cdf) do the same. Fewest keys on the signed path: one, the signer 0xf18c4daad6db901e84dd6c10c9a76977235cfae0, an account with no code and nonce 0. updateSigner (0x2c49) requires CALLER == slot 0x36 (operations, 0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d, an account with no code and nonce 219), writes slot 0x35 and clears a small flag mapping; it pays nothing out, and an eth_call from the operations account at the block succeeds. The pool is permissioned and router 0x7e277614644409a69ea70df5cfcb114e4a51676d is still authorized.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: ERC-1271: neither isValidSignature selector is in the implementation's code.
- Ruled out: Unused implementation: this address is an initialized clone with its own signer, operations account and pool name, and it traded in block 14,481,175.
- Ruled out: Fixed gas: the recovery STATICCALL forwards GAS, so nothing breaks under EIP-8151 without a migration.
- Ruled out: A payout needed before rotation: updateSigner only writes storage, and the call from the operations account succeeds at the block.
- Ruled out: Other copies of this code (5 more addresses in the study's family) are not judged here.

### Questions

- Has anything traded through this pool after block 14,481,175? The study's lead shows no call in the 90 days to the block, but only one 2,000-block window was read here.
- Who holds the signer key 0xf18c4daad6db901e84dd6c10c9a76977235cfae0 (the pool's market maker or another quote service)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
