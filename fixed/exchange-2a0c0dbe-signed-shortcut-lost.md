---
id: exchange-2a0c0dbe-signed-shortcut-lost
format: 2
title: IDEX v1 users with real code trade only through a wallet that vouches
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a user with real code does not vouch: the operator earns each fee, so it calls the wallet
  first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code
  copies: 5
  family: 51a9b1614ae411e02e95ed2c5fc029f7
  upgradeable: 'no'
  admin: '0x6b770f1a6bff9151f437f2eab907fff132dd86a5'
value:
  usd: 28325595
  whose: users
  basis: held
activity:
  txs_90d: 410
impact: liveness
action: Call a user's wallet to vouch before sending its signed trade or withdrawal; users can also exit with
  withdraw.
evidence_level: source
checks:
- id: trade-maker
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 164
  has: '!= tradeAddresses[2]) throw;'
  says: the maker's order signature must recover to the maker
  for:
  - evidence-1
  - justification
  - what
- id: trade-taker
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 166
  has: '!= tradeAddresses[3]) throw;'
  says: the taker's trade signature must recover to the taker
  for:
  - evidence-1
  - justification
  - what
- id: adminw
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 126
  has: '!= user) throw;'
  says: adminWithdraw requires the user's recovered signature
  for:
  - evidence-1
  - action
  - justification
  - what
  - whose
- id: withdraw
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  lines:
  - 110
  - 113
  has: tokens[token][msg.sender] = safeSub(tokens[token][msg.sender], amount);
  says: withdraw pays the caller from its own balance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: send
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 115
  has: if (!msg.sender.send(amount)) throw;
  says: ETH leaves by send, which forwards 2,300 gas
  for:
  - notes
- id: period
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  fn: inactivityReleasePeriod()(uint256)
  is: '240'
  says: the inactivity period is 240 blocks at the block
  for:
  - evidence-2
  - what
- id: setter
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 72
  has: function setInactivityReleasePeriod(uint256 expiry) onlyAdmin
  says: an admin sets the idle wait
  for:
  - evidence-2
  - what
- id: cap
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 73
  has: if (expiry > 1000000) throw;
  says: the idle wait is capped at 1,000,000 blocks
  for:
  - evidence-2
  - what
- id: adminsend
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 133
  has: if (!user.send(amount)) throw;
  says: adminWithdraw also pays ETH by a 2,300-gas send
  for:
  - notes
- id: gate-trade
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 145
  has: function trade(uint256[8] tradeValues, address[4] tradeAddresses, uint8[2] v, bytes32[4] rs) onlyAdmin
  says: only an admin can send trade
  for:
  - what
  - justification
  - evidence-1
- id: gate-adminw
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 122
  has: uint256 feeWithdrawal) onlyAdmin
  says: only an admin can send adminWithdraw
  for:
  - what
  - justification
  - evidence-1
- id: gate
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  lines:
  - 88
  - 91
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: an admin is the owner or an account the owner listed; anyone else is refused
  for:
  - what
  - justification
  - evidence-1
- id: trade-admin
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  data: '0xef343588000000000000000000000000000000000000000000000000c51088c3e28c0000000000000000000000000000000000000000000000000878678326eac9000000000000000000000000000000000000000000000000000000000000000002e630000000000000000000000000000000000000000000000000000000000000031c00000000000000000000000000000000000000000000000029a2241af62bffff000000000000000000000000000000000000000000000000000000000000005900000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000060a24181e40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c719d010b63e5bbf2c0551872cd5316ed26acd83000000000000000000000000c293763e6808b6c5eff908511ed46f3891df6af2000000000000000000000000ce185d79ce13b33a103219a55d88a0bdf9cd3946000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b3e867064cc0c8a98ea1a0335aa43d09228f1d26be3b7a50ab6c00acc22f9a6c712769d573ccba6609f8f1f7c7be4ddd9324b52a80e2742bdd70a483bcf48e1a18907790fc233637bfc5aa419afa39d1a2b764ee70ec753b3ce5116cb7c90950205d3b8295409bcc65443562f7f4c5531fcdbff21aa3bc4cfcb3b4c8117242ead'
  from: '0xa7a7899d944fe658c4b0a1803bab2f490bd3849e'
  at: 11089707
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the last real trade, one block earlier, passes when the admin sends it
  for:
  - notes
  - evidence-1
