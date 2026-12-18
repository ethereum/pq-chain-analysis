---
id: contract-73ffff35-7702-own-key-only
format: 2
title: Batch-executor account stops working if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x73ffff350b3336616a3b33bd42d9f86c087795d3"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x73ffff350b3336616a3b33bd42d9f86c087795d3#code
  proxy_of:
  copies: 22319
  family: '0x4eeadbbd6e4749de228b36a7e51ee0604be4ec695cdca60a5c2d3db0c49590cd'
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.'
evidence_level: bytecode
checks:
- id: deleg
  code: '0x73ffff350b3336616a3b33bd42d9f86c087795d3'
  is: delegation
  target: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  says: 'the account''s code is an EIP-7702 delegation to unverified logic at 0x411d38d2'
  for:
  - what
  - evidence-3
  - justification
- id: nonce
  nonce: '0x73ffff350b3336616a3b33bd42d9f86c087795d3'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x73ffff350b3336616a3b33bd42d9f86c087795d3'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: 5b148015610610575073ffffffffffffffffffffffffffffffffffffffff82163014
  says: the recovery helper returns true only when there is no recovery error and the masked recovered address equals ADDRESS
  for:
  - action
  - evidence-1
  - justification
  - what
- id: revert
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: 5b6105c0576040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152601160248201527f696e76616c6964207369676e6174757265
  says: 'a false result from that helper reverts ''invalid signature'''
  for:
  - evidence-1
  - what
- id: sel1
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: 63136a91291461
  says: the dispatcher routes selector 0x136a9129
  for:
  - evidence-1
- id: sel2
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: 63ecc431991461
  says: the dispatcher routes selector 0xecc43199
  for:
  - evidence-1
- id: erc1271
  selector: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  fn: 'isValidSignature(bytes32,bytes)'
  says: the logic has an ERC-1271 isValidSignature
  for:
  - evidence-2
- id: own-1271
  bytecode: '0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2'
  has: 5b600061037f83836105c5565b61038a5760006103ac565b7f1626ba7e
  says: isValidSignature calls the same helper at offset 0x5c5 and returns 0x1626ba7e only when it gives true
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
  note: "tools/verify_card.py, another model, from --prepare: own, revert, sel1, sel2 and own-1271 show every signed entry and isValidSignature pass only on a recovery equal to ADDRESS; deleg, nonce 1 and bal 0 confirm evidence-3"
  claims: "e8c7264a76f66d8d58268023d79d6eda882a4e1d39e2985dc49029728ea1e6f6"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. Its signed calls and its ERC-1271 answers pass only on a signature from its own key. As real code its key would recover nothing and it could not send transactions, so it could no longer act.

## Evidence

- The [account's logic](https://etherscan.io/address/0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2#code) runs a signed call or batch only when the signature recovers the account itself, else it reverts 'invalid signature'.
- Its [isValidSignature](https://etherscan.io/address/0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2#code) uses the same check; the logic has no owner or other key.
- The [account](https://etherscan.io/address/0x73ffff350b3336616a3b33bd42d9f86c087795d3) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic at 0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2 (3,861 bytes). The dispatcher has 0x136a9129(calls, deadline, signature), 0xecc43199(target, value, data, deadline, signature), isValidSignature and the ERC-721 receiver hook. The signed entries' message covers CALLER and the deadline (built at offsets 0x1fa and 0x421) as an Ethereum signed message (0xe84), but not the calls, target, value or data, so one signature lets the caller it names run any calls, repeatedly, until the deadline; a tryRecover-style helper recovers with precompile 1 (offset 0x7dd, all gas) and returns true only when the result equals ADDRESS (offsets 0x5c5-0x60f); otherwise the call reverts 'invalid signature' (offset 0x55a). No stored key, owner or module exists. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending, so it could no longer act. 22,319 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2)
- the delegate 0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x73ffff350b3336616a3b33bd42d9f86c087795d3: not verified
- Sourcify/Blockscout/Routescan for 0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another key or owner: the code reads no storage, and every recovery goes through the helper that compares with ADDRESS.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to precompile 1 forwards GAS (offset 0x7dc).
- Copies: 22319 accounts delegate to 0x411d38d27f6f2c7f3b70ff29dada64cbd7bfa9b2 at block 26,650,000 (XATU code diffs); they share the code 0xef0100 + the delegate, and this card is the one that holds the most ETH.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; corrections: the signed message covers the caller and a deadline, not the calls; `copies` (22319) is the finder's scan count and stays unconfirmed until its list is published.
