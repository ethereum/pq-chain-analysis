---
id: dexbrokerage-41a5b8aa-signed-shortcut-lost
format: 2
title: DexBrokerage depositors with real code lose signed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Signed withdrawals stop for a depositor with real code; its ETH exits only by a 2,300-gas transfer.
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
action: Tell depositors to withdraw their ETH with withdraw() before moving their accounts to real code.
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
  for:
  - action
  - justification
  - what
- id: admin-transfer
  source: '0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c'
  file: DexBrokerage.sol
  line: 254
  has: user.transfer(amount);
  says: adminWithdraw pays ETH by a 2,300-gas transfer
  for:
  - justification
  - what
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the depositor sends withdraw itself after the idle period (no signature), so its code runs first and warms it for the 2,300-gas transfer; the admin's signed withdrawal is vouched by the depositor's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the depositor sends withdraw itself after the idle period (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "ef40c76265fd1eead91a3d309de4d93a0cd21a00f6125d7d1c8597e6c0a9ca8f"
related: []
---

## What happens

DexBrokerage holds depositors' ETH and tokens; an admin can withdraw for a depositor who signed the request with ECDSA. A depositor with real code loses that path but can withdraw directly after 20,000 idle blocks; ETH leaves only by a 2,300-gas transfer, which code may refuse.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0x41a5b8aa081dcd69ace566061d5b6adcb92cae1c#code) requires the depositor's ECDSA signature; withdraw pays the caller with no signature.

## Reviewer notes

### Mechanism

adminWithdraw (onlyAdmin) recovers the signer of a hash of the contract, token, amount, user and nonce and requires it to equal the user, then pays the user. withdraw lets the depositor take its own balance once inactivityReleasePeriod blocks (20,000 at the block) passed since its last deposit, trade or admin withdrawal. ETH goes out by transfer on both paths.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: adminWithdraw compares the ecrecover result with the user and asks nothing else (line 249).
- Ruled out: trade (lines 300-301) needs the maker's and taker's ECDSA signatures and no direct call places an order: a separate entry-by-own-signature issue, not folded into this card.
- Ruled out: a proxy or upgrade: the tool read no proxy and upgradeable no.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
