---
id: sportcrypt-37304b0a-entry-by-own-signature-only
format: 2
title: "SportCrypt traders may be unable to withdraw ETH after migration"
status: confirmed
severity: INFORMATIONAL
justification: "A trader who adopts code that needs more than 2,300 gas can no longer receive the withdrawal."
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
unfixed: no-signature
action: "Advise traders to withdraw available ETH before adopting a wallet that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-2, justification, what, notes]
- id: deposit
  source: '0x37304b0ab297f13f5520c523102797121182fb5b'
  file: SportCrypt.sol
  line: 132
  has: balances[msg.sender] = newAmount;
  says: the ETH held is traders' deposits
  for:
  - whose
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SportCrypt.sol:139\u2013152 pay the withdrawing caller with transfer; the maker check is in trade, not withdraw."
  claims: "f4aebf7c2a1c6fae19ad92527cc7f2ad473f29e7614f5d9b95ef7cb40e8d70d3"
related: []
---

## What happens

SportCrypt checks the maker’s signature when a taker trades. A maker’s wallet can vouch for that signature, but withdraw pays the caller without checking one. The payment fails if the trader’s new wallet needs more than 2,300 gas to receive ETH.

## Evidence

- [trade](https://etherscan.io/address/0x37304b0ab297f13f5520c523102797121182fb5b#code) rejects an order unless ecrecover returns its maker.
- [withdraw](https://etherscan.io/address/0x37304b0ab297f13f5520c523102797121182fb5b#code) pays with transfer, a 2,300-gas stipend.

## Reviewer notes

### Mechanism

trade calls validateOrderSig and stops on a failed comparison with the maker (105, 175–177). The caller’s separate withdrawal pays amountToWithdraw by transfer (139–152), not by an order.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
