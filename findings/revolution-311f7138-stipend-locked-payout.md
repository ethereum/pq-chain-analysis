---
id: revolution-311f7138-stipend-locked-payout
format: 2
title: 'Revolution pays investors only by sends an admin key triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Only an admin key pays dividends, by unchecked send; a coded investor is skipped and has no own claim.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71"
  name: "Revolution"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71#code
  proxy_of:
  copies: 2
  family: "0x453c224457ce1d40024884e1d8384bee6ad1261b9a12f1bcd9ddbe1b85b905b8"
  upgradeable: "no"
  admin: "0x3eb4e123b1068a9b94b3c636261fbc13a5cd5518"
value:
  usd: 2642
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep an investor''s account free of code that can''t take 2,300 gas while the admin pays by push; only the admin can switch to pull.'
evidence_level: onchain
checks:
- id: only-admin
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  lines: [233, 236]
  has: 'm_admins[msg.sender] == r || m_admins[msg.sender] == AccessRank.Full,'
  says: 'onlyAdmin requires the named rank or Full'
  for: [what, evidence-1, justification]
- id: payout
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  line: 507
  has: 'function payout() public notOnPause onlyAdmin(AccessRank.Payout) atPaymode(Paymode.Push) balanceChanged {'
  says: 'payout needs the Payout rank and push mode'
  for: [what, evidence-1, justification]
- id: payout-value
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  lines: [527, 529]
  has: 'value = m_dividendsPercent.mul(value);'
  says: 'payout pays each stored investor 3.33 percent of its value'
  for: [what, notes]
- id: ref-zeroed
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  lines: [536, 538]
  has: 'require(m_investors.setRefBonus(investorAddr, 0), "internal error");'
  says: 'a referral bonus is zeroed before it is sent'
  for: [notes]
- id: push
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  line: 581
  has: 'if (addr.send(value)) emit LogPayDividends(addr, now, value);'
  says: 'the dividend is a send whose failure is ignored'
  for: [what, evidence-1, justification, action]
- id: pull-only
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  line: 433
  has: 'function getMyDividends() public notOnPause atPaymode(Paymode.Pull) balanceChanged {'
  says: 'an investor''s own claim works only in pull mode'
  for: [what, justification, action, notes]
- id: pull-switch
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  line: 567
  has: 'function setPullPaymode() public onlyAdmin(AccessRank.Paymode) atPaymode(Paymode.Push) {'
  says: 'only an admin can switch to pull mode'
  for: [action, notes]
- id: pull-guard
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  line: 284
  has: 'if (mode == Paymode.Pull) require(m_paysys.latestTime != 0, "cannot set pull pay mode if latest time is 0");'
  says: 'pull mode needs a payout to have run first'
  for: [notes]
- id: no-arrears
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  lines: [437, 439]
  has: 'assert(m_investors.setPaymentTime(msg.sender, m_paysys.latestTime));'
  says: 'a pull claim counts only from the latest payout, so a skipped push dividend is not owed later'
  for: [notes]
- id: fees
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  lines: [489, 490]
  has: 'adminAddr.transfer(m_adminPercent.mul(msg.value));'
  says: 'the admin and payer fees leave with each deposit'
  for: [whose, notes]
- id: mode
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: paymode()(uint8)
  is: 0
  says: 'the contract is in push mode'
  for: [what, evidence-1, notes]
- id: latest
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: latestPayout()(uint256)
  is: 0
  says: 'no payout has run in this wave'
  for: [notes]
- id: wave
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: waveStartup()(uint256)
  is: 1539811444
  says: 'the current wave started at 1539811444 (17 October 2018)'
  for: [notes]
- id: investors
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: investorsNumber()(uint256)
  is: 17
  says: '17 investors are stored'
  for: [evidence-2, notes]
- id: inv5
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: investorInfo(address)(uint256,uint256,uint256,bool)
  args: ['0x41fb25057a38916ed8b6b3f15ddec6a68862033e']
  is: [1060000000000000000, 0, 0, false]
  says: 'investor 0x41fb25057a38916ed8b6b3f15ddec6a68862033e has a value of 1.06 ETH'
  for: [evidence-2, notes]
- id: inv5-code
  code: '0x41fb25057a38916ed8b6b3f15ddec6a68862033e'
  is: empty
  says: 'that investor''s account has no code at the block'
  for: [notes]
- id: inv1
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: investorInfo(address)(uint256,uint256,uint256,bool)
  args: ['0x67c1cefedc2da626f825703cafec563952e992a9']
  is: [10000000000000000, 0, 1200000000000000, false]
  says: 'investor 0x67c1cefedc2da626f825703cafec563952e992a9 is owed a referral bonus of 0.0012 ETH'
  for: [notes]
