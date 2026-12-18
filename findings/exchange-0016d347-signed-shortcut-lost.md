---
id: exchange-0016d347-signed-shortcut-lost
format: 2
title: "This exchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x0016d34783efcb7a693903e60fbe4c9c0d98f583#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 3223
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: adminwd
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  line: 439
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) != user) throw;
  says: adminWithdraw requires the named user's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: withdraw
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  lines:
  - 380
  - 383
  has: if (availableBalanceOf(token, msg.sender) < amount) throw;
  says: withdraw pays the caller its available balance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: send
  source: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  file: Exchange.sol
  line: 389
  has: if (!msg.sender.send(amount)) throw;
  says: ETH leaves by send, a 2,300-gas transfer
  for: [evidence-1, what, justification, action, notes]
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  is: '1785312609943639737'
  says: the exchange holds about 1.79 ETH
  for:
  - what
- id: notdestroyed
  call: '0x0016d34783efcb7a693903e60fbe4c9c0d98f583'
  fn: destroyed()(bool)
  is: 'false'
  says: the contract is not marked destroyed
  for:
  - what
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0016d347, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: The card does not state the dormancy: no call in 90 days and no recovery since 2020, while the
    owner, an EOA, could restart the admin path; it should say so.; Trade and cancelOrder accept orders only through
    the users'' own signatures, and no direct order function exists: that is a separate PQ-21 card (a maker can
    no longer place orders). This PQ-19 card covers withdrawals only; one card does not cover both.'
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DMEX Exchange (verified): the admin withdraws for a user on the user''s ECDSA-signed request
    (no ERC-1271); the user can still withdraw directly, but ETH leaves by a 2,300-gas send, so impact is funds-locked.
    Re-rated from LOW to INFORMATIONAL PQ-19. The refuter agreed on the card; its dormancy point is shown by the
    card''s activity (no calls in 90 days); its second point, that trade and cancelOrder take orders only by the
    users'' own signatures with no direct order function, is a separate root issue, added as its own row (entry-by-own-signature-only).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw recovers the named user's ECDSA signature while withdraw lets that user take its balance directly (ETH by a 2,300-gas send), so PQ-19, migration-notice, INFORMATIONAL and funds-locked follow the rules; every cited check passed on the node."
  claims: "ef46bd62ccf8910a0109833685bc91c554a30a051873ea87c6be05a119ab3acd"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "02d52502f24ea82c2e5691f94e86bc758531358b1f4535ddaf44d8ca00a43041"
related: []
---

## What happens

The caller can withdraw with no idle wait. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0x0016d34783efcb7a693903e60fbe4c9c0d98f583#code) requires the ECDSA signature of the named user; [withdraw](https://etherscan.io/address/0x0016d34783efcb7a693903e60fbe4c9c0d98f583#code) pays the caller directly, ETH by send.

## Reviewer notes

### Mechanism

The caller can withdraw with no idle wait. ETH leaves by send, a 2,300-gas transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
