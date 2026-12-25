---
id: eft-6bb1538a-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot withdraw their ETH from this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then all three functions that pay users refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6bb1538a39120d6ecf6295cace8376c1d6c334cf"
  name: "EFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6bb1538a39120d6ecf6295cace8376c1d6c334cf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0c5296d9e4f4a1a5838eba0dc4a2aa7eac2a492b"
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  file: EFT.sol
  line: 449
  has: require(codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  file: EFT.sol
  line: 448
  has: assembly {codeLength := extcodesize(addr)}
  says: the check reads the caller's code size
  for:
  - what
  - evidence-1
- id: pay
  source: '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  file: EFT.sol
  line: 682
  has: sendMoneyToUser(msg.sender, releaseAmount);
  says: the exit pays the user
  for:
  - what
  - notes
- id: plain-stake
  call: '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  data: '0x76e8424f000000000000000000000000d4c634205c13f0810544438ad29220a69054b9ac0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd4c634205c13f0810544438ad29220a69054b9ac'
  is: '0x000000000000000000000000000000000000000000000000000000000000004a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000007ce66c50e2840000000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000007e7330af2b08000000000000000000000000000000000000000000000000000077ae9a4edef8000000000000000000000000000000000000000000000000000006c496604c1000000000000000000000000000000000000000000000000000000f8b0a10e470000000000000000000000000000000000000000000000000000000e35fa931a0000000000000000000000000000000000000000000000000000000000000000098c000000000000000000000000000000000000000000000000000000005e9811e4000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005e8ed764000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000000000000000000000000000000000000000002e00000000000000000000000000000000000000000000000000000000000000007353733353733320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000073135353434303300000000000000000000000000000000000000000000000000'
  says: 0xd4c63420 is owed 0.004 ETH of referral profit
  for:
  - notes
  - evidence-2
- id: plain
  call: '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  data: '0xcced4c07'
  from: '0xd4c634205c13f0810544438ad29220a69054b9ac'
  is: 0x
  says: an account without code can take its ETH out
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  data: '0xcced4c07'
  from: '0xd4c634205c13f0810544438ad29220a69054b9ac'
  override:
    '0xd4c634205c13f0810544438ad29220a69054b9ac': &id001
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
  - evidence-2
- id: held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  is: 4125761897434231
  says: the contract holds 0.00412576 ETH
  for:
  - whose
  - notes
- id: also-1
  call: '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  data: '0x959499b6'
  from: '0xd4c634205c13f0810544438ad29220a69054b9ac'
  override:
    '0xd4c634205c13f0810544438ad29220a69054b9ac': *id001
  reverts_with: sorry humans only
  says: withdrawProfit refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: also-2
  call: '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  data: '0xbe040fb0'
  from: '0xd4c634205c13f0810544438ad29220a69054b9ac'
  override:
    '0xd4c634205c13f0810544438ad29220a69054b9ac': *id001
  reverts_with: sorry humans only
  says: redeem refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: also-3
  source: '0x6bb1538a39120d6ecf6295cace8376c1d6c334cf'
  file: EFT.sol
  lines: [858, 910]
  has: require(msg.sender.send(address(this).balance));
  says: the owner's calPartnershipBonus can send the contract's ETH to itself
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a09b-c6b9-71da-8c34-48cb3c5895c7, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawProfit, withdrawDynamicProfit and redeem refuse coded callers; owner calPartnershipBonus noted; no other user payout."
  claims: "44ac4e41b6c843923632d68a43007294cc5a768bdbd843a651dd198aefb818f7"
related: []
---

## What happens

This investment contract pays users only through functions that refuse a caller that has code. A user whose account moves to code can no longer take its ETH out.

## Evidence

- [withdrawDynamicProfit](https://etherscan.io/address/0x6bb1538a39120d6ecf6295cace8376c1d6c334cf#code) refuses any caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0xd4c634205c13f0810544438ad29220a69054b9ac) that is owed 0.004 ETH of referral profit can take ETH out today, but not once its account has code.

## Reviewer notes

### Mechanism

withdrawDynamicProfit, withdrawProfit and redeem carry isHuman, which reads the caller's code size and compares it with tx.origin. Each reverts when the contract holds no more than it owes the caller. withdrawDynamicProfit sends the caller 63% of its referral profit, keeps 27% as locked profit and sends 10% to a pool. The owner has calPartnershipBonus, which can send the contract's ETH to itself; nothing obliges it to pay a user.

At the block, 246 users are owed 390.425 ETH of referral profit; none of them has code. The contract holds 0.00412576 ETH, so only 4 users owed no more than that can be paid. No user's daily profit is small enough to be paid. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xd4c63420, which has no code, can take its ETH out, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction was listed, and what the contract's own view says it is owed and its code read at the block.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4654: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 246 accounts; none has code at 26,699,774.