- id: full-admin
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: access(address)(uint8)
  args: ['0x3eb4e123b1068a9b94b3c636261fbc13a5cd5518']
  is: 3
  says: '0x3eb4e123b1068a9b94b3c636261fbc13a5cd5518 has Full rank'
  for: [admin, notes]
- id: payer-key
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: access(address)(uint8)
  args: ['0xa57b5360b003944e5e448933fb62db9595a409e5']
  is: 1
  says: '0xa57b5360b003944e5e448933fb62db9595a409e5 has Payout rank'
  for: [evidence-1, notes]
- id: rank-logs
  logs: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  topic: '0x281b0406296ed2277e9ec49b1acca0b452581a995e533fa5256a3ce9355f9a60'
  from: 6266193
  to: 6276193
  count: 2
  says: 'two ranks were granted, both at deployment'
  for: [notes]
- id: full-eoa
  code: '0x3eb4e123b1068a9b94b3c636261fbc13a5cd5518'
  is: empty
  says: 'the Full admin is an account with no code'
  for: [notes]
- id: full-nonce
  nonce: '0x3eb4e123b1068a9b94b3c636261fbc13a5cd5518'
  is: 27
  says: 'the Full admin has sent 27 transactions'
  for: [notes]
- id: full-nonce-old
  nonce: '0x3eb4e123b1068a9b94b3c636261fbc13a5cd5518'
  is: 27
  at: 10000000
  says: 'it had sent the same 27 by block 10,000,000'
  for: [notes]
- id: payer-eoa
  code: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  is: empty
  says: 'the Payout key is an account with no code'
  for: [notes]
- id: payer-nonce
  nonce: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  is: 53
  says: 'the Payout key has sent 53 transactions'
  for: [notes]
- id: payer-nonce-old
  nonce: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  is: 53
  at: 9500000
  says: 'it had sent the same 53 by block 9,500,000'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71']
  is: 1762100381264527216
  says: 'the contract holds 1.762100381264527216 ETH'
  for: [evidence-2, whose, notes]
- id: payout-ok
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  data: '0x63bd1d4a'
  from: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  is: '0x'
  says: 'the Payout key can run payout at the block'
  for: [what, evidence-1]
- id: payout-other
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  data: '0x63bd1d4a'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'access denied'
  says: 'nobody without a rank can run payout'
  for: [what, evidence-1, justification]
- id: claim-reverts
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: getMyDividends()()
  from: '0x41fb25057a38916ed8b6b3f15ddec6a68862033e'
  reverts_with: 'pay mode does not the same'
  says: 'an investor''s own claim reverts in push mode'
  for: [what, evidence-1, justification]
- id: pull-reverts
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: setPullPaymode()()
  from: '0x3eb4e123b1068a9b94b3c636261fbc13a5cd5518'
  reverts_with: 'cannot set pull pay mode if latest time is 0'
  says: 'even the Full admin cannot switch to pull mode before a payout'
  for: [action, notes]
- id: round
  call: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  data: '0x00000000'
  override:
    '0xa57b5360b003944e5e448933fb62db9595a409e5':
      code: '0x6363bd1d4a60e01b6000526000600060046000600073311f71389e3de68f7b2097ad02c6ad7b2dde4c715af1603357600080fd5b73311f71389e3de68f7b2097ad02c6ad7b2dde4c713160005260206000f3'
  is: '0x000000000000000000000000000000000000000000000000177c779770fddaf8'
  says: 'a payout round from the Payout key leaves 1.692359052303915768 ETH: it pays out 0.069741328960611448 ETH'
  for: [evidence-3, notes]
- id: round-skipped
  call: '0xa57b5360b003944e5e448933fb62db9595a409e5'
  data: '0x00000000'
  override:
    '0xa57b5360b003944e5e448933fb62db9595a409e5':
      code: '0x6363bd1d4a60e01b6000526000600060046000600073311f71389e3de68f7b2097ad02c6ad7b2dde4c715af1603357600080fd5b73311f71389e3de68f7b2097ad02c6ad7b2dde4c713160005260206000f3'
    '0x41fb25057a38916ed8b6b3f15ddec6a68862033e':
      code: '0x600080fd'
  is: '0x00000000000000000000000000000000000000000000000017f9deef8045faf8'
  says: 'with revert-only code at 0x41fb25057a38916ed8b6b3f15ddec6a68862033e the round succeeds and its 0.035298 ETH dividend stays'
  for: [what, evidence-3, justification, action]
