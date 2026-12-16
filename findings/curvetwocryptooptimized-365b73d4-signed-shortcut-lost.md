---
id: curvetwocryptooptimized-365b73d4-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed permit recovers with ECDSA and the code holds no ERC-1271 selector; the direct approve
  call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x365b73d4769d0397b88c2072fcf3c1d424dead58#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  file: CurveTwocryptoOptimized.vy
  line: 5
  has: '@title CurveTwocryptoOptimized'
  says: the contract's title line names it
  for:
  - name
- id: permit-fn
  source: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1366
  - 1410
  has: def permit(
  says: the whole permit function, from its header to its return
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1366
  - 1410
  has: ecrecover(digest, _v, _r, _s)
  says: the permit function recovers the signer with the ecrecover precompile
  for:
  - justification
  - what
- id: compare
  source: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the recovered address is compared with the owner argument
  for:
  - evidence-1
  - what
- id: act-permit
  source: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  file: CurveTwocryptoOptimized.vy
  line: 1409
  has: self._approve(_owner, _spender, _value)
  says: permit approves for the owner argument
  for:
  - what
- id: approve-fn
  source: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  file: CurveTwocryptoOptimized.vy
  line: 1352
  has: 'def approve(_spender: address, _value: uint256) -> bool:'
  says: the approve function header
  for:
  - evidence-2
  - justification
  - what
- id: act-approve
  source: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve approves for the caller
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: supply
  call: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: guard-owner
  source: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  file: CurveTwocryptoOptimized.vy
  line: 1391
  has: assert _owner != empty(address)
  says: permit asserts the owner argument is not the zero address
  for:
  - what
- id: guard-deadline
  source: '0x365b73d4769d0397b88c2072fcf3c1d424dead58'
  file: CurveTwocryptoOptimized.vy
  line: 1392
  has: assert block.timestamp <= _deadline
  says: permit asserts the block timestamp is not after the deadline argument
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x365b73d4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed permit recovers with ECDSA and the code holds no ERC-1271 selector;
    the direct approve call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit recover and equality lines (1406), _approve lines 1409 and 1361, approve header, owner and deadline guards, no 1626ba7e selector, totalSupply 0; both halves present, no live/dormant claim made."
  claims: "4fba1be19175038f1355c4f36c523ca7fc07ae5ac05c8e836b39bacb51a01544"
related: []
---

## What happens

Permit asserts the owner is not the zero address (line 1391) and the deadline has not passed (line 1392), recovers the signer with ECDSA, requires it to equal the owner, approves. Approve approves for the caller. The code holds no ERC-1271 isValidSignature selector. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x365b73d4769d0397b88c2072fcf3c1d424dead58#code) compares the recovered address with the owner argument.
- [approve](https://etherscan.io/address/0x365b73d4769d0397b88c2072fcf3c1d424dead58#code) approves for the caller.

## Reviewer notes

### Mechanism

permit-fn and ecrecover show the signed function; compare shows the recovered address is checked against the owner argument; act-permit shows the approval. approve-fn and act-approve show the direct call. no-1271 shows no ERC-1271 selector in the code. supply shows the read total supply. guard-owner and guard-deadline show the two asserts before the recovery; the deadline is an argument of the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 selector in the code: no-1271 shows it absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
