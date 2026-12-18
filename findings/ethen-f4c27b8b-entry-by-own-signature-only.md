---
id: ethen-f4c27b8b-entry-by-own-signature-only
format: 2
title: "Ethen traders may be unable to receive ETH after migration"
status: confirmed
severity: INFORMATIONAL
justification: "The risk starts when a trader adopts code that cannot receive the separate 2,300-gas ETH payment."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d'
  name: Ethen
  code: verified
  code_url: https://etherscan.io/address/0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a1ff1f8a84c78d89cbc3d2fd4e6442e68af4a9b'
value:
  usd: 78359
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: funds-locked
unfixed: no-signature
action: "Tell traders to use withdrawEther before migration unless their new wallet accepts ETH with 2,300 gas."
evidence_level: source
checks:
- id: order-recover
  source: '0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d'
  file: Ethen.sol
  line: 885
  has: require(ecrecover(_hash, uint8(_v), _r, _s) == _signer);
  says: an order's signature must recover the order owner
  for:
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d'
  file: Ethen.sol
  line: 392
  has: function cancel(
  says: cancel checks the caller's own order signature
  for:
  - what
- id: eth-transfer
  source: '0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d'
  file: Ethen.sol
  line: 367
  has: msg.sender.transfer(_amount);
  says: withdrawEther pays with a 2,300-gas transfer
  for: [action, evidence-2, what, justification, notes]
- id: trade-signer
  source: '0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d'
  file: Ethen.sol
  lines:
  - 589
  - 591
  has: ) == signer);
  says: every trade needs the platform signer's signature
  for:
  - notes
- id: withdraw-token
  source: '0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d'
  file: Ethen.sol
  line: 379
  has: function withdrawToken(address _token, uint _amount) external {
  says: withdrawToken pays the caller with no signature
  for:
  - evidence-2
  - what
- id: deposit
  source: '0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d'
  file: Ethen.sol
  line: 361
  has: balances[msg.sender] = SafeMath.add(balances[msg.sender], msg.value);
  says: deposits are credited to each trader's own balance
  for:
  - whose
- id: no-1271
  bytecode: '0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector
  for:
  - what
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
- who: r-f4c27b8b-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: should be PQ-16, not PQ-21 — the recovered address is the order owner or the caller,
    and the act releases the trader''s own funds/rights (authorising a counterparty to trade against the balance,
    or revoking that authorisation), not merely letting the account enter or register'
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Ethen: a trader with real code can no longer post or cancel signed orders (no direct twin); it still
    takes orders and withdraws directly; ETH leaves only by a 2,300-gas transfer (funds-locked for code that refuses
    it). Moved to entry-by-own-signature-only, PQ-21, INFORMATIONAL. The second refuter argued PQ-16 (an order authorises
    a claim on the trader''s balance); the reader kept PQ-21 for consistency with EtherDelta 1 0x4aea7cf5 and DEx.top
    0x7600977e (the balance itself leaves by direct withdraw, so no own-signature-only exit); left as a question
    for the owner.'
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Ethen.sol:365\u2013367 transfer ETH to the caller without the order recovery at 885."
  claims: "0c0a9e0ec935ef07c6c8e7b1a1abaf7c8667bb5f4d8b4d3a145fd3038c5672cd"
related: []
---

## What happens

Ethen checks a trader’s signature to fill or cancel an order. A wallet can vouch for that signature. It cannot change withdrawEther, which takes no signature and gives the caller 2,300 gas to receive ETH. A wallet that needs more cannot collect.

## Evidence

- [getVerifiedHash](https://etherscan.io/address/0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d#code) requires each order's ECDSA signature to recover its owner.
- [withdrawEther](https://etherscan.io/address/0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d#code) pays ETH with a 2,300-gas transfer; withdrawToken pays tokens with no signature.

## Reviewer notes

### Mechanism

getVerifiedHash recovers the order owner (885, 890); cancel uses the same check. The platform signature is separate. withdrawEther debits the caller and uses transfer (365–367). withdrawToken is a separate call (379).

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