- id: provide-access
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  line: 246
  has: 'function provideAccess(address addr, AccessRank rank) public onlyAdmin(AccessRank.Full) {'
  says: 'the Full admin can grant Payout or Paymode rank with provideAccess'
  for: [notes]
- id: grant-ok
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: 'provideAccess(address,uint8)()'
  args: ['0x000000000000000000000000000000000000beef', 1]
  from: '0x3eb4e123b1068a9b94b3c636261fbc13a5cd5518'
  is: '0x'
  says: 'the Full admin can grant Payout rank to another address'
  for: [notes]
- id: grant-other
  call: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  fn: 'provideAccess(address,uint8)()'
  args: ['0x000000000000000000000000000000000000beef', 1]
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'access denied'
  says: 'nobody without Full rank can grant a rank'
  for: [notes]
- id: set-admin-addr
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  line: 551
  has: 'function setAdminAddr(address addr) public onlyAdmin(AccessRank.Full) {'
  says: 'the Full admin can change the fee admin address with setAdminAddr'
  for: [notes]
- id: set-payer-addr
  source: '0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71'
  file: Revolution.sol
  line: 559
  has: 'function setPayerAddr(address addr) public onlyAdmin(AccessRank.Full) {'
  says: 'the Full admin can change the fee payer address with setPayerAddr'
  for: [notes]

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-179, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payout is admin-ranked and pays each investor by unchecked send; the Full admin can switch to pull after a payout and grant ranks; investor 0x41fb2505 is no code; with revert-only code its dividend stays."
  claims: "856f595c952a614fc00185d80e7b3b9aab4b2a9124e79347b31750b04d8e68cb"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to the in-use list (accounts on this code holding ETH or called in the 90 days to block 26,660,000); the other claims are unchanged and all checks pass."
  claims: "2530f35564a68231d7c61189b9041bf2ec3b4355a2ad666c4a247750f1a3942b"
related: []
---

## What happens

Revolution takes deposits and promises investors 3.33 percent of their stake per payout. In push mode, which it is in, only an admin key pays, by send, and an investor cannot claim. If an investor's account has code that can't take the 2,300-gas stipend, its dividend is skipped and stays.

## Evidence

- [payout](https://etherscan.io/address/0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71#code) needs an admin rank and pays each investor by a send whose failure is ignored; the investor's own claim works only in pull mode.
- [The contract](https://etherscan.io/address/0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71#code) holds 1.76 ETH for 17 investors; investor 0x41fb2505 has a value of 1.06 ETH.
- A [payout](https://etherscan.io/address/0x311f71389e3de68f7b2097ad02c6ad7b2dde4c71#code) round pays out 0.0697 ETH; with revert-only code at 0x41fb2505 it succeeds and that investor's 0.0353 ETH stays.

## Reviewer notes

### Mechanism

A deposit (doInvest, lines 463-505) sends the admin and payer fees on at once (lines 489-490) and stores the sender's value. In push mode, payout (lines 507-549) needs the Payout or Full rank (lines 233-236): each round pays every stored investor 3.33 percent of its value plus any referral bonus, which is zeroed first (lines 536-538), by send whose failure is ignored (lines 580-589). A skipped dividend is not owed later. The investor's own claim, getMyDividends (line 433), works only in pull mode; setPullPaymode() (line 567) is onlyAdmin(AccessRank.Paymode), which the Full admin 0x3eb4e123b1068a9b94b3c636261fbc13a5cd5518 also passes (lines 233-236), and needs a payout first (line 284). The Full admin can grant Payout or Paymode rank to another address with provideAccess(address,uint8) (line 246), and set the fee addresses with setAdminAddr(address) and setPayerAddr(address) (lines 551-565). There is no other ETH exit and no admin sweep.

At block 26,660,000 the contract is in push mode with no payout since the wave began on 17 October 2018; it holds 1.76 ETH, all investor money, for 17 investors. At deployment Full rank went to 0x3eb4e123 (27 transactions, the same by block 10,000,000) and Payout rank to 0xa57b5360 (53, the same by block 9,500,000), both without code: dormant, but presumed live.

### Checks

- Header facts: this address alone, at block 26,660,000; 2 addresses run this code.
- payout runs from the Payout key and reverts from others; an investor's getMyDividends and setPullPaymode revert. The round pair runs payout through stand-in code at the Payout key (called with a dummy selector) that returns the contract's balance afterwards.
- An explorer query of LogProvideAccess over the whole history shows only those two grants.
- Ruled out: an investor's own exit at the block, and an admin payment to a chosen address.
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path.
- Copies (#4356): 2 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant admin keys do not take it out.
- 2026-12-22: copies 1 -> 2, the in-use accounts, with their list (#4356, skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
