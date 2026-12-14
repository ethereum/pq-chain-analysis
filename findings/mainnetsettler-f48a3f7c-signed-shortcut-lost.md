---
id: mainnetsettler-f48a3f7c-signed-shortcut-lost
format: 2
title: 0x Settler takers with real code lose its permit fallback, not plain swaps
status: confirmed
severity: INFORMATIONAL
justification: A taker with real code loses only the permit fallback; it still approves AllowanceHolder and swaps.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  name: MainnetSettler
  label: '0x: Mainnet Settler 2'
  code: verified
  code_url: https://etherscan.io/address/0xf48a3f7c0575c85cf4529aa220caf3c055773f1c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 57
impact: liveness
action: Route takers whose accounts take real code to execute after a direct approval of AllowanceHolder, not executeWithPermit.
evidence_level: source
checks:
- id: fwd
  source: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 11527
  - 11534
  has: if (!_isForwarded()) {
  says: executeWithPermit takes a permit and runs only when AllowanceHolder forwards the call
  for:
  - what
- id: owner
  source: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 11555
  has: _dispatchPermit(_msgSender(), token, permitData);
  says: the permit's owner is the forwarded taker
  for:
  - action
  - what
- id: try
  source: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2055
  has: if (!token.fastPermit(owner, spender, amount, deadline, vs, r)) {
  says: the token's own permit is called first; the checks below run only if it fails
  for:
  - evidence-1
  - justification
  - what
- id: effects
  source: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2020
  has: if ((nonce == 0).or(token.fastAllowance(owner, spender) != amount)) {
  says: the fallback requires the allowance to equal the permitted amount
  for:
  - what
- id: rec
  source: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 2032
  has: let recovered := mload(staticcall(gas(), 0x01, 0x00, 0x80, 0x01, 0x20))
  says: the fallback recovers the signer through the ecrecover precompile with all gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 2033
  - 2035
  has: mstore(0x00, 0x8baa579f) // selector for `InvalidSignature()`
  says: it reverts unless the precompile returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  has: 631626ba7e
  absent: true
  says: the Settler's code never pushes the ERC-1271 isValidSignature selector
  for:
  - what
- id: exec
  source: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  lines:
  - 11513
  - 11525
  has: return _execute(slippage, actions);
  says: execute runs the swap with no permit or signature
  for:
  - action
  - justification
  - what
- id: pull
  source: '0xf48a3f7c0575c85cf4529aa220caf3c055773f1c'
  file: src/flat/MainnetTakerSubmittedFlat.sol
  line: 11072
  has: selector for `transferFrom(address,address,address,uint256)`
  says: the Settler pulls the taker's tokens through AllowanceHolder.transferFrom
  for:
  - action
  - justification
- id: tx
  tx: '0xdaff54e49a1c056de94752d5ff8a18bb6726b9f14b27b73e316ac6b4c31603ac'
  to: '0x55d8586b5c03b74122a772c24b7307db8be3dc31'
  ok: true
  says: the transaction of 2026-11-12 succeeded
  for:
  - evidence-2
  - what
- id: out
  logs: '0xccf5cf1d039f1a7b66be855b79b14a01d0a4dbd5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000f48a3f7c0575c85cf4529aa220caf3c055773f1c'
  - '0x00000000000000000000000055d8586b5c03b74122a772c24b7307db8be3dc31'
  from: 26395722
  to: 26395722
  min: 1
  says: in block 26,395,722 the Settler sent a token to the taker 0x55d8586b5c03b74122a772c24b7307db8be3dc31
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f48a3f7c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the swap in block 26,395,722 is about six days (43,277 blocks) before the reading
    at block 26,438,999, not a month; the bullet should say six days before (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: 0x MainnetSettler permit fallback recovers ECDSA only, no ERC-1271;
    a plain execute after a direct approval stays open. Refuter''s one objection (date of the cited swap) was fixed
    by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "cde97e4c18086a1abf4b05c4adc63c009eb0a9a42c1458b76aa0848b8f4e4ad8"
related: []
---

## What happens

This 0x Settler lets a taker attach a token permit to a swap. When the token's permit call fails, it checks the allowance and recovers the taker's signature with ECDSA only. A taker with real code then fails; an EIP-7702 delegation keeps working. The Settler is live, and plain swaps stay open.

## Evidence

- [safePermit](https://etherscan.io/address/0xf48a3f7c0575c85cf4529aa220caf3c055773f1c#code) recovers the signature with ECDSA and requires it to be the taker once the token's own permit fails.
- [A swap](https://etherscan.io/tx/0xdaff54e49a1c056de94752d5ff8a18bb6726b9f14b27b73e316ac6b4c31603ac) in which this Settler paid a bought token to the taker, in block 26,395,722.

## Reviewer notes

### Mechanism

executeWithPermit (lines 11527-11557) requires a call forwarded by AllowanceHolder 0x0000000000001fF3684f28c67538d4D072C22734 and passes the forwarded taker (_msgSender) as owner to _dispatchPermit, which handles ERC-2612 and DAI-style permits (native meta-transactions are disabled). SafePermit.safePermit first calls the token's own permit (line 2055). Only if that call fails does it check that the taker's nonce is non-zero and the allowance equals the amount (line 2020), rebuild the EIP-712 hash and call _checkSignature (lines 2025-2039): ecrecover through the precompile with all gas, reverting InvalidSignature unless the recovered address equals the taker. Under EIP-8151 a taker with real code recovers nothing, so this fallback reverts. The plain path execute (lines 11513-11525) needs no signature: the Settler pulls the sell token through AllowanceHolder.transferFrom (line 11072) on the taker's own approval.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in the Settler: the selector 0x1626ba7e is absent from its runtime code; the token's own permit, tried first, may accept ERC-1271 signatures, which this card does not judge (that is the token's card).
- Ruled out: deriveEOA (line 1650) uses ecrecover as curve arithmetic with no signer, and nothing in this code calls it.
- Ruled out: a fixed gas amount: the recovery passes gas() (line 2032).
- Ruled out: an owner, pause or upgrade path: none in the code read; the tool reads it as not upgradeable.
- Ruled out: PQ-15: the permit is checked in the same call that uses it, by the taker who sends the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
