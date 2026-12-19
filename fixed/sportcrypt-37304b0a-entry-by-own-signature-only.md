---
id: sportcrypt-37304b0a-entry-by-own-signature-only
format: 2
title: SportCrypt makers whose accounts take real code can no longer post orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its own account to real code; ETH leaves only by a 2,300-gas transfer.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37304b0ab297f13f5520c523102797121182fb5b'
  name: SportCrypt
  code: verified
  code_url: https://etherscan.io/address/0x37304b0ab297f13f5520c523102797121182fb5b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 38913
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Tell traders to withdraw their ETH before moving to real code, unless the new code accepts a 2,300-gas transfer.
evidence_level: source
checks:
- id: sig
  source: '0x37304b0ab297f13f5520c523102797121182fb5b'
  file: SportCrypt.sol
  line: 105
  has: '!= o.addr) return false;'
  says: an order's signature must recover to its maker
  for:
  - evidence-1
  - justification
  - what
- id: tradesig
  source: '0x37304b0ab297f13f5520c523102797121182fb5b'
  file: SportCrypt.sol
  lines:
  - 175
  - 177
  has: if (!validateOrderSig(o, r, s, v)) {
  says: trade rejects an order whose signature fails
  for:
  - evidence-1
  - what
- id: ethout
  source: '0x37304b0ab297f13f5520c523102797121182fb5b'
  file: SportCrypt.sol
  line: 150
  has: msg.sender.transfer(amountToWithdraw);
  says: ETH is paid out with a 2,300-gas transfer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x37304b0ab297f13f5520c523102797121182fb5b'
  file: SportCrypt.sol
  line: 132
  has: balances[msg.sender] = newAmount;
  says: the ETH held is traders' deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-37304b0a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SportCrypt: every order must recover to its maker; makers cancel directly; ETH (21.56 ETH of traders''
    deposits) leaves only by a 2,300-gas transfer: funds-locked. Moved to entry-by-own-signature-only, PQ-21, INFORMATIONAL;
    the admin-signed final price stays on the rotate-signer card of this address. Refuter agreed.'
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the sender of an order calls the maker's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the trader sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "b992d10de87334df92030f3b6db18ec28ee1370984597cf9e4f45f31bec7c9d8"
related: []
---

## What happens

SportCrypt fills an order only if its ECDSA signature recovers to the maker named in it. A maker whose account takes real code can post no order; an EIP-7702 delegation keeps working. Deposits leave only by a 2,300-gas transfer to the trader.

## Evidence

- [trade](https://etherscan.io/address/0x37304b0ab297f13f5520c523102797121182fb5b#code) rejects an order unless ecrecover returns its maker.
- [withdraw](https://etherscan.io/address/0x37304b0ab297f13f5520c523102797121182fb5b#code) pays with transfer, a 2,300-gas stipend.

## Reviewer notes

### Mechanism

trade (SportCrypt.sol, lines 167-205) calls validateOrderSig (lines 104-107), which recovers the order hash and requires the order's addr; on failure trade logs ORDER_BAD_SIG and returns. No function creates an order without that signature, so a maker has no direct path. A taker trades by its own call. withdraw (lines 139-152) is a direct call that pays msg.sender with transfer, the only ETH exit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct order path (signed-shortcut-lost): every order goes through validateOrderSig in trade.
- Ruled out: admin-signed final prices in claim: a separate card covers them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