- id: trade-other
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  data: '0xef343588000000000000000000000000000000000000000000000000c51088c3e28c0000000000000000000000000000000000000000000000000878678326eac9000000000000000000000000000000000000000000000000000000000000000002e630000000000000000000000000000000000000000000000000000000000000031c00000000000000000000000000000000000000000000000029a2241af62bffff000000000000000000000000000000000000000000000000000000000000005900000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000060a24181e40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c719d010b63e5bbf2c0551872cd5316ed26acd83000000000000000000000000c293763e6808b6c5eff908511ed46f3891df6af2000000000000000000000000ce185d79ce13b33a103219a55d88a0bdf9cd3946000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000001b3e867064cc0c8a98ea1a0335aa43d09228f1d26be3b7a50ab6c00acc22f9a6c712769d573ccba6609f8f1f7c7be4ddd9324b52a80e2742bdd70a483bcf48e1a18907790fc233637bfc5aa419afa39d1a2b764ee70ec753b3ce5116cb7c90950205d3b8295409bcc65443562f7f4c5531fcdbff21aa3bc4cfcb3b4c8117242ead'
  from: '0x000000000000000000000000000000000000beef'
  at: 11089707
  reverts: true
  says: the same trade reverts when another account sends it
  for:
  - justification
  - evidence-1
  - notes
- id: admin-now
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  fn: admins(address)(bool)
  args:
  - '0xa7a7899d944fe658c4b0a1803bab2f490bd3849e'
  is: true
  says: the account that sent the last trades is still an admin at the block
  for:
  - what
  - notes
- id: last-trade
  tx: '0x8b6d8b531b4bafaef4a25f0ffd659ab20cb8fb18f5199b184da697df7618759b'
  to: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  ok: true
  says: the last trade found, of 20 October 2020
  for:
  - notes
