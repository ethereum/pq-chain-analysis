---
id: dexbrokerage-41a5b8aa-entry-by-own-signature-only
format: 2
title: "DexBrokerage ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  name: DexBrokerage
  code: verified
  code_url: https://etherscan.io/address/0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
value:
  usd: 864
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: trade
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 290
  has: function trade(uint256[11] tradeValues, address[4] tradeAddresses, uint8[2] v, bytes32[4] rs) onlyAdmin public
  says: trade is called by an admin
  for:
  - what
- id: maker
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 300
  has: orderHash), v[0], rs[0], rs[1]) == tradeAddresses[2]);
  says: the maker's signature is recovered and compared with the maker
  for:
  - evidence-1
  - justification
  - what
- id: taker
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 301
  has: tradeHash), v[1], rs[2], rs[3]) == tradeAddresses[3]);
  says: the taker's signature is recovered and compared with the taker
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  lines:
  - 222
  - 224
  has: function withdraw(address token, uint256 amount) public returns (bool) {
  says: a trader withdraws its own balance by direct call after the inactivity period
  for:
  - action
- id: deposit
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  lines:
  - 216
  - 218
  has: tokens[address(0)][msg.sender] = tokens[address(0)][msg.sender].add(msg.value);
  says: balances are credited to the depositing users
  for:
  - whose
- id: period
  call: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  fn: inactivityReleasePeriod()(uint256)
  is: '20000'
  says: the inactivity period is 20000 blocks
  for:
  - notes
- id: c-transfer
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 227
  has: msg.sender.transfer(amount);
  says: ETH withdraw forwards only 2,300 gas
  for: [action, justification, what, notes]
- id: c-adminwd
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 249
  has: v, r, s) == user);
  says: adminWithdraw needs the user's ECDSA signature
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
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
- who: r-41a5b8aa-entr, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact should be funds-locked, not liveness: the only ETH exits are withdraw''s 2,300-gas transfer
    (line 227) and adminWithdraw, which needs the user''s signature (line 249); what-2, justification, action: ''withdraw
    still works by direct call'' holds for tokens only; the action should say to withdraw ETH before migrating (the
    card was edited after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DexBrokerage (verified): trade is admin-only and needs the maker''s and the taker''s own ECDSA
    signatures (lines 300-301), no ERC-1271, and no function places an order directly. Re-rated to INFORMATIONAL
    PQ-21 (row added at LOW). The refuter''s objection is taken: ETH leaves only by withdraw''s 2,300-gas transfer
    (line 227) or adminWithdraw, which needs the user''s signature (line 249), so impact is funds-locked and the
    action says to withdraw ETH first.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 290 and 300-301 show admin-only trade requiring the maker's and taker's own ECDSA signatures with no direct order path or ERC-1271, so PQ-21 INFORMATIONAL fits; ETH exits are only withdraw's 2,300-gas transfer (227) or a signed adminWithdraw (249), so funds-locked follows the migration-notice rule."
  claims: "3bb185835d81656f580742e6a78bdbfa5aa91c483d43c030f36c8f274a29719e"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "78c3f733c6d721515e0fee9c97b1f276507bad337f34bc487c7527488c070be5"
related: []
---

## What happens

The direct withdrawal follows 20,000 idle blocks. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade](https://etherscan.io/address/0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c#code) recovers the maker's and the taker's signatures with ecrecover and compares them with their addresses.

## Reviewer notes

### Mechanism

The direct withdrawal follows 20,000 idle blocks. ETH withdraw forwards only 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
