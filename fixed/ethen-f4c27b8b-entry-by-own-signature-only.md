---
id: ethen-f4c27b8b-entry-by-own-signature-only
format: 2
title: 'Ethen: a trader whose account takes real code can no longer post orders'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a trader who moves its own account to real code.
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
action: Tell traders to withdraw their ETH before their accounts take real code, or make sure the new code accepts
  a 2,300-gas transfer.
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
  for:
  - action
  - evidence-2
  - what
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the trader sends withdrawEther itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the sender of an order calls the trader's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the trader sends withdrawEther itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "19d14619dcb125c80f78c1fd65b19c0e6a4f9c20a04ed64bae33a0b381804279"
related: []
---

## What happens

Ethen fills or cancels an order only with its owner's ECDSA signature; a trader whose account takes real code can no longer post orders (an EIP-7702 delegation keeps working). Tokens still leave by withdrawToken; ETH leaves by a 2,300-gas transfer, so it locks unless the new code accepts one.

## Evidence

- [getVerifiedHash](https://etherscan.io/address/0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d#code) requires each order's ECDSA signature to recover its owner.
- [withdrawEther](https://etherscan.io/address/0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d#code) pays ETH with a 2,300-gas transfer; withdrawToken pays tokens with no signature.

## Reviewer notes

### Mechanism

verifyOrder passes each maker order to getVerifiedHash, which requires ecrecover to return the order owner (Ethen.sol, lines 885, 890). cancel (line 392) runs the same check with msg.sender as owner. Posting an order has no direct equivalent. Taking an order through trade also needs the platform signer's signature (checkTradeSignature, line 589), which is the separate rotate-signer card. withdrawToken (379) pays the caller's tokens with no signature; withdrawEther (365) pays with msg.sender.transfer (367), a 2,300-gas stipend that code at the trader's account may refuse.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a trader with code: neither isValidSignature selector is in the code.
- Ruled out: PQ-19: posting and cancelling an order have no direct-call twin, and ETH can lock.
- Ruled out: PQ-16: funds leave by a direct withdraw, not by the trader's signature.
- Ruled out: the platform signer's dependency is the filed card ethen-f4c27b8b-rotate-signer-before-migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
