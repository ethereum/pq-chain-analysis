---
id: exchange-0b35dd06-signed-shortcut-lost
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-2, what, justification, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "9a09c12291788fceb9201a6d9c316bdecb45e6d7f094e9b30b14376ee4d08ef7"
related: []
---

## What happens

An admin sets the idle wait. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade and adminWithdraw](https://etherscan.io/address/0x0b35dd0696ee6c6338f2f08967891feb04183805#code) require the named users' recovered ECDSA signatures.
- [withdraw](https://etherscan.io/address/0x0b35dd0696ee6c6338f2f08967891feb04183805#code) pays the caller without a signature after the idle wait; ETH by a 2,300-gas send.

## Reviewer notes

### Mechanism

An admin sets the idle wait. withdraw pays ETH by send, which forwards 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
