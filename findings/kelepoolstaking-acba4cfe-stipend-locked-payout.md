---
id: kelepoolstaking-acba4cfe-stipend-locked-payout
format: 2
title: 'KelePool pays small stakers back only by a transfer its operator sends'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the operator can refund, by transfer; a coded staker''s refund fails, and nothing obliges the foundation to pay it.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xacba4cfe7f30e64da787c6dc7dc34f623570e758"
  name: "KelePoolStaking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xacba4cfe7f30e64da787c6dc7dc34f623570e758#code
  proxy_of: "0x9970b0545c5f3a54987e192756d14beae78774c0"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3373
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Upgrade so that refunds use call or stakers withdraw themselves; until then the foundation can pay a coded staker by hand.'
evidence_level: source
checks:
- id: record
  source: '0x9970b0545c5f3a54987e192756d14beae78774c0'
  file: KelePoolStaking.sol
  line: 1014
  has: 'micros[msg.sender] += msg.value;'
  says: 'a deposit is recorded for its sender'
  for: [what, evidence-1, whose]
- id: refund
  source: '0x9970b0545c5f3a54987e192756d14beae78774c0'
  file: KelePoolStaking.sol
  line: 1126
  has: 'function refund(address receiver, uint256 amount) public onlyOperator {'
  says: 'only the operator can refund a deposit'
  for: [what, evidence-1, justification]
- id: push
  source: '0x9970b0545c5f3a54987e192756d14beae78774c0'
  file: KelePoolStaking.sol
  line: 1142
  has: 'payable(receiver).transfer(returned);'
  says: 'the refund is a transfer to the user'
  for: [what, evidence-1, justification, action]
- id: foundation
  source: '0x9970b0545c5f3a54987e192756d14beae78774c0'
  file: KelePoolStaking.sol
  line: 1148
  has: 'function withdraw(address receiver, uint256 amount) public onlyFoundation {'
  says: 'the foundation can pay any address'
  for: [evidence-2, notes]
- id: push-plain
  call: '0xacba4cfe7f30e64da787c6dc7dc34f623570e758'
  data: '0x410085df0000000000000000000000001037205640e85ce577567d231be68b7fb8ec013a000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x164edda0471d1f5d9cf7e2d3b63c2a4161ad239a'
  is: '0x'
  says: 'the operator refunds 0.1 ETH to a depositor'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0xacba4cfe7f30e64da787c6dc7dc34f623570e758'
  data: '0x410085df0000000000000000000000001037205640e85ce577567d231be68b7fb8ec013a000000000000000000000000000000000000000000000000016345785d8a0000'
  from: '0x164edda0471d1f5d9cf7e2d3b63c2a4161ad239a'
  override:
    '0x1037205640e85ce577567d231be68b7fb8ec013a':
      code: '0x5f545f555f5ff3'
  reverts: true
  says: 'the same call reverts once that account has code that needs more than 2,300 gas'
  for: [evidence-1, justification, what, action]
- id: user
  storage: '0xacba4cfe7f30e64da787c6dc7dc34f623570e758'
  slot: '0xaba6c719c57028a395882a24a39084feb27aa46261e825e7337df9f8eb92cf92'
  is: '0x00000000000000000000000000000000000000000000000002c68af0bb140000'
  says: '0x10372056 has 0.2 ETH recorded'
  for: [evidence-2, notes]
- id: operator
  storage: '0xacba4cfe7f30e64da787c6dc7dc34f623570e758'
  slot: '0x65'
  is: '0x0000000000000000000000164edda0471d1f5d9cf7e2d3b63c2a4161ad239a01'
  says: 'the operator is 0x164edda0 and deposits are open'
  for: [evidence-2, notes]
- id: foundation-is
  storage: '0xacba4cfe7f30e64da787c6dc7dc34f623570e758'
  slot: '0x67'
  is: '0x000000000000000000000000164edda0471d1f5d9cf7e2d3b63c2a4161ad239a'
  says: 'the foundation is the same account'
  for: [evidence-2, notes]
- id: recorded
  storage: '0xacba4cfe7f30e64da787c6dc7dc34f623570e758'
  slot: '0x6a'
  is: '0x0000000000000000000000000000000000000000000000002e67660d1873307a'
  says: '3.3437 ETH of deposits is recorded'
  for: [whose, notes]
- id: owner
  storage: '0xacba4cfe7f30e64da787c6dc7dc34f623570e758'
  slot: '0x66'
  is: '0x000000000000000000000000feef622fd1e5a2d68c78e5e5323db6799bd407f2'
  says: 'the owner, who can upgrade'
  for: [notes]
- id: user-code
  code: '0x1037205640e85ce577567d231be68b7fb8ec013a'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xacba4cfe7f30e64da787c6dc7dc34f623570e758']
  is: 2249697174776692858
  says: 'the contract holds 2.2497 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refund is onlyOperator and pays by transfer (KelePoolStaking.sol:1126,1142); runs: paid without code, reverts with code; foundation withdraw and owner upgrade are not obligations"
  claims: "e0576cd256b9a0f9e4082c4591b338f63d0212ab229350f8742e189689ae524a"
related: []
---

## What happens

KelePool's staking contract records small deposits for their senders. Before they are staked, only the operator can pay them back, with transfer. If the staker's account has code that can't take the 2,300-gas stipend, the refund fails and the deposit stays. The staker has no withdrawal of its own.

## Evidence

- [refund](https://etherscan.io/address/0x9970b0545c5f3a54987e192756d14beae78774c0#code) is for the operator alone; it lowers the staker's record and pays it with transfer, so a refusal reverts the refund.
- 0x10372056 has 0.2 ETH [recorded](https://etherscan.io/address/0xacba4cfe7f30e64da787c6dc7dc34f623570e758#code). The foundation, 0x164edda0, which is also the operator, can pay any address, but nothing obliges it.

## Reviewer notes

### Mechanism

depositV2 (line 1006) adds msg.value to micros[msg.sender] (line 1014). refund(receiver, amount) (line 1126) is onlyOperator: it lowers micros[receiver] (line 1135) and pays the receiver with transfer after sending the operator its gas fee. A receiver whose code needs more than 2,300 gas makes the whole refund revert, so the record stays and the ETH too. No function lets a staker withdraw.

The owner's paths: withdraw(receiver, amount) (line 1148), only the foundation 0x164edda0, may pay any address; the owner 0xfeef622f can upgrade the contract. Nothing obliges either, so they do not take the contract out (the lead on #4338, 2026-12-22).

At the block: balance 2.2497 ETH against 3.3437 ETH recorded in _system.balance; deposits are open. 0x10372056 (no code) deposited 0.2 ETH shortly before.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the implementation 0x9970b054; state read through the proxy.
- Executed as read-only calls at the block: the call succeeds while the payee has no code, and reverts once it has code that writes storage (over 2,300 gas).
- Not read: how much of each staker's record is already staked in validators.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 1 to 10 ETH.
- 2026-12-22: #4422 (second reader): confirmed; only the operator refunds, by transfer; the foundation's withdraw and the owner's upgrade don't take it out (#4338 ruling 1).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
