---
id: fsc-ae2e491d-stipend-locked-payout
format: 2
title: 'FSC pays its investors only by transfers its admins send'
status: confirmed
severity: INFORMATIONAL
justification: 'Admins push each daily payout by transfer; a coded investor''s fails, and its deposit is never released.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xae2e491d5cdfbcd5449391862736c8c31b0568d9"
  name: "FSC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xae2e491d5cdfbcd5449391862736c8c31b0568d9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 4273
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay investors with call in a new deployment, or let them claim; there is no other way out for a coded investor''s deposit.'
evidence_level: source
checks:
- id: gate
  source: '0xae2e491d5cdfbcd5449391862736c8c31b0568d9'
  file: FSC.sol
  line: 518
  has: 'function christmas(uint start, uint end) external onlyWhitelistAdmin {'
  says: 'only the operator''s admins run the daily payout'
  for: [what, evidence-1, justification, action]
- id: payee
  source: '0xae2e491d5cdfbcd5449391862736c8c31b0568d9'
  file: FSC.sol
  line: 526
  has: 'address userAddr = indexMapping[i];'
  says: 'the payee is a stored user'
  for: [what, evidence-1]
- id: push
  source: '0xae2e491d5cdfbcd5449391862736c8c31b0568d9'
  file: FSC.sol
  line: 630
  has: 'if (money > 0) userAddress.transfer(money);'
  says: 'users are paid with transfer, so a refusal reverts the run'
  for: [what, evidence-1, justification, action]
- id: steps
  source: '0xae2e491d5cdfbcd5449391862736c8c31b0568d9'
  file: FSC.sol
  line: 559
  has: 'if (user.investTimes < smallCycle) {'
  says: 'the deposit is released only after enough paid daily steps'
  for: [what, evidence-2, justification]
- id: push-plain
  call: '0xed7c5fefe0790db355b0316f41269006ecd87653'
  data: '0x00000000'
  override:
    '0xed7c5fefe0790db355b0316f41269006ecd87653':
      code: '0x73832b8caf468fef36106bb17fbb78a825c8ba54d831611fe0527f9160ec55000000000000000000000000832b8caf468fef36106bb17fbb78a825610000527fc8ba54d800000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f000000000000000000000000000000000000000000000000000000000000000073ae2e491d5cdfbcd5449391862736c8c31b0568d95af1612000527f75eeadcd00000000000000000000000000000000000000000000000000000000610000527f0000000200000000000000000000000000000000000000000000000000000000610020527f0000000200000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f000000000000000000000000000000000000000000000000000000000000000073ae2e491d5cdfbcd5449391862736c8c31b0568d95af161200052611fe05173832b8caf468fef36106bb17fbb78a825c8ba54d83103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000133e0155085000'
  says: 'the owner''s christmas run pays user 2 once the owner has set its status back to 0 (0.0054 ETH)'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xed7c5fefe0790db355b0316f41269006ecd87653'
  data: '0x00000000'
  override:
    '0xed7c5fefe0790db355b0316f41269006ecd87653':
      code: '0x73832b8caf468fef36106bb17fbb78a825c8ba54d831611fe0527f9160ec55000000000000000000000000832b8caf468fef36106bb17fbb78a825610000527fc8ba54d800000000000000000000000000000000000000000000000000000000610020527f0000000000000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f000000000000000000000000000000000000000000000000000000000000000073ae2e491d5cdfbcd5449391862736c8c31b0568d95af1612000527f75eeadcd00000000000000000000000000000000000000000000000000000000610000527f0000000200000000000000000000000000000000000000000000000000000000610020527f0000000200000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f000000000000000000000000000000000000000000000000000000000000000073ae2e491d5cdfbcd5449391862736c8c31b0568d95af161200052611fe05173832b8caf468fef36106bb17fbb78a825c8ba54d83103612020526040612000f3'
    '0x832b8caf468fef36106bb17fbb78a825c8ba54d8':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: user2
  call: '0xae2e491d5cdfbcd5449391862736c8c31b0568d9'
  fn: getUserAddressById(uint256)(address)
  args: [2]
  is: '0x832b8caf468fef36106bb17fbb78a825c8ba54d8'
  from: '0xed7c5fefe0790db355b0316f41269006ecd87653'
  says: 'user 2 is 0x832b8caf'
  for: [notes]
- id: owner
  storage: '0xae2e491d5cdfbcd5449391862736c8c31b0568d9'
  slot: '0x1'
  is: '0x000000000000000000000000ed7c5fefe0790db355b0316f41269006ecd87653'
  says: 'the owner is 0xed7c5fef'
  for: [notes]
- id: owner-code
  code: '0xed7c5fefe0790db355b0316f41269006ecd87653'
  is: delegation
  says: 'the owner''s account has an EIP-7702 delegation'
  for: [notes]
- id: user-code
  code: '0x832b8caf468fef36106bb17fbb78a825c8ba54d8'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xae2e491d5cdfbcd5449391862736c8c31b0568d9']
  is: 2850000000000000000
  says: 'the contract holds 2.85 ETH'
  for: [evidence-2, whose, notes]
