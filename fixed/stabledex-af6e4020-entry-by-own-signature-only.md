---
id: stabledex-af6e4020-entry-by-own-signature-only
format: 2
title: StableDEX traders whose accounts take real code can no longer place orders
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a trader moves its own account to real code: it then cannot place new orders here.'
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  name: StableDEX
  code: verified
  code_url: https://etherscan.io/address/0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Withdraw ETH before moving a trader account to real code: withdraw sends ETH with a 2,300-gas transfer.'
evidence_level: source
checks:
- id: recover
  source: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  file: StableDEX.sol
  line: 183
  has: return ecrecover(check, v, r, s);
  says: verify returns the address ecrecover gives for the signed message
  for:
  - justification
  - what
- id: gate
  source: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  file: StableDEX.sol
  line: 191
  has: require(msg.sender == feeAddress);
  says: only the operator account stored as feeAddress can call makeOrder
  for:
  - evidence-1
  - what
- id: sig
  source: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  file: StableDEX.sol
  line: 192
  has: require(verify((message),v,r,s)==traderAddresses[1]);
  says: the recovered address must equal the trader named in the call
  for:
  - evidence-1
  - justification
  - what
- id: debit
  source: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  file: StableDEX.sol
  lines:
  - 233
  - 236
  has: userDetails[traderAddresses[1]][traderAddresses[0]]-=amount__;
  says: a new order locks the named trader's own balance and is opened
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  file: StableDEX.sol
  line: 93
  has: require(amount>0 && amount <= userDetails[msg.sender][tokenaddr]);
  says: withdraw pays the caller from its own balance, with no signature
  for:
  - action
- id: opfee
  storage: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  slot: '0x1'
  is: '0x000000000000000000000000ee6cb56738e31684ed314be0c6deb6f6bcfd3c2b'
  says: feeAddress, the only caller of makeOrder, is 0xee6c…3c2b at the block
  for:
  - what
- id: opcode
  code: '0xee6cb56738e31684ed314be0c6deb6f6bcfd3c2b'
  is: empty
  says: the operator account has no code
  for:
  - what
- id: nodirect
  call: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  data: '0x67d15d1c0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6cb56738e31684ed314be0c6deb6f6bcfd3c2b00000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: makeOrder called by an account other than the operator reverts
  for:
  - what
- id: fullgas
  bytecode: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  has: 6020604051602081039080840390855afa
  says: the precompile call passes all remaining gas (GAS before STATICCALL)
  for:
  - what
- id: ethout
  source: '0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88'
  file: StableDEX.sol
  line: 97
  has: msg.sender.transfer(amount_final);
  says: withdraw sends ETH to the trader with transfer, which forwards only 2,300 gas
  for:
  - action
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
- who: r-af6e4020, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness: the trader''s only ETH exit is withdraw''s msg.sender.transfer
    (2,300 gas) and the only other path, makeOrder, needs its signature.; action: should tell traders to withdraw
    their ETH before moving their account to real code (ETH withdrawal forwards only 2,300 gas); placing orders
    first protects nothing. (the card was edited after this answer)'
- who: reader-155, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: StableDEX places an order only with the trader''s ECDSA signature, and no direct call places one,
    so it moves from signed-shortcut-lost to entry-by-own-signature-only, INFORMATIONAL. Reader correction on the
    refuter''s objection: withdraw sends ETH with a 2,300-gas transfer (line 97) and every other path needs the
    trader''s signature, so impact is now funds-locked and the action says to withdraw ETH before migrating. ''What
    happens'' was shortened to fit.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "f1b3d1d23c3f774e327f469f994b8b13e493dad924c2cc31f2970c07e49792ee"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the submitter of an order calls the trader's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "f1b3d1d23c3f774e327f469f994b8b13e493dad924c2cc31f2970c07e49792ee"
related: []
---

## What happens

StableDEX keeps traders' deposits. Its operator places an order only with the trader's ECDSA signature; no direct call places one. A trader whose account takes real code can no longer place orders, and its ETH leaves only by a 2,300-gas transfer. An EIP-7702 delegation keeps working.

## Evidence

- [makeOrder](https://etherscan.io/address/0xaf6e4020e6a76e67222c5deeef0e5d09a84aab88#code) accepts only the operator as caller and requires the signature to recover to the trader whose balance it locks.

## Reviewer notes

### Mechanism

makeOrder (lines 190-288) first requires msg.sender == feeAddress (line 191; storage slot 1 holds an account without code), then requires verify(message, v, r, s) == traderAddresses[1] (line 192). verify (lines 145-184) builds the personal-sign hash of the message and returns ecrecover (line 183); the compiled call forwards all gas to the precompile. For a new order (status 0) the amount is taken from userDetails[traderAddresses[1]] (line 233) and the order is opened (line 236). No other function opens an order. Under EIP-8151 a trader whose account has real code no longer recovers, so the operator cannot open orders for it. Cancelling an open order (lines 240-241) and matching (line 243) act on stored orders and do not require the stored trader's own signature. withdraw (lines 91-110) pays msg.sender from its own balance without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path: verify only calls ecrecover (line 183) and makeOrder compares the result with traderAddresses[1] (line 192).
- Ruled out: a fixed gas amount: the precompile call in the runtime code passes GAS to STATICCALL, so nothing fails with nobody migrating.
- Ruled out: a direct path to place an order: makeOrder is the only function that opens one, and a call from an account other than the operator reverts at the block.
- Ruled out: PQ-19: no direct call does the same act; PQ-16: placing an order is entry, not an exit of funds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