- id: fee-make
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 176
  has: tokens[tradeAddresses[0]][feeAccount] = safeAdd(
  says: a settled trade credits the maker fee to feeAccount
  for:
  - notes
  - what
  - justification
  - action
- id: fee-take
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 179
  has: tokens[tradeAddresses[1]][feeAccount] = safeAdd(
  says: and the taker fee
  for:
  - notes
- id: fee-with
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  lines:
  - 127
  - 130
  has: tokens[token][feeAccount] = safeAdd(
  says: an admin withdrawal credits its fee to feeAccount, at most 5% of the amount
  for:
  - notes
  - what
  - justification
  - action
- id: fee-cap
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  lines:
  - 169
  - 170
  has: if (tradeValues[6] > 100 finney) tradeValues[6] = 100 finney;
  says: trade fees are at most 10% each
  for:
  - notes
- id: fee-set
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  lines:
  - 78
  - 82
  has: feeAccount = feeAccount_;
  says: feeAccount is written in the constructor, the one write to it in the source
  for:
  - notes
- id: fee-account
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  fn: feeAccount()(address)
  is: '0x034767f3c519f361c5ecf46ebfc08981c629d381'
  says: the account that earns the fees, which is not the sending admin
  for:
  - notes
- id: wait
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 111
  has: if (safeSub(block.number, lastActiveTransaction[msg.sender]) < inactivityReleasePeriod) throw;
  says: withdraw waits for the idle period since the user was last active
  for:
  - what
  - evidence-2
- id: clock-trade
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  lines:
  - 181
  - 182
  has: lastActiveTransaction[tradeAddresses[2]] = block.number;
  says: a trade restarts both users' wait, after their signatures passed
  for:
  - what
  - notes
- id: clock-adminw
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  line: 137
  has: lastActiveTransaction[user] = block.number;
  says: so does an admin withdrawal, after the user's signature passed
  for:
  - what
  - notes
- id: clock-deposit
  source: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  file: Exchange.sol
  lines:
  - 97
  - 108
  has: lastActiveTransaction[msg.sender] = block.number;
  says: a deposit restarts the wait of its sender only
  for:
  - what
  - notes
- id: exit-used
  tx: '0x62de22507b0dbec55487bf5c802ea55daee0826c67e749fb507b25a2cab65f05'
  to: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  ok: true
  says: a user withdrew directly in November 2026
  for:
  - evidence-2
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2a0c0dbe-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDEX v1: admin-sent trades and withdrawals settle on users'' ECDSA signatures; a user with real code
    loses them, and keeps a direct withdraw after the admin-set idle wait (240 blocks, at most 1,000,000). ETH leaves
    only by a 2,300-gas send, so impact is funds-locked for code that refuses it. Re-rated MEDIUM to INFORMATIONAL, PQ-19.
    The first refuter''s objections (impact, ETH exit, the wait) were applied by the author; a second refuter agreed.'
- who: casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the holder sends withdraw itself, with no signature, after the admin-set wait (withdraw, setter, cap);
    its own code runs first or it warms itself, so the 2,300-gas send to it (send) does not lock under the owner''s #3455
    ruling. The signed paths are admin-sent shortcuts.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok: only an admin sends trade and adminWithdraw, so no-vouch under the 12-21 interim; withdraw needs no signature and its wait is capped at 1,000,000 blocks, so liveness; fees go to feeA"
  claims: "b8597457d86055fc70edb459a3e697b421fe0c0e32de6db3ed0cf60da93703ef"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: an admin sends trade and adminWithdraw for the operator, which earns their fees (fee-make, fee-with), so it calls the user's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23); the user also sends withdraw itself, with no signature, after a capped wait."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only an admin sends trade and adminWithdraw (gate) and both credit fees to feeAccount (fee-make, fee-with); withdraw pays without a signature after a capped wait (withdraw, cap)"
  claims: "2a54d3ccc4650e9c606409b1f933ceb17fe99f01289252f40605d3fd84da45b2"
related: []
---

## What happens

An admin settles trades and quick withdrawals on users' signatures, with fees for the operator. For a user with real code it calls the user's wallet first, which vouches. Without that both refuse it; withdraw still pays the caller after an idle wait, 240 blocks now, 1,000,000 at most.

## Evidence

- [trade and adminWithdraw](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) can be sent only by an admin, and revert unless each user's signature recovers to that user.
- [withdraw](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) pays the caller from its own balance after the idle wait; [a user did so](https://etherscan.io/tx/0x62de22507b0dbec55487bf5c802ea55daee0826c67e749fb507b25a2cab65f05) in November 2026.

## Reviewer notes

### Mechanism

trade (Exchange.sol lines 145-183) and adminWithdraw (122-139) are onlyAdmin (88-91). trade requires ecrecover to give the maker (164) and the taker (166); adminWithdraw requires the user (126). With real code at a user's account the recovery is empty and the call throws. An admin sends both calls for the operator, which earns their fees (below): a refused call costs it the fee, so it calls the user's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

The direct exit: withdraw (110-120) pays msg.sender once inactivityReleasePeriod blocks have passed since lastActiveTransaction. Any admin sets the period, up to 1,000,000 blocks (about 139 days). Admins cannot stretch it further for a user with real code: the only calls of theirs that restart its clock are trade (181-182) and adminWithdraw (137), and both need its signature first. ETH leaves by a 2,300-gas send (115) that the holder sends itself, so it is not a lock (#3455).

What the operator earns: a trade credits maker and taker fees, at most 10% each, to feeAccount (169-179), and an admin withdrawal up to 5% (127-130). feeAccount is fixed at deployment (0x034767f3). The sending admin 0xa7a7899d is another account, which the contract pays nothing; the operator it sends for loses the fee when the check fails.

Use: the last trade and the last admin withdrawal found are of 20 October 2020 (blocks 11,089,708 and 11,089,631; a lead from XATU). The admin is still listed, so both can be sent again.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: no-vouch (the 2026-12-21 interim): the admin that sends the signed calls does it for the operator, which earns their fees and so loses by a refused call (the owner's sender rule, 2026-12-23).
- Ruled out: funds locked: withdraw needs no signature, and its wait has a fixed upper limit.
- Ruled out: an ERC-1271 path for users with code: trade and adminWithdraw compare ecrecover directly (lines 126, 164, 166).
- Ruled out: a signature another party relied on: both users' signatures are checked in the trade itself, and a refused trade moves nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3673: moved to fixed/ under the owner's 2,300-gas ruling (#3455): the holder sends its own exit.
- 2026-12-22: moved back to findings/ under the 2026-12-21 interim, pending the owner's sender ruling (#209). Impact funds-locked to liveness: the holder sends its own exit (#3455), whose wait is capped (#4311).
- 2026-12-23: back to fixed/ under the owner's sender rule (#4933, #4935): the operator earns the signed calls' fees, so it calls the user's wallet first; unfixed dropped.
