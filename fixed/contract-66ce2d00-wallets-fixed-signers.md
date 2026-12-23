---
id: contract-66ce2d00-wallets-fixed-signers
format: 2
title: Two-of-two fixed-owner wallet locks once one owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; before that, both owners can sign the funds
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  code: decompiled
  code_url: code/0xdc5c624699dda832e8efa2fdcfd4163caff8de5e2f4828c81e2bbb178b792046.sol
  copies: 4
  family: 68cd724fe9c6c25b6201b509cd82653e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before either owner moves its account to real code, have both owners sign its ETH, USDT and LINK out to
  a wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  has: 80631398a5f6146100c857806398ad68a7146100f3578063a0e67e2b14610229578063c6a2a9f114610295578063d0590bad146102c0578063d74f8edd1461032957
  says: the dispatcher lists six functions; none sets owners
  for:
  - what
- id: reqc
  bytecode: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  has: 6002548751101515156107e057600080fd
  says: the signature count must be at least the required count (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  has: 5060206040516020810390808403906000865af1
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  has: 200190815260200160002060009054906101000a900460ff161515610acb57600080fd
  says: each recovered address must be flagged as an owner
  for:
  - evidence-1
  - what
- id: distinct
  bytecode: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  has: ffffffffffffffffffffffffffffff161415610b3f57600080
  says: a recovered address equal to an earlier one is rejected
  for:
  - evidence-1
  - what
- id: sstore
  bytecode: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  has: 6001600354016003819055508573ffffffff
  says: the spend increments the nonce in slot 3
  for:
  - what
- id: send
  bytecode: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  has: 166108fc8590811502
  says: the ETH spend pays with a 2,300-gas transfer
  for:
  - action
- id: owners
  call: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  fn: getOwners()(address[])
  is:
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - '0x234d65767f634234f0b3b94c75d5bab33f8041da'
  says: the wallet has two owners
  for:
  - action
  - justification
  - what
- id: req
  call: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  fn: getRequired()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  is: 14400000000000
  says: the wallet holds 0.0000144 ETH
  for:
  - action
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  is: 51362
  says: the wallet holds 0.05 USDT
  for:
  - action
  - what
- id: no1271a
  bytecode: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: c0
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x234d65767f634234f0b3b94c75d5bab33f8041da'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x66ce2d00293ea0c3ed53254619a61d9192e564c0'
  is: '1010000000000000'
  says: the wallet also holds 0.00101 LINK
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-66ce2d00, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/action: the wallet also holds 0.00101 LINK; say ''its ETH, USDT and LINK lock'' and have
    both owners sign all three out, not ''both balances'' (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Ownbit-style 2-of-2 wallet: spends need both fixed owners'' ECDSA signatures (getRequired
    = 2, distinct owners); the caller never counts; no setter. Locks once either owner takes real code. Re-rated
    HIGH to INFORMATIONAL, PQ-17. The refuter objected only to the balances the action names; the reader corrected
    them (with a balance check) and the card passed.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the spend (no caller check) and first calls each migrated owner's wallet, which vouches; the 2,300-gas transfer (PUSH2 0x08fc at 0x3df) pays DUP6, the same calldata destination the signature check hashes (DUP7 into the check called at 0x3b0), and the runtime has no CALLER check, so the owners can pay a plain account."
related: []
---

## What happens

This wallet spends only on ECDSA signatures of both its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner has real code, its ETH, USDT and LINK lock.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x66ce2d00293ea0c3ed53254619a61d9192e564c0#code) recovers each signature with ecrecover and requires getRequired (two) distinct stored owners.

## Reviewer notes

### Mechanism

Unverified older Ownbit-style code, read from the disassembly. The dispatcher lists six functions (getRequired, the spend 0x98ad68a7, getOwners, the nonce getter, generateMessageToSign, MAX_OWNER_COUNT); none sets owners. The spend requires the v, r and s arrays to have equal length, the signature count to be at most the owner count (slot 1) and at least the required count (slot 2, two at the block), recovers each signature with the precompile forwarding all remaining gas, requires every recovered address to be flagged in the owner mapping (slot 0) and rejects a recovered address equal to an earlier one. The two SSTOREs both write the spend nonce (slot 3), one in the ETH branch and one in the ERC-20 branch; the ETH branch pays with a 2,300-gas transfer. CALLER does not appear in the runtime. getOwners returns two owners, both empty accounts at the block; the spend nonce is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace owners or the required count: both SSTOREs write the nonce in slot 3; there is no delegatecall.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas.
- Ruled out: owners already with code: both owners are empty accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
