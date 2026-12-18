---
id: contract-cf97a6e8-7702-own-key-only
format: 2
title: Batch-signing account's funds lock if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xcf97a6e811dc653786cac2ee9bc6e1a7ef5f63f6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcf97a6e811dc653786cac2ee9bc6e1a7ef5f63f6#code
  proxy_of:
  copies: 4
  family: '0x2e421363f638c9256975488aa0e19617501bf9649e735362a3401509f3f97e92'
  upgradeable:
  admin:
value:
  usd: 28
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xcf97a6e811dc653786cac2ee9bc6e1a7ef5f63f6'
  is: delegation
  target: '0x8bcf141798764819f5b60375c78cc622f425880c'
  says: the account's code is an EIP-7702 delegation to an unverified batch executor
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xcf97a6e811dc653786cac2ee9bc6e1a7ef5f63f6'
  is: 24
  says: 'the account''s transaction nonce is 24: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcf97a6e811dc653786cac2ee9bc6e1a7ef5f63f6'
  is: '0'
  says: the account holds no ETH
  for:
  - evidence-3
- id: addr
  bytecode: '0x8bcf141798764819f5b60375c78cc622f425880c'
  has: '306001600160a01b03166100db828686610290565b6001600160a01b0316146101265760'
  says: 'the code passes ADDRESS (the account) to a comparison with the result of a recovery helper'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x8bcf141798764819f5b60375c78cc622f425880c'
  has: '626164206f776e657220736967'
  says: 'the code holds the text "bad owner sig"'
  for:
  - evidence-1
- id: sel
  selector: '0x8bcf141798764819f5b60375c78cc622f425880c'
  fn: execute((address,uint256,bytes)[],bytes)
  says: 'the code has the selector of execute(calls, signature)'
  for:
  - evidence-2
  - what
- id: nonces
  selector: '0x8bcf141798764819f5b60375c78cc622f425880c'
  fn: nonces(address)
  says: 'the code has the selector of nonces(address)'
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account runs an unverified batch executor through an EIP-7702 delegation, which keeps working. Anyone may submit a batch, but it runs only on a signature recovering the account itself. As real code its key would recover nothing and it could not send, so what it holds locks.

## Evidence

- The [delegate's unverified code](https://etherscan.io/address/0x8bcf141798764819f5b60375c78cc622f425880c#code) compares the recovered signer with the account's own address and reverts with "bad owner sig".
- The [same code](https://etherscan.io/address/0x8bcf141798764819f5b60375c78cc622f425880c#code) has one signed entry, execute(calls, signature), and keeps its nonce per account.
- The [account](https://etherscan.io/address/0xcf97a6e811dc653786cac2ee9bc6e1a7ef5f63f6) delegates to this logic, has nonce 24 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x8bcf141798764819f5b60375c78cc622f425880c (bytecode only, 1,686 bytes). Read from a disassembly: the selectors are execute((address,uint256,bytes)[],bytes) (0x6171d1c9) and nonces(address). execute hashes the batch with the nonce kept in a mapping keyed by address(this), recovers the signer in a helper (pc 0x290, ecrecover by STATICCALL) and requires it to EQ ADDRESS (pc 0xc7-0xe9), else reverts with "bad owner sig". No stored key, owner or ERC-1271 path was found. As a delegation the account keeps recovering under EIP-8151; as real code ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds locks. 4 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x8bcf141798764819f5b60375c78cc622f425880c)
- the delegate 0x8bcf141798764819f5b60375c78cc622f425880c is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xcf97a6e811dc653786cac2ee9bc6e1a7ef5f63f6: not verified
- Sourcify/Blockscout/Routescan for 0x8bcf141798764819f5b60375c78cc622f425880c: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $28
- The delegate's source is not verified on Etherscan either; judged from a disassembly of its runtime code.
- Ruled out: another key, owner or module: the code has three selectors, one of them the Panic error.
- Copies: 4 accounts delegate to 0x8bcf141798764819f5b60375c78cc622f425880c at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
