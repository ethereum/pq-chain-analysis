---
id: contract-b6071602-wallets-fixed-signers
format: 2
title: Ownbit-style 1-of-1 wallet locks its USDT once its one owner takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only once the sole owner moves to real code; before that, the owner can still sign the USDT
  out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb607160241819210ba61f71300d52d4b8f57951e'
  code: decompiled
  code_url: code/0xeef08840ae99246e3d587c603625a1f7e873ea100fc99b638f4c7a4757748cb6.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before its account takes real code, have the owner sign the USDT out to a wallet whose owner can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xb607160241819210ba61f71300d52d4b8f57951e'
  has: 63a38d190d1161004d578063a38d190d146101af578063a8fcc417146101d9578063c6a2a9f114610203578063d74f8edd1461022d576100c756
  says: the dispatcher lists the owner/required getters and the token pull-in and spend selectors; none replaces
    an owner
  for:
  - what
- id: ecrec
  bytecode: '0xb607160241819210ba61f71300d52d4b8f57951e'
  has: 6020604051602081039080840390855afa
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0xb607160241819210ba61f71300d52d4b8f57951e'
  has: 205f9054906101000a900460ff16610b7f57
  says: each recovered address must be flagged in the owner mapping
  for:
  - evidence-1
  - justification
  - what
- id: owners
  call: '0xb607160241819210ba61f71300d52d4b8f57951e'
  fn: getOwners()(address[])
  is:
  - '0x9452b7a465234906b9bf1e978b47e6f33b5ac431'
  says: the wallet has one stored owner
  for:
  - action
  - justification
  - what
- id: req
  call: '0xb607160241819210ba61f71300d52d4b8f57951e'
  fn: getRequired()(uint256)
  is: 1
  says: one owner signature is needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c0
  code: '0x9452b7a465234906b9bf1e978b47e6f33b5ac431'
  is: empty
  says: the owner has no code
  for:
  - action
  - what
- id: no1271a
  bytecode: '0xb607160241819210ba61f71300d52d4b8f57951e'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0xb607160241819210ba61f71300d52d4b8f57951e'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb607160241819210ba61f71300d52d4b8f57951e'
  is: '2999999'
  says: the wallet holds 3 USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b6071602, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Ownbit-style wallet (3 USDT): one stored owner, getRequired() = 1; locks once that
    owner takes real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This wallet moves out its token only when its one stored owner signs with ECDSA; the caller need not be the owner. Once the owner moves to real code it can no longer sign that approval; an EIP-7702 delegation still works. Its 3 USDT locks once the owner has real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xb607160241819210ba61f71300d52d4b8f57951e#code) recovers each signature with the precompile and checks it against the stored owner mapping.

## Reviewer notes

### Mechanism

Unverified Ownbit-style code, read from the disassembly (no verified source). getRequired (0x1398a5f6) returns storage slot 2, held at 1 at the block. The token pull-in path (unresolved 0x7c99df4a) builds an eth_sign-prefixed hash of the call data, checks the signature count is between the required count and the owner count (slot 1, held at 1), recovers each signature with the precompile forwarding all remaining gas, and requires each recovered address to be flagged in the owner mapping; the caller is never compared against a signer. getOwners (0xa0e67e2b) returns the single stored owner 0x9452b7a465234906b9bf1e978b47e6f33b5ac431, so the required count equals the owner count: one signature from that one owner moves the token. The runtime has only two SSTOREs, to a nonce-like counter and the sequence window; no setter touches the owner mapping or the required count, and there is no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace the owner or the threshold: the only SSTOREs in the runtime write a counter and a sequence window, never the owner mapping or the required-count slot; no delegatecall.
- Ruled out: owner already with code: the one stored owner's account is empty at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas; the ERC-20 transfer call also forwards all gas.
- Ruled out: the same design at 0xcfa5259e and other copies: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
