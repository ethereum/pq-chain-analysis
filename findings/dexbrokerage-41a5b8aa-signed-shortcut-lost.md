---
id: dexbrokerage-41a5b8aa-signed-shortcut-lost
format: 2
title: "DexBrokerage ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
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
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: sigwd
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 249
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user);
  says: adminWithdraw pays only when the recovered signer is the named user
  for:
  - evidence-1
  - justification
  - what
- id: admin
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 235
  has: uint256 gasCost) onlyAdmin public returns (bool)
  says: adminWithdraw is called by an admin
  for:
  - what
- id: direct
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  lines:
  - 222
  - 230
  has: require(block.number.sub(lastActiveTransaction[msg.sender]) >= inactivityReleasePeriod);
  says: withdraw pays the caller its own balance after the inactivity period, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: period
  call: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  fn: inactivityReleasePeriod()(uint256)
  is: '20000'
  says: the inactivity period is 20,000 blocks at the block
  for:
  - action
  - what
- id: deposit
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 217
  has: tokens[address(0)][msg.sender] = tokens[address(0)][msg.sender].add(msg.value);
  says: deposits are credited to the depositor's own balance
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  is: '259077425102020321'
  says: the contract holds about 0.26 ETH
  for:
  - what
- id: wd-transfer
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 227
  has: msg.sender.transfer(amount);
  says: withdraw pays ETH by a 2,300-gas transfer
  for: [action, justification, what, notes]
- id: admin-transfer
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 254
  has: user.transfer(amount);
  says: adminWithdraw pays ETH by a 2,300-gas transfer
  for:
  - justification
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
- who: r-41a5b8aa, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked; both ETH exits (withdraw line 227, adminWithdraw line 254) pay
    by 2,300-gas transfer; what-4/justification: direct withdraw is not a dependable ETH exit after migrating; it
    works only for tokens; action: should say withdraw ETH before giving the account real code (the card was edited
    after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DexBrokerage (verified): an admin withdraws for a depositor on its ECDSA-signed request; the
    depositor can withdraw directly after 20,000 idle blocks. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter''s
    objection is taken: both ETH exits pay by a 2,300-gas transfer (lines 227, 254), so impact is funds-locked (AGENTS.md)
    with the action to withdraw ETH first. trade''s two-signature path is a separate row.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass on the node: signed adminWithdraw beside a direct withdraw with no signature (PQ-19, migration-notice, INFORMATIONAL); funds-locked follows the rule because ETH leaves only by a 2,300-gas transfer and the other path needs the signature."
  claims: "ef40c76265fd1eead91a3d309de4d93a0cd21a00f6125d7d1c8597e6c0a9ca8f"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "d975033de041943a637a4076c35531ca932701f8e7392fecfd1ff06e37c8a6be"
related: []
---

## What happens

The admin payout uses the same transfer. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c#code) requires the depositor's ECDSA signature; withdraw pays the caller with no signature.

## Reviewer notes

### Mechanism

The admin payout uses the same transfer. withdraw pays ETH by a 2,300-gas transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
