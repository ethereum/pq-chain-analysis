---
id: kronfarm-f13ca739-stipend-locked-payout
format: 2
title: 'One staker''s code stops KronFarm''s rewards for every staker'
status: confirmed
severity: INFORMATIONAL
justification: 'Each reward round pays all stakers by transfer in one call; one coded staker makes every round revert.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf13ca7396a844929b34ecf6ff8555fef1c1efb62"
  name: "KronFarm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf13ca7396a844929b34ecf6ff8555fef1c1efb62#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x53139b858df8ede57862b91fd2126b07c988b704"
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Pay with call, or let stakers claim; stakers should unstake before their account takes code.'
evidence_level: source
checks:
- id: record
  source: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  file: KronFarm.sol
  line: 1290
  has: 'stakers.push(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  file: KronFarm.sol
  line: 1369
  has: 'payable(recipient).transfer(payment * 2);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  data: '0xb0370e0c'
  from: '0x469451c47a5830b681adda65734b9ee8ef6f3b8d'
  is: '0x'
  at: 26331806
  says: 'a caller''s reward round pays all stakers, on the state before the last real one'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  data: '0xb0370e0c'
  from: '0x469451c47a5830b681adda65734b9ee8ef6f3b8d'
  override:
    '0x221bc159ad348352d75c61399a8749f5d78ef414':
      code: '0x5f545f555f5ff3'
  reverts: true
  at: 26331806
  says: 'the same call reverts once that account has code that needs more than 2,300 gas'
  for: [evidence-1, justification, what, action]
- id: staker
  call: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  fn: stakers(uint256)(address)
  args: [6]
  is: '0x221bc159ad348352d75c61399a8749f5d78ef414'
  says: '0x221bc159 is a stored staker'
  for: [what, notes]
- id: payee-code
  code: '0x221bc159ad348352d75c61399a8749f5d78ef414'
  is: delegation
  says: 'that account has an EIP-7702 delegation at the block'
  for: [notes]
- id: real
  tx: '0x675e832d8ce127a0b13e9bf8e6d4b8984c0dd3610fd604f8591e00e52d5c9961'
  to: '0xf13ca7396a844929b34ecf6ff8555fef1c1efb62'
  ok: true
  says: 'the last real reward round, in block 26,331,807'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf13ca7396a844929b34ecf6ff8555fef1c1efb62']
  is: 2070408156352833
  says: 'the contract holds 0.0021 ETH'
  for: [evidence-2, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: issueRewards pays every staker by transfer in one loop (1369); unstake and issueRewards refuse coded callers (1307, 1341); no other ETH exit; push runs back it"
  claims: "3685b2871f8a5bbc5c2ba9f59ba3a18409fc2e73b06a02d44db9e4a6728ced85"
related: []
---

## What happens

KronFarm shares its ETH among all stakers in one call that anyone without code can make, with transfer. If one staker's account has code that can't take the 2,300-gas stipend, the call reverts and no staker is paid. That staker can't leave either: unstaking refuses accounts with code.

## Evidence

- [issueRewards](https://etherscan.io/address/0xf13ca7396a844929b34ecf6ff8555fef1c1efb62#code) pays every stored staker with transfer in one loop, so one refusal reverts the whole round.
- [The contract](https://etherscan.io/address/0xf13ca7396a844929b34ecf6ff8555fef1c1efb62#code) holds 0.0021 ETH, which leaves only through such rounds. The last one was in block 26,331,807.

## Reviewer notes

### Mechanism

stakeTokens adds msg.sender to the stakers list (line 1290). issueRewards, open to any account without code, takes a share of the balance and pays each staker with a stake above zero (line 1369), then the owner and the caller. A refusal reverts the round. Only a staker whose stake is zero is skipped, and unstakeTokens refuses a caller with code, so a coded staker can't take itself out of the list. No other function sends ETH.

At the block: balance 0.0021 ETH, seven stakers stored.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call on the state before the last real round (block 26,331,807), from its sender: the round succeeds, and reverts once one staker has code that writes storage (over 2,300 gas).
- Ruled out: a claim by a staker: none.
- Ruled out: an owner function that removes a staker or withdraws the ETH: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes in the 90 days to the block and hold less than 0.1 ETH.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 5 accounts are owed or hold value; at 26,699,774, 1 has an EIP-7702 delegation: 0x221bc159ad348352d75c61399a8749f5d78ef414.
