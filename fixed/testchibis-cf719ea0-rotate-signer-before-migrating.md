---
id: testchibis-cf719ea0-rotate-signer-before-migrating
format: 2
title: TestChibis signed mints stop if their signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed mints stop only if the signer moves its account to real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  name: TestChibis
  code: bytecode
  code_url: https://etherscan.io/address/0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b#code
  copies: 2
  family: 9529e6458d0d7f116d327a0dc64b5b56
  upgradeable: 'no'
  admin: '0x3e0f98ea1b916bb2373baf21c2c8e6ee970e1126'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Have the owner replace the signer key with setSignerWallet before that account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  fn: name()(string)
  is: TestChibis
  says: the contract's name is TestChibis
  for:
  - name
  - what
- id: ec
  bytecode: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  has: 600e60009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1660018686868660405160008152602001604052604051808581526020018460ff1660ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa1580156124c1573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16146125375760
  says: the mint code reads storage slot 14, calls precompile 1 (ecrecover) with all remaining gas and compares
    the recovered address with the slot
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  has: 56657269666965723a206e6f74207369676e6564206279204368696269732077616c6c6574
  says: 'the mint fails with the text ''Verifier: not signed by Chibis wallet'''
  for:
  - evidence-1
  - what
- id: slot
  storage: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  slot: '0xe'
  is: '0xb0006ddf9a360a87676cf7d499b278e7f9ff34dd'
  says: slot 14, the signer the mint checks, holds 0xb0006d...34dd
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0xb0006ddf9a360a87676cf7d499b278e7f9ff34dd'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - justification
  - what
- id: owner
  call: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  fn: owner()(address)
  is: '0x3e0f98ea1b916bb2373baf21c2c8e6ee970e1126'
  says: the owner is 0x3e0f...1126
  for:
  - action
  - what
- id: setter-sel
  selector: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  fn: setSignerWallet(address)
  says: the contract has a setSignerWallet(address) function
  for:
  - action
  - justification
- id: setter-store
  bytecode: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  has: 81600e60006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: that function's code writes an address to storage slot 14, the signer slot
  for:
  - action
  - what
- id: setter-owner
  call: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  fn: setSignerWallet(address)(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x3e0f98ea1b916bb2373baf21c2c8e6ee970e1126'
  is: '0x0000000000000000000000000000000000000001'
  says: a call from the owner to setSignerWallet succeeds
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  fn: setSignerWallet(address)(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same call from another address reverts
  for:
  - action
  - justification
  - what
- id: paused
  call: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  data: '0x16c61ccc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the paused flag reads true
  for:
  - what
- id: mint-reverts
  call: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  data: '0x5dc4eb1c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a well-formed signed mint call reverts at the block
  for:
  - what
- id: mint-tx
  tx: '0x800b89b4947e898ac148dbc2dcb4c0e3e2b6ac537aae5dc195becea5a4095f73'
  to: '0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b'
  ok: true
  says: a mint by signature succeeded in block 9,350,878
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cf719ea0, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TestChibis signed mints stop if their signer moves to real code. TestChibis is an NFT contract that
    mints a token to whoever brings a message signed by one stored signer key. If that signer''s account takes real
    code, its signatures stop counting; an EIP-7702 delegation keeps working. Minting is paused at the block, and
    the owner can replace the key. Have the owner replace the signer key with setSignerWallet before that account
    takes real code. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter agree.'
related: []
---

## What happens

TestChibis is an NFT contract that mints a token to whoever brings a message signed by one stored signer key. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Minting is paused at the block, and the owner can replace the key.

## Evidence

- [The contract's code](https://etherscan.io/address/0xcf719ea0525989ef1ed9522c8bbc6df4ff79144b#code) reads the stored signer, recovers the signer of the mint message and requires the two to match.
- [A mint by signature](https://etherscan.io/tx/0x800b89b4947e898ac148dbc2dcb4c0e3e2b6ac537aae5dc195becea5a4095f73) went through in block 9,350,878.

## Reviewer notes

### Mechanism

The mint function (selector 0x5dc4eb1c) checks that the message hash matches the data, calls the ecrecover precompile with all remaining gas, and requires the recovered address to equal the address in storage slot 14, else it reverts with 'Verifier: not signed by Chibis wallet'. There is no ERC-1271 branch: the only STATICCALL in the runtime code is that one. setSignerWallet(address) (0xd2039bf3), owner-only, writes slot 14. Slot 14 holds 0xb0006d...34dd, an account with no code (nonce 22), the address the dossier's traces recover in 310 mints in 2020. At the block a paused flag (0x16c61ccc, slot 16) reads 1 and a well-formed signed mint reverts with empty data. Read from the decompiler and opcodes; the code is unverified.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: the only STATICCALL in the code is the ecrecover call, so a signer with code is never asked (opcode walk).
- Ruled out: A direct path: the owner can also mint without a signature (0x1a8161d4), but it is owner-only, and paused as well; holders of tokens are unaffected.
- Ruled out: Another copy: the family has 2 addresses; only this one was read.
- Ruled out: Gas: the ecrecover call is made with GAS (all remaining gas), not a fixed amount, so nothing fails without a migration.
- Ruled out: Unpausing: the owner-only function 0xe272b892 accepted a call from the owner at the block, but what it sets is read from the decompiler, so the card says only that minting is paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
