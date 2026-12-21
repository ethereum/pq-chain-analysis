---
id: contract-11590cd0-7702-own-key-only
format: 2
title: Executor account stops working if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x11590cd098a0a7868eacb75bb885d2493a3ed7de"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x11590cd098a0a7868eacb75bb885d2493a3ed7de#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 71
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0x11590cd098a0a7868eacb75bb885d2493a3ed7de'
  is: delegation
  target: '0x2cc7ffa34948c1e021d393faec60524f174ba09e'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x2cc7ffa3'
  for:
  - what
  - evidence-3
  - justification
  - whose
- id: nonce
  nonce: '0x11590cd098a0a7868eacb75bb885d2493a3ed7de'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x11590cd098a0a7868eacb75bb885d2493a3ed7de'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x2cc7ffa34948c1e021d393faec60524f174ba09e'
  has: 5b905073ffffffffffffffffffffffffffffffffffffffff81163014610278576040517f8baa579f
  says: 'the masked recovered address must equal ADDRESS, else the call reverts with InvalidSignature() (0x8baa579f)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel
  bytecode: '0x2cc7ffa34948c1e021d393faec60524f174ba09e'
  has: 63d570ea2f1461
  says: the dispatcher routes the signed batch selector 0xd570ea2f
  for:
  - evidence-1
- id: self1
  bytecode: '0x2cc7ffa34948c1e021d393faec60524f174ba09e'
  has: 5b333014610144576040517f82b42900
  says: 'CALLER must equal ADDRESS, else Unauthorized() (0x82b42900)'
  for:
  - action
  - evidence-2
  - what
- id: self2
  bytecode: '0x2cc7ffa34948c1e021d393faec60524f174ba09e'
  has: 5b60603330146101a1576040517f82b42900
  says: a second function has the same caller check
  for:
  - evidence-2
- id: exec
  selector: '0x2cc7ffa34948c1e021d393faec60524f174ba09e'
  fn: 'execute(address,uint256,bytes)'
  says: the logic has execute
  for:
  - evidence-2
- id: batch
  selector: '0x2cc7ffa34948c1e021d393faec60524f174ba09e'
  fn: 'executeBatch((address,uint256,bytes)[])'
  says: the logic has executeBatch
  for:
  - evidence-2
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md'
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: 'https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md'
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own and self1/self2 show the signed batch needs a recovery equal to ADDRESS and execute/executeBatch need CALLER==ADDRESS; deleg, nonce and bal back the account facts"
  claims: "70948bb3efdf7428b86b52dd9532b932fbfedb61c4894527a282658d956f35b2"
related: []
---

## What happens

This account runs unverified executor logic through an EIP-7702 delegation, which keeps working. Calls run only when the account calls itself or signs a batch with its own key. As real code its key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [account's logic](https://etherscan.io/address/0x2cc7ffa34948c1e021d393faec60524f174ba09e#code) runs a signed batch only when the signature recovers the account itself, else InvalidSignature().
- Its [execute and executeBatch](https://etherscan.io/address/0x2cc7ffa34948c1e021d393faec60524f174ba09e#code) refuse any caller but the account itself.
- The [account](https://etherscan.io/address/0x11590cd098a0a7868eacb75bb885d2493a3ed7de) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x2cc7ffa34948c1e021d393faec60524f174ba09e (3,456 bytes). execute (0xb61d27f6) and executeBatch (0x34fcd5be) require CALLER == ADDRESS (offsets 0x169 and 0x10c respectively, else Unauthorized()). The signed batch 0xd570ea2f hashes the calls with a nonce, recovers the signature with precompile 1 (offset 0x664, all gas) and requires the result to equal ADDRESS (offsets 0x22a-0x246, else InvalidSignature()), then stores the next nonce (offset 0x292). nonces (0x7ecebe00) and 0x9943fb6d are views. No stored key, owner or module exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so what it holds would lock. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2cc7ffa34948c1e021d393faec60524f174ba09e)
- the delegate 0x2cc7ffa34948c1e021d393faec60524f174ba09e is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x11590cd098a0a7868eacb75bb885d2493a3ed7de: not verified
- Sourcify/Blockscout/Routescan for 0x2cc7ffa34948c1e021d393faec60524f174ba09e: not verified
- value at block 26,650,000: 0.00 ETH + 1 priced token = $71
- Ruled out: another key or owner: the only recovery is compared with ADDRESS, and the only storage is the nonce map.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x663).

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: the caller-check offsets of execute and executeBatch; `whose` added to the `deleg` and `nonce` checks.
