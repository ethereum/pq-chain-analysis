---
id: exchange-f0fb984b-signed-shortcut-lost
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
  address: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: adminw
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 228
  has: hash), v, r, s) != user) throw;
  says: adminWithdraw reverts unless the ECDSA signature recovers to the user named
  for:
  - evidence-1
  - justification
  - what
- id: maker
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 330
  has: t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: trade fills only if the maker's signature recovers to the maker
  for:
  - what
- id: taker
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 337
  has: t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: trade fills only if the taker's signature recovers to the taker
  for:
  - what
- id: withdraw
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  lines:
  - 212
  - 215
  has: function withdraw(address token, uint256 amount) returns (bool success) {
  says: withdraw pays the caller its own balance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: send
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 217
  has: if (!msg.sender.send(amount)) throw;
  says: withdraw sends ETH with send(), which forwards 2,300 gas
  for: [action, evidence-2, what, justification, notes]
- id: release
  call: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  fn: inactivityReleasePeriod()(uint256)
  is: 100000
  says: withdraw opens 100,000 blocks after a user's last activity
  for:
  - evidence-2
  - what
- id: deposits
  source: '0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e'
  file: Exchange.sol
  line: 207
  has: tokens[address(0)][msg.sender] = safeAdd(tokens[address(0)][msg.sender], msg.value);
  says: ETH deposited is credited to the depositor
  for:
  - whose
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
- who: r-f0fb984b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An exchange whose admin-run adminWithdraw, trade and cancelOrder accept only the user''s own
    plain ECDSA signature (no ERC-1271 path); the user can still call withdraw directly with no signature once 100,000
    blocks pass since its last activity (the admin can raise that to at most 1,000,000, so the exit stays open).
    Dormant: no call in 90 days, recoveries all from 2018; it holds 0.0086 ETH of users'' funds (the fee account''s
    balance is 0). Re-rated LOW to INFORMATIONAL (PQ-19, funds-locked): withdraw sends ETH with a 2,300-gas send,
    so a user whose account took real code keeps its ETH only if the new code accepts such a transfer. Project left
    empty: the source names Ethermium contracts but nothing ties this address to that team. Author and refuter agree;
    no correction by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw and trade require ecrecover to equal the user (Exchange.sol:228,330,337); withdraw needs no signature after 100,000 blocks and sends ETH by send (lines 213,217)"
  claims: "241be6a51bd057507f6492dbdd9ad86445d4f820db7527d607be06917b7ce504"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "6d2886131d8cb1f630a546312f3d27712329f78748fa88d1c8bfd20466bde9df"
related: []
---

## What happens

The idle wait is 100,000 blocks. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e#code) pays out only if the ECDSA signature recovers to the user named.
- [withdraw](https://etherscan.io/address/0xf0fb984b464cdb7cbef0cc7222018bbba7f9e97e#code) needs no signature, after 100,000 blocks without activity, and sends ETH with send().

## Reviewer notes

### Mechanism

The idle wait is 100,000 blocks. withdraw sends ETH with send(), which forwards 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
