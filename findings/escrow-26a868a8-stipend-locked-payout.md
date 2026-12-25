---
id: escrow-26a868a8-stipend-locked-payout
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
  address: "0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4"
  name: "Escrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4#code
  proxy_of:
  copies: 15
  family: "0x13fed4913ab6110bf044372b0f6648da6962535017313af89cb774cc8e2e48af"
  upgradeable: "no"
  admin:
value:
  usd: 1847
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
  source: '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4'
  file: Escrow.sol
  line: 53
  has: 'address public party_a;'
  says: 'the parties are fixed at deployment'
  for: [what, evidence-1, whose]
- id: push
  source: '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4'
  file: Escrow.sol
  line: 105
  has: 'party_a.transfer(party_a_gets);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x47c8f28e6056374aba3df0854306c2556b104601'
  data: '0x00000000'
  override:
    '0x47c8f28e6056374aba3df0854306c2556b104601':
      code: '0x73865808bb012da37594d435237c6edbe4b4fc3bb131611fe0527f2dddf3e100000000000000000000000000000000000000000000000006f05b59610000527fd3b200000000000000000000000000000000000000000000000000000429d069610020527f189e000000000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f00000000000000000000000000000000000000000000000000000000000000007326a868a88a558b0cdf7094cd9b84b03ad551a7d45af161200052611fe05173865808bb012da37594d435237c6edbe4b4fc3bb13103612020526040612000f3'
    '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000000000000000000000000000006f05b59d3b20000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000429d069189e0000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000865808bb012da37594d435237c6edbe4b4fc3bb1'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000006f05b59d3b20000'
  says: 'with party A''s request in storage, the operator''s approval pays party A 0.5 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x47c8f28e6056374aba3df0854306c2556b104601'
  data: '0x00000000'
  override:
    '0x47c8f28e6056374aba3df0854306c2556b104601':
      code: '0x73865808bb012da37594d435237c6edbe4b4fc3bb131611fe0527f2dddf3e100000000000000000000000000000000000000000000000006f05b59610000527fd3b200000000000000000000000000000000000000000000000000000429d069610020527f189e000000000000000000000000000000000000000000000000000000000000610040525f5f6100445f7f00000000000000000000000000000000000000000000000000000000000000007326a868a88a558b0cdf7094cd9b84b03ad551a7d45af161200052611fe05173865808bb012da37594d435237c6edbe4b4fc3bb13103612020526040612000f3'
    '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x00000000000000000000000000000000000000000000000006f05b59d3b20000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x0000000000000000000000000000000000000000000000000429d069189e0000'
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x000000000000000000000000865808bb012da37594d435237c6edbe4b4fc3bb1'
    '0x865808bb012da37594d435237c6edbe4b4fc3bb1':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: party-a
  call: '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4'
  fn: party_a()(address)
  is: '0x865808bb012da37594d435237c6edbe4b4fc3bb1'
  says: 'party A is 0x865808bb'
  for: [evidence-2, whose, notes]
- id: party-b
  call: '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4'
  fn: party_b()(address)
  is: '0x9a3771f3592ebb04b59db34121f016bb6386c1ef'
  says: 'party B is 0x9a3771f3'
  for: [evidence-2, whose, notes]
- id: voter
  call: '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4'
  fn: withdrawal_last_voter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'nobody has asked for a payout'
  for: [evidence-2, notes]
- id: party-a-code
  code: '0x865808bb012da37594d435237c6edbe4b4fc3bb1'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: party-b-code
  code: '0x9a3771f3592ebb04b59db34121f016bb6386c1ef'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4']
  is: 1232078000000000000
  says: 'the contract holds 1.2321 ETH'
  for: [evidence-2, whose, notes]
- id: zero-skip
  source: '0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4'
  file: Escrow.sol
  line: 104
  has: 'if (party_a_gets > 0) {'
  says: 'a share of 0 is not sent, so a split can pay one party alone'
  for: [what, justification]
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
  note: "tools/verify_card.py, another model, from --prepare: party payouts are transfers (Escrow.sol 105); a zero share is skipped (104), so the other party can be paid alone; a coded party's own share can't leave"
  claims: "971ad28ab8512977a3010b3780132c6a50ea39961a4655d4b536d630a5b3439b"
- who: "skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block and the header facts match the node: the verified Escrow source pays party_a by transfer (lines 53, 104, 105); with a request in storage the operator's approval pays party A 0.5 ETH, and with code that needs more than 2,300 gas the call fails and nothing reaches it; party_a is 0x865808bb with no code; the contract holds 1.2321 ETH. The only change is the header copies 1 -> 7 with family 0x13fed491 and the matching Reviewer-notes line and History entry."
  claims: "319bfe7e100ba040e232ff33a40158ae3f26d8ab71290221dd86048905e1b754"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "40e3ecacbcf74959d5dc2ab5aec15c28ad4d2512d07de929b7d1547f51c9dbc6"
related: []
---

## What happens

This escrow pays its two parties by transfer once two of three approvers agree on a split. If a party's account has code whose receive can't take the 2,300-gas stipend even warm, any split paying it reverts and its share stays. A split giving it nothing still pays the other party.

## Evidence

- [request_withdrawal](https://etherscan.io/address/0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4#code) pays both stored parties with transfer in the second approver's call, so one refusal reverts both.
- [The contract](https://etherscan.io/address/0x26a868a88a558b0cdf7094cd9b84b03ad551a7d4#code) holds 1.2321 ETH for 0x865808bb and 0x9a3771f3. No split has been asked for at the block.

## Reviewer notes

### Mechanism

party_a (line 53) and party_b are fixed at deployment. request_withdrawal(a, b), for the two parties and the operator's wallet, records a split; a second approver who asks for the same one triggers both payments (line 105 and the next). A refusal reverts the call. A share of 0 is skipped, so two approvers can still agree to pay the plain party alone; the coded party's own share then stays. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out). It needs a second approver for that in any case. The contract was read for #4209 or the 1 to 10 ETH tier and left out because anyone can send the payout; the ruling of 2026-12-22 04:48 on #4338 puts it back in.

At the block: balance 1.2321 ETH, no request stored. party_a 0x865808bb: no code; party_b 0x9a3771f3: no code.

### Checks

- Header facts: this address alone, at block 26,660,000; 7 addresses run this code.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: an owner rescue: the operator's wallet has one vote and no withdrawal of its own.

- Copies (#4478): 7 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-22: #4460: reworded: a split that gives the coded party nothing still pays the other one (line 104); what locks is the coded party's own share.
- 2026-12-22: copies 1 -> 7, the in-use accounts, with their list (#4478, skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b).
- 2026-12-24: #5097: at 26,690,000, no account is owed or holds value; none has code at 26,699,774.