- id: skipped-2
  call: '0xed7c5fefe0790db355b0316f41269006ecd87653'
  data: '0x00000000'
  override:
    '0xed7c5fefe0790db355b0316f41269006ecd87653':
      code: '0x73832b8caf468fef36106bb17fbb78a825c8ba54d831611fe0527f75eeadcd00000000000000000000000000000000000000000000000000000000610000527f0000000200000000000000000000000000000000000000000000000000000000610020527f0000000400000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f000000000000000000000000000000000000000000000000000000000000000073ae2e491d5cdfbcd5449391862736c8c31b0568d95af161200052611fe05173832b8caf468fef36106bb17fbb78a825c8ba54d83103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'today a run over users 2 to 4 pays user 2 nothing'
  for: [evidence-2, notes]
- id: skipped-3
  call: '0xed7c5fefe0790db355b0316f41269006ecd87653'
  data: '0x00000000'
  override:
    '0xed7c5fefe0790db355b0316f41269006ecd87653':
      code: '0x73209bc986b78a5c2308d3c581ac5f886081bea76031611fe0527f75eeadcd00000000000000000000000000000000000000000000000000000000610000527f0000000200000000000000000000000000000000000000000000000000000000610020527f0000000400000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f000000000000000000000000000000000000000000000000000000000000000073ae2e491d5cdfbcd5449391862736c8c31b0568d95af161200052611fe05173209bc986b78a5c2308d3c581ac5f886081bea7603103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'today a run over users 2 to 4 pays user 3 nothing'
  for: [evidence-2, notes]
- id: skipped-4
  call: '0xed7c5fefe0790db355b0316f41269006ecd87653'
  data: '0x00000000'
  override:
    '0xed7c5fefe0790db355b0316f41269006ecd87653':
      code: '0x73335c09e95aa7c44c3f01a51d1b2064355ed08fdc31611fe0527f75eeadcd00000000000000000000000000000000000000000000000000000000610000527f0000000200000000000000000000000000000000000000000000000000000000610020527f0000000400000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f000000000000000000000000000000000000000000000000000000000000000073ae2e491d5cdfbcd5449391862736c8c31b0568d95af161200052611fe05173335c09e95aa7c44c3f01a51d1b2064355ed08fdc3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'today a run over users 2 to 4 pays user 4 nothing'
  for: [evidence-2, notes]
- id: status
  source: '0xae2e491d5cdfbcd5449391862736c8c31b0568d9'
  file: FSC.sol
  line: 332
  has: 'function actUserStatus(address addr, uint status) external onlyWhitelistAdmin {'
  says: 'an admin sets each user''s status'
  for: [evidence-2, notes]
- id: paused
  source: '0xae2e491d5cdfbcd5449391862736c8c31b0568d9'
  file: FSC.sol
  line: 553
  has: 'if (userGlobal.status == 1) {'
  says: 'a user with status 1 is skipped'
  for: [evidence-2, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a299e5-5ddf-7389-8c30-19216bdda03e, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: christmas is onlyWhitelistAdmin and pays by transfer (FSC.sol 518, 630); paused investors at status 1 are a dormant path an admin resumes"
  claims: "c27b18a0d9ba70d147ea6760db20e75379a20f8a8eeb191c17ee1ec6a9577df3"
related: []
---

## What happens

FSC pays daily returns on ETH deposits when an admin runs christmas, which sends each investor its share with transfer, and releases a deposit only after 5 payouts. If an investor's account has code that can't take the 2,300-gas stipend, its payout fails and its deposit stays locked.

## Evidence

- [christmas](https://etherscan.io/address/0xae2e491d5cdfbcd5449391862736c8c31b0568d9#code) can be run only by the contract's admins; it pays each stored investor with transfer and counts the step only if that succeeds.
- [The contract](https://etherscan.io/address/0xae2e491d5cdfbcd5449391862736c8c31b0568d9#code) holds 2.85 ETH of three deposits of 1 ETH; its admins have paused these investors and can resume them at any time.

## Reviewer notes

### Mechanism

exit() (investors) and importGlobal() (admins) store each user in indexMapping. christmas(start, end) (lines 518-615) walks those indexes; while investTimes is below 5 it adds the user's daily bonus, raises investTimes and pays through sendMoneyToUser, which is userAddress.transfer(money) (line 630). A transfer to an account whose code needs more than 2,300 gas fails and reverts the run, so nothing is recorded for that user; the admin can run the other indexes without it and loses nothing. The deposit moves to freeAmount only on a run that finds investTimes at 5, so it stays frozen as well.

At the block the three investors have status 1, which skips payout and release (their accounts have no code). actUserStatus(user, 0) by an admin or the owner resumes them; new investors start at status 0. The owner 0xed7c5fef has nonce 3372 at the block and 0 at block 20,000,000. Even once released, a deposit is withdrawn through happy(), which refuses any account with code; that is another issue.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call from the owner, which first sets the user's status back to 0: the run pays user 2 while that account has no code, and reverts once it has code that writes storage (over 2,300 gas).
- Ruled out: the investor's own path: christmas is for admins only, and happy and repeatPldge need a released deposit.
- Ruled out: an owner rescue: no function sends the balance to the owner, and there is no upgrade.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4410: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; none has code at 26,699,774.
