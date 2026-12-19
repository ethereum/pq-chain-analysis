---
id: exchange-0b35dd06-signed-shortcut-lost
format: 2
title: Exchange users whose accounts take real code lose signed trades and withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a user who moves its own account to real code; a direct withdraw stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x0b35dd0696ee6c6338f2f08967891feb04183805#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd72789cbe1263eac9b4da199a1adb3e93eeeb492'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Withdraw ETH before moving an account to real code, or make sure the new code accepts a 2,300-gas transfer.
evidence_level: source
checks:
- id: trade-maker
  source: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  file: Exchange.sol
  line: 164
  has: '!= tradeAddresses[2]) throw;'
  says: the maker's order signature must recover to the maker
  for:
  - evidence-1
  - justification
  - what
- id: trade-taker
  source: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  file: Exchange.sol
  line: 166
  has: '!= tradeAddresses[3]) throw;'
  says: the taker's trade signature must recover to the taker
  for:
  - evidence-1
  - justification
  - what
- id: adminw
  source: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  file: Exchange.sol
  line: 126
  has: '!= user) throw;'
  says: adminWithdraw requires the user's recovered signature
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  file: Exchange.sol
  lines:
  - 110
  - 113
  has: tokens[token][msg.sender] = safeSub(tokens[token][msg.sender], amount);
  says: withdraw pays the caller from its own balance with no signature
  for:
  - evidence-2
  - justification
  - what
- id: send
  source: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  file: Exchange.sol
  line: 115
  has: if (!msg.sender.send(amount)) throw;
  says: withdraw pays ETH by send, which forwards 2,300 gas
  for:
  - action
  - evidence-2
  - what
- id: adminsend
  source: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  file: Exchange.sol
  line: 133
  has: if (!user.send(amount)) throw;
  says: adminWithdraw also pays ETH by a 2,300-gas send
  for:
  - action
- id: period
  call: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  fn: inactivityReleasePeriod()(uint256)
  is: '100000'
  says: the idle wait is 100,000 blocks at the block
  for:
  - evidence-2
  - what
- id: setter
  source: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  file: Exchange.sol
  lines:
  - 72
  - 73
  has: function setInactivityReleasePeriod(uint256 expiry) onlyAdmin
  says: an admin sets the idle wait, at most 1,000,000 blocks
  for:
  - what
- id: admin-mod
  source: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  file: Exchange.sol
  line: 89
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin admits the owner or an address in admins
  for:
  - what
- id: owner
  call: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  fn: owner()(address)
  is: '0xd72789cbe1263eac9b4da199a1adb3e93eeeb492'
  says: the owner at the block
  for:
  - what
  - whose
- id: owner-live
  nonce: '0xd72789cbe1263eac9b4da199a1adb3e93eeeb492'
  min: 287
  says: 'the owner has sent 287 transactions: a live key'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH
  for:
  - what
  - whose
- id: owner-dep
  call: '0x0b35dd0696ee6c6338f2f08967891feb04183805'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xd72789cbe1263eac9b4da199a1adb3e93eeeb492'
  is: '10000000000000000'
  says: the owner's ETH balance in the exchange is 0.01 ETH, all the contract holds
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-0b35dd06, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDEX v1 Exchange copy: admin-sent trades and withdrawals need users'' ECDSA signatures; a direct
    withdraw stays open after the idle wait. PQ-19, INFORMATIONAL from LOW, impact funds-locked (2,300-gas send).
    Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade and adminWithdraw recover users' ECDSA signatures; withdraw is direct after the idle period; ETH leaves by send (2,300 gas)"
  claims: "04f4dbfe95eb1a8d77c9abe1beb2672a53a760851cbef3a9649c082e59ca0ce5"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send; the admin's signed withdrawal is vouched by the user's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "04f4dbfe95eb1a8d77c9abe1beb2672a53a760851cbef3a9649c082e59ca0ce5"
related: []
---

## What happens

Admin-sent trades and withdrawals settle on users' ECDSA signatures; users whose accounts take real code lose them; EIP-7702 delegations still work. Withdraw pays unsigned after an idle wait the owner or an admin sets (100,000 blocks); ETH leaves by a 2,300-gas send. It holds the owner's 0.01 ETH.

## Evidence

- [trade and adminWithdraw](https://etherscan.io/address/0x0b35dd0696ee6c6338f2f08967891feb04183805#code) require the named users' recovered ECDSA signatures.
- [withdraw](https://etherscan.io/address/0x0b35dd0696ee6c6338f2f08967891feb04183805#code) pays the caller without a signature after the idle wait; ETH by a 2,300-gas send.

## Reviewer notes

### Mechanism

trade (Exchange.sol 145-183, onlyAdmin) recovers the maker's order signature and the taker's trade signature with ecrecover and requires each to equal the named address (lines 164, 166), then moves those two users' balances. adminWithdraw (122-139, onlyAdmin) requires the recovered signer to equal the user (line 126) and pays that user, ETH by user.send (line 133). Under EIP-8151 a user whose account has real code recovers nothing, so neither path accepts it. withdraw (110-120) needs no signature: it pays msg.sender once inactivityReleasePeriod blocks have passed since its last activity. The period is set by setInactivityReleasePeriod (72-76, onlyAdmin: the owner or an address in admins, lines 88-91), capped at 1,000,000; it is 100,000 at the block. The owner is an EOA with 287 transactions. ETH leaves withdraw by msg.sender.send (line 115), 2,300 gas; tokens leave by transfer. The contract's 0.01 ETH equals the owner's own ETH balance in the exchange.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with code: trade and adminWithdraw compare ecrecover directly (lines 126, 164, 166).
- Ruled out: tokens locked: withdraw pays tokens by transfer with no signature (lines 110-120).
- Ruled out: an ETH exit with more than 2,300 gas: withdraw (line 115) and adminWithdraw (line 133) both use send.
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover directly, which forwards the gas.
- Ruled out: other copies: the dossier lists none; the same source family runs at IDEX v1 (0x2a0c0dbe...), filed on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
