---
id: escrow-91711e6d-stipend-locked-payout
format: 2
title: 'An escrow party whose code refuses the stipend loses its share'
status: confirmed
severity: INFORMATIONAL
justification: 'Each party is paid only by transfer; if its receive can''t take the stipend even warm, its share can''t leave.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x91711e6ddb9d27ce2edfe7700e83f6495136ade0"
  name: "Escrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x91711e6ddb9d27ce2edfe7700e83f6495136ade0#code
  proxy_of:
  copies: 15
  family: '0x13fed4913ab6110bf044372b0f6648da6962535017313af89cb774cc8e2e48af'
  upgradeable: "no"
  admin:
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Agree and pay out before either party''s account takes code that refuses 2,300 gas; the parties can''t be changed.'
evidence_level: source
checks:
- id: record
  source: '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0'
  file: Escrow.sol
  line: 53
  has: address public party_a;
  says: the parties are fixed at deployment
  for:
  - what
  - evidence-1
  - whose
- id: push
  source: '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0'
  file: Escrow.sol
  line: 105
  has: party_a.transfer(party_a_gets);
  says: the payout is a transfer, which reverts on failure
  for:
  - what
  - evidence-1
  - justification
  - action
- id: party-a
  call: '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0'
  fn: party_a()(address)
  is: '0x67d80b18ef42b1ff978d6182a541368d60243fb7'
  says: party A is 0x67d80b18
  for:
  - evidence-2
  - whose
  - notes
- id: party-b
  call: '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0'
  fn: party_b()(address)
  is: '0x9a3771f3592ebb04b59db34121f016bb6386c1ef'
  says: party B is 0x9a3771f3
  for:
  - evidence-2
  - whose
  - notes
- id: voter
  call: '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0'
  fn: withdrawal_last_voter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: nobody has asked for a payout
  for:
  - evidence-2
  - notes
- id: party-a-code
  code: '0x67d80b18ef42b1ff978d6182a541368d60243fb7'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: party-b-code
  code: '0x9a3771f3592ebb04b59db34121f016bb6386c1ef'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0'
  is: 3168000000000000
  says: the contract holds 0.0032 ETH
  for:
  - evidence-2
  - whose
  - notes
- id: zero-skip
  source: '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0'
  file: Escrow.sol
  line: 104
  has: if (party_a_gets > 0) {
  says: a share of 0 is not sent, so a split can pay one party alone
  for:
  - what
  - justification
- id: push-plain
  call: '0x47c8f28e6056374aba3df0854306c2556b104601'
  data: '0x00000000'
  override:
    '0x47c8f28e6056374aba3df0854306c2556b104601':
      code: '0x7367d80b18ef42b1ff978d6182a541368d60243fb731611fe0527f2dddf3e10000000000000000000000000000000000000000000000000002d051610000527fdea980000000000000000000000000000000000000000000000000000002d051610020527fdea9800000000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f00000000000000000000000000000000000000000000000000000000000000007391711e6ddb9d27ce2edfe7700e83f6495136ade05af161200052611fe0517367d80b18ef42b1ff978d6182a541368d60243fb73103612020526040612000f3'
    '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000002d051dea98000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000002d051dea98000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000067d80b18ef42b1ff978d6182a541368d60243fb7'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000002d051dea98000'
  says: 'with party A''s request in storage, the operator''s approval pays party A 0.0008 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x47c8f28e6056374aba3df0854306c2556b104601'
  data: '0x00000000'
  override:
    '0x47c8f28e6056374aba3df0854306c2556b104601':
      code: '0x7367d80b18ef42b1ff978d6182a541368d60243fb731611fe0527f2dddf3e10000000000000000000000000000000000000000000000000002d051610000527fdea980000000000000000000000000000000000000000000000000000002d051610020527fdea9800000000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f00000000000000000000000000000000000000000000000000000000000000007391711e6ddb9d27ce2edfe7700e83f6495136ade05af161200052611fe0517367d80b18ef42b1ff978d6182a541368d60243fb73103612020526040612000f3'
    '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000002d051dea98000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000002d051dea98000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x00000000000000000000000067d80b18ef42b1ff978d6182a541368d60243fb7'
    '0x67d80b18ef42b1ff978d6182a541368d60243fb7':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: same-size
  code: '0x91711e6ddb9d27ce2edfe7700e83f6495136ade0'
  is: contract
  bytes: 2014
  says: 'the runtime code is 2,014 bytes'
  for: [notes]
- id: twin-size
  code: '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4'
  is: contract
  bytes: 2014
  says: 'the carded twin 0x26a868a8''s runtime code is also 2,014 bytes'
  for: [notes]
- id: twin-run
  bytecode: '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4'
  has: '405180830381600087803b15801561040557600080fd5b505af1158015610419'
  says: 'the twin''s code has this contract''s 32 bytes at offset 1,007'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: same code as confirmed escrow 0x26a868a8 (checked); party payouts by transfer (105, 108), zero share skipped; copied #4209 sentence dropped"
  claims: "55b83f9c4769786a5466790f19dfc4e32587243ece658d559c97424968a29f19"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to 15 to match its copies list; checks pass at block 26,660,000."
  claims: "8127aed639ebbb88fa389a6c1bc3e888ff1150fd2cbe094f8c08ba52fa7ebe16"
related: []
---

## What happens

This escrow pays its two parties by transfer once two of three approvers agree on a split. If a party's account has code whose receive can't take the 2,300-gas stipend even warm, any split paying it reverts and its share stays. A split giving it nothing still pays the other party.

## Evidence

- [request_withdrawal](https://etherscan.io/address/0x91711e6ddb9d27ce2edfe7700e83f6495136ade0#code) pays both stored parties with transfer in the second approver's call, so one refusal reverts both.
- [The contract](https://etherscan.io/address/0x91711e6ddb9d27ce2edfe7700e83f6495136ade0#code) holds 0.0032 ETH for 0x67d80b18 and 0x9a3771f3. No split has been asked for at the block.

## Reviewer notes

### Mechanism

party_a (line 53) and party_b are fixed at deployment. request_withdrawal(a, b), for the two parties and the operator's wallet, records a split; a second approver who asks for the same one triggers both payments (line 105 and the next). A refusal reverts the call. A share of 0 is skipped, so two approvers can still agree to pay the plain party alone; the coded party's own share then stays. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it. It needs a second approver for that in any case.

At the block: balance 0.0032 ETH, no request stored. party_a 0x67d80b18: no code; party_b 0x9a3771f3: no code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Same code as 0x26a868a8, already carded: both runtimes are 2,014 bytes and share the 32 bytes at offset 1,007; the full code hashes match at the block.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner rescue: the operator's wallet has one vote and no withdrawal of its own.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4481: filed as a candidate under PQ-40; the contract runs the same code as one already carded.
- 2026-12-22: #4529: same-code claim backed by checks: both runtimes' sizes and a 32-byte run of this code in the carded twin's; the full code hashes match at the block.
- 2026-12-22: #4529: reworded: dropped a sentence carried over from 0x26a868a8's card (read for #4209's 1 to 10 ETH tier); this contract holds less than 0.1 ETH.
- 2026-12-22: #4529: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
