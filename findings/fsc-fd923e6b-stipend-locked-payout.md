---
id: fsc-fd923e6b-stipend-locked-payout
format: 2
title: 'Second FSC contract pays investors only by transfers its admins send'
status: confirmed
severity: INFORMATIONAL
justification: 'Admins push each daily payout by transfer; a coded investor''s fails, and its deposit is never released.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xfd923e6bf1994b59ee178fd1953d538808d9ff83"
  name: "FSC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfd923e6bf1994b59ee178fd1953d538808d9ff83#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1197
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay investors with call in a new deployment, or let them claim; a coded investor''s deposit has no other way out.'
evidence_level: source
checks:
- id: record
  source: '0xfd923e6bf1994b59ee178fd1953d538808d9ff83'
  file: FSC.sol
  line: 536
  has: 'function christmas(uint start, uint end) external onlyWhitelistAdmin {'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xfd923e6bf1994b59ee178fd1953d538808d9ff83'
  file: FSC.sol
  line: 648
  has: 'if (money > 0) userAddress.transfer(money);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: real
  tx: '0x2acaf4a5038c8180fc984f7f7608a4a7978cc174f9906147c3d3fb55ad84e2a8'
  to: '0xfd923e6bf1994b59ee178fd1953d538808d9ff83'
  ok: true
  says: 'the real payout, in block 10,890,303'
  for: [evidence-1, notes]
- id: push-plain
  call: '0x4d6db393b47e5874b036d4fe4a9348822b66db2d'
  data: '0x00000000'
  from: '0x4d6db393b47e5874b036d4fe4a9348822b66db2d'
  at: 10890302
  override:
    '0x4d6db393b47e5874b036d4fe4a9348822b66db2d':
      code: '0x3415600657005b73e0d2bed8fddcfc27962baa3450e77430163f37e731611fe0527f75eeadcd00000000000000000000000000000000000000000000000000000000610000527f0000000000000000000000000000000000000000000000000000000000000000610020527f0000001a00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073fd923e6bf1994b59ee178fd1953d538808d9ff835af161200052611fe05173e0d2bed8fddcfc27962baa3450e77430163f37e73103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000085b21ac82ff8'
  says: 'an admin''s christmas run pays a stored investor'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x4d6db393b47e5874b036d4fe4a9348822b66db2d'
  data: '0x00000000'
  from: '0x4d6db393b47e5874b036d4fe4a9348822b66db2d'
  at: 10890302
  override:
    '0x4d6db393b47e5874b036d4fe4a9348822b66db2d':
      code: '0x3415600657005b73e0d2bed8fddcfc27962baa3450e77430163f37e731611fe0527f75eeadcd00000000000000000000000000000000000000000000000000000000610000527f0000000000000000000000000000000000000000000000000000000000000000610020527f0000001a00000000000000000000000000000000000000000000000000000000610040526000600061004460007f000000000000000000000000000000000000000000000000000000000000000073fd923e6bf1994b59ee178fd1953d538808d9ff835af161200052611fe05173e0d2bed8fddcfc27962baa3450e77430163f37e73103612020526040612000f3'
    '0xe0d2bed8fddcfc27962baa3450e77430163f37e7':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: owner
  storage: '0xfd923e6bf1994b59ee178fd1953d538808d9ff83'
  slot: '0x1'
  is: '0x000000000000000000000000ed7c5fefe0790db355b0316f41269006ecd87653'
  says: 'the owner is 0xed7c5fef'
  for: [evidence-2, notes]
- id: fsc-owner
  storage: '0xae2e491d5cdfbcd5449391862736c8c31b0568d9'
  slot: '0x1'
  is: '0x000000000000000000000000ed7c5fefe0790db355b0316f41269006ecd87653'
  says: 'FSC 0xae2e491d has the same owner'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xfd923e6bf1994b59ee178fd1953d538808d9ff83']
  is: 798530000000000008
  says: 'the contract holds 0.7985 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a299f8-900e-7222-82be-9159206f648c, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: christmas is admin-only and pays stored investors by transfer; push pays and coded investor reverts; owner also runs FSC 0xae2e491d; 0.7985 ETH held."
  claims: "26385f437b769e2a0f86c8b090c4f0abe837f38a57c9b410ed99d0faecd2bc0f"
related: []
---

## What happens

This scheme pays daily returns on ETH deposits when an admin runs christmas, which sends each investor its share with transfer, and it releases a deposit only after enough paid days. If an investor's account has code that can't take the 2,300-gas stipend, its deposit stays locked.

## Evidence

- [christmas](https://etherscan.io/address/0xfd923e6bf1994b59ee178fd1953d538808d9ff83#code) can be run only by the contract's admins; it pays each stored investor with transfer and counts the day only if that succeeds.
- [The contract](https://etherscan.io/address/0xfd923e6bf1994b59ee178fd1953d538808d9ff83#code) holds 0.7985 ETH. Its owner is 0xed7c5fef, who also runs the FSC contract 0xae2e491d with the same payout.

## Reviewer notes

### Mechanism

The code is a variant of FSC (0xae2e491d). christmas(start, end), whitelisted admins only (line 536), walks the stored investors; while investTimes is below the cycle it adds the day's bonus and pays it with transfer (line 648). A refusal reverts the run, so nothing is recorded for that investor; an admin can run the others without it. A deposit moves to freeAmount only on a run that finds the cycle complete, so it stays frozen as well. happy() then withdraws only what is free.

At the block: balance 0.7985 ETH. The last christmas payout to other users was in block 10,890,303. Dormant: an admin has to run it again.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before a real payout (block 10,890,303), with a stand-in at its sender's address: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: the investor's own path: christmas is for admins only, and happy needs a released deposit.
- Ruled out: an owner rescue: no function sends the balance to the owner.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
