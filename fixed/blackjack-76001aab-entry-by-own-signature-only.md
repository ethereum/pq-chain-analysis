---
id: blackjack-76001aab-entry-by-own-signature-only
format: 2
title: BlackJack players whose accounts take real code can no longer place bets
status: confirmed
severity: INFORMATIONAL
justification: A bet needs the player's own ECDSA signature; it breaks only if the player moves its account to real
  code.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  name: BlackJack
  code: verified
  code_url: https://etherscan.io/address/0x76001aab10f8a77e4f719deceddf980b4c687ae7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 787
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw your balance with apply and withdraw before moving your account to real code.
evidence_level: source
checks:
- id: sig
  source: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  file: BlackJack.sol
  line: 138
  has: require (gambler == ecrecover(signatureHash, v, r, s)
  says: the bet's signature must recover to the gambler
  for:
  - evidence-1
  - justification
  - what
- id: deal
  source: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  file: BlackJack.sol
  lines:
  - 132
  - 135
  has: onlyCroupier
  says: deal is called only by a croupier
  for:
  - evidence-1
  - justification
  - what
- id: apply
  source: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  file: BlackJack.sol
  lines:
  - 227
  - 231
  has: _balances[msg.sender]
  says: a player applies to withdraw by a direct call
  for:
  - action
  - what
- id: withdraw
  source: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  file: BlackJack.sol
  lines:
  - 240
  - 244
  has: _withdraw(msg.sender, _apply_amount[msg.sender]);
  says: a player withdraws by a direct call
  for:
  - action
  - what
- id: total
  call: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  fn: totalBalance()(uint256)
  is: '405000000000001940'
  says: gamblers' balances total about 0.405 ETH
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  is: '436250000000000000'
  says: the contract holds 0.43625 ETH
  for:
  - whose
- id: croupier
  call: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  fn: isCroupier(address)(bool)
  args:
  - '0x8ee3ab411f1e1d705eb5ed64489f5b00e073c2ed'
  is: 'true'
  says: the croupier that dealt in 2019 is still a croupier
  for:
  - notes
- id: dealtx
  tx: '0x47a0cdde666afb10a44553df0d95ed0d16e7142ab1a2a615bec8db8dd9b1420d'
  to: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  ok: true
  says: a deal by that croupier succeeded in 2019
  for:
  - notes
- id: transfer-only
  source: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  file: BlackJack.sol
  line: 288
  has: from.transfer(value.sub(fee));
  says: player payouts go by a 2,300-gas transfer
  for:
  - what
- id: no-1271
  bytecode: '0x76001aab10f8a77e4f719deceddf980b4c687ae7'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-76001aab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked; the only ETH exit is a 2,300-gas transfer (from.transfer, line
    288), so a player who migrates to code unprepared may lock its balance; what: should state the game has been
    dormant since 2019 (no recovery after block 8,700,065) while its croupier is still live (the card was edited
    after this answer)'
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BlackJack (verified): a bet starts only when a croupier submits the player''s own ECDSA signature
    (line 138), no direct bet and no ERC-1271; withdrawals are direct calls (apply, withdraw) that pay by a 2,300-gas
    transfer. Re-rated from LOW to INFORMATIONAL PQ-21. The refuter''s first objection is taken: impact funds-locked,
    by the rule for a 2,300-gas exit. Its second (say the game is dormant since 2019) is not: no check on the card''s
    block can back dormancy without a wide log read, and the croupier still holds the role.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source matches every cited line: deal is onlyCroupier, it requires gambler == ecrecover and is the only path that creates a bet, while every payout (withdraw, withdrawProxy) goes through a 2,300-gas transfer, so INFORMATIONAL PQ-21 with funds-locked follows the migration-notice rules. The balances (0.405 ETH of users' book balances against 0.436 ETH held) back whose: mixed, and the action names the direct exit path."
  claims: "cfb0e64130f706bc6673379c1030ef0d1b431851a59d35fe9c74b90c2fe04d4b"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the player sends apply and withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the croupier who submits a signed bet calls the player's wallet first, whose code vouches for the bet signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the player sends apply and withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "cfb0e64130f706bc6673379c1030ef0d1b431851a59d35fe9c74b90c2fe04d4b"
related: []
---

## What happens

This BlackJack game starts a bet only when its croupier submits the player's ECDSA signature over it; no function lets a player bet directly. A player whose account takes real code can no longer bet; an EIP-7702 delegation keeps working. Withdrawals are direct calls but pay by a 2,300-gas transfer.

## Evidence

- [deal](https://etherscan.io/address/0x76001aab10f8a77e4f719deceddf980b4c687ae7#code) requires the gambler to equal the address recovered from the signature, and only a croupier may call it.

## Reviewer notes

### Mechanism

deal (BlackJack.sol lines 132-141) is onlyCroupier; it hashes amount, cutCard and commit, requires gambler == ecrecover(...), then _dealCore locks 25% of the bet from the gambler's balance. ecrecover gets all gas. No other function creates a bet. deposit, apply and withdraw are direct calls by the player (lines 218-248), and withdrawProxy lets a croupier pay out a player's balance. The croupier that dealt in 2019 is still a croupier at the block. Gamblers' book balances total about 0.405 ETH; the contract holds about 0.436 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: deal has none (line 138).
- Ruled out: a fixed gas for the recovery: it is the plain ecrecover builtin.
- Ruled out: impact liveness: the only payout is a 2,300-gas transfer (line 288), so a player whose code needs more gas to receive cannot get its balance out; funds-locked by the rule for migration notices.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
