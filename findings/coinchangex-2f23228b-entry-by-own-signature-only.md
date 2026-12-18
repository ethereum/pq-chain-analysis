---
id: coinchangex-2f23228b-entry-by-own-signature-only
format: 2
title: "Coinchangex traders may be unable to withdraw ETH after migration"
status: confirmed
severity: INFORMATIONAL
justification: "Only traders switching to code that rejects the 2,300-gas payment risk losing access to ETH here."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f23228b905ceb4734eb42d9b42805296667c93b'
  name: Coinchangex
  code: verified
  code_url: https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb2d2e17addbf654f7a9e4d65975ab715d3022355'
value:
  usd: 31305
  whose: users
  basis: held
activity:
  txs_90d: 6
impact: funds-locked
unfixed: no-signature
action: "Tell traders to withdraw ETH before switching to a wallet that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: trade
  source: '0x2f23228b905ceb4734eb42d9b42805296667c93b'
  file: Coinchangex.sol
  line: 325
  has: (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user) &&
  says: an order fills only if its signature recovers to its maker
  for:
  - evidence-1
  - justification
  - what
- id: ethout
  source: '0x2f23228b905ceb4734eb42d9b42805296667c93b'
  file: Coinchangex.sol
  line: 231
  has: msg.sender.transfer(amount);
  says: ETH is paid out with a 2,300-gas transfer
  for: [action, evidence-2, justification, what, whose, notes]
- id: deposit
  source: '0x2f23228b905ceb4734eb42d9b42805296667c93b'
  file: Coinchangex.sol
  line: 218
  has: tokens[0][msg.sender] = tokens[0][msg.sender].add(msg.value);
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
- who: r-2f23228b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Coinchangex: trade and cancelOrder need the maker''s own ECDSA signature with no on-chain order
    path; ETH leaves only by a 2,300-gas transfer (the admin, a no-code EOA, has only setters): funds-locked. Moved
    to entry-by-own-signature-only, PQ-21, INFORMATIONAL. Refuter agreed.'
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Coinchangex.sol:228\u2013233 transfer ETH to the caller independently of the maker signature on line 325."
  claims: "86c87cf4b8453a1066d49eb7e7e9624f92ea7cbab0f33df2fee2ae1b4cdbdef5"
related: []
---

## What happens

Coinchangex checks the maker’s signature when filling an order. A wallet can vouch for that signature, but withdraw uses no signature. It sends ETH to the caller with 2,300 gas. Traders whose new wallets need more cannot collect.

## Evidence

- [trade](https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code) requires ecrecover of the order hash to return the maker.
- [withdraw](https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code) pays ETH with transfer, a 2,300-gas stipend.

## Reviewer notes

### Mechanism

trade checks the recovered order maker (325). The separate withdraw function debits the caller’s ETH balance and pays msg.sender by transfer (228–233). The maker’s approval cannot change the recipient or the gas forwarded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
