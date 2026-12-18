---
id: exchangewhitelist-63091244-entry-by-own-signature-only
format: 2
title: "This exchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  name: ExchangeWhitelist
  code: verified
  code_url: https://etherscan.io/address/0x63091244180ae240c87d1f528f5f269134cb07b3#code
  copies: 5
  family: 46cfaea9ae1e0dd212ac8dde0b0b20e5
  upgradeable: 'no'
value:
  usd: 3173
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: recover
  source: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  file: ExchangeWhitelist.sol
  line: 171
  has: ecrecover(hash,v,r,s) == user &&
  says: trade accepts an order only when its signature recovers to the maker
  for:
  - evidence-1
  - justification
  - what
- id: noorder
  selector: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: the code has no order function that places an order by a direct call
  for:
  - justification
  - what
- id: deposit
  source: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  file: ExchangeWhitelist.sol
  line: 139
  has: tokens[address(0)][msg.sender] = safeAdd(tokens[address(0)][msg.sender], msg.value);
  says: ETH held is credited to the depositing users
  for:
  - action
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x63091244180ae240c87d1f528f5f269134cb07b3'
  is: '1758063856100000000'
  says: the contract holds 1.758 ETH at the block
  for:
  - what
- id: send-152
  source: '0x63091244180ae240c87d1f528f5f269134cb07b3'
  file: ExchangeWhitelist.sol
  line: 152
  has: if (!msg.sender.send(amount)) throw;
  says: ETH leaves only by a 2,300-gas send to the caller
  for: [action, what, justification, notes]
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
- who: r-63091244, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked; the only ETH exit is withdraw''s 2,300-gas send to msg.sender,
    and other routes need someone else''s signed order; action: empty; should tell depositors to withdraw ETH from
    the exchange before moving their account to code (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ExchangeWhitelist (verified, EtherDelta-style without an order function): trade fills only orders
    the maker signed with ECDSA (line 171, no ERC-1271), and no function places one directly, so a maker with real
    code can no longer trade as maker: moved from signed-shortcut-lost to entry-by-own-signature-only, INFORMATIONAL
    PQ-21. The refuter''s objection is taken: ETH leaves only by a 2,300-gas send to the caller (line 152), so impact
    is funds-locked (AGENTS.md), with the action to withdraw first. Holds 1.758 ETH of deposits.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass and the verified source confirms trade accepts maker orders only by ecrecover == user with no direct order function (PQ-21, INFORMATIONAL migration notice); funds-locked follows the rule since the only ETH exit is a 2,300-gas send and other paths need the signature."
  claims: "6da69a61600315d7ed51df6bedefd471713747fd12109ed6f58f3203e24afbfc"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "31f3c3615314f66937a39bc7a4cbf8c54db58d425869af5626bf9dbb8b75e984"
related: []
---

## What happens

The caller's deposit needs no signature. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade](https://etherscan.io/address/0x63091244180ae240c87d1f528f5f269134cb07b3#code) requires the recovered signer to be the order's maker.

## Reviewer notes

### Mechanism

The caller's deposit needs no signature. ETH leaves only by a 2,300-gas send to the caller. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
