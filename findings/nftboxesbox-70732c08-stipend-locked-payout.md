---
id: nftboxesbox-70732c08-stipend-locked-payout
format: 2
title: 'One payee''s code locks the whole team''s share of an NFT box sale'
status: confirmed
severity: INFORMATIONAL
justification: 'All shares of a box leave in one call by transfer; if one payee''s code refuses it, nobody is paid.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x70732c08fb6dbb06a64bf619c816c22aed12267a"
  name: "NFTBoxesBox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x70732c08fb6dbb06a64bf619c816c22aed12267a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb0c58e55ad0641912c281a0923da90b15d5eac50"
value:
  usd: 6609
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Run distributeShares before a payee''s account takes code that refuses 2,300 gas, or have the owner replace that payee first.'
evidence_level: source
checks:
- id: record
  source: '0x70732c08fb6dbb06a64bf619c816c22aed12267a'
  file: NFTBoxesBox.sol
  line: 1841
  has: 'team.push(payable(0x3428B1746Dfd26C7C725913D829BE2706AA89B2e));'
  says: 'the team is set at deployment'
  for: [what, evidence-1, whose]
- id: push
  source: '0x70732c08fb6dbb06a64bf619c816c22aed12267a'
  file: NFTBoxesBox.sol
  line: 2094
  has: 'team[i].transfer(share);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b733428b1746dfd26c7c725913d829be2706aa89b2e31611fe0527ffb4a255800000000000000000000000000000000000000000000000000000000610000527f0000000c00000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007370732c08fb6dbb06a64bf619c816c22aed12267a5af161200052611fe051733428b1746dfd26c7c725913d829be2706aa89b2e3103612020526040612000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000a422a7bc9f80000'
  says: 'a third party''s distributeShares pays a team member 0.7392 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x28c6c06298d514db089934071355e5743bf21d60'
  data: '0x00000000'
  from: '0x28c6c06298d514db089934071355e5743bf21d60'
  override:
    '0x28c6c06298d514db089934071355e5743bf21d60':
      code: '0x3415600657005b733428b1746dfd26c7c725913d829be2706aa89b2e31611fe0527ffb4a255800000000000000000000000000000000000000000000000000000000610000527f0000000c00000000000000000000000000000000000000000000000000000000610020526000600061002460007f00000000000000000000000000000000000000000000000000000000000000007370732c08fb6dbb06a64bf619c816c22aed12267a5af161200052611fe051733428b1746dfd26c7c725913d829be2706aa89b2e3103612020526040612000f3'
    '0x3428b1746dfd26c7c725913d829be2706aa89b2e':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call fails and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: member
  call: '0x70732c08fb6dbb06a64bf619c816c22aed12267a'
  fn: team(uint256)(address)
  args: [0]
  is: '0x3428b1746dfd26c7c725913d829be2706aa89b2e'
  says: '0x3428b174 is a team member'
  for: [evidence-2, notes]
- id: boxes
  call: '0x70732c08fb6dbb06a64bf619c816c22aed12267a'
  fn: boxMouldCount()(uint256)
  is: 12
  says: '12 boxes exist'
  for: [notes]
- id: owner
  call: '0x70732c08fb6dbb06a64bf619c816c22aed12267a'
  fn: owner()(address)
  is: '0xb0c58e55ad0641912c281a0923da90b15d5eac50'
  says: 'the owner is 0xb0c58e55'
  for: [notes]
- id: payee-code
  code: '0x3428b1746dfd26c7c725913d829be2706aa89b2e'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x70732c08fb6dbb06a64bf619c816c22aed12267a']
  is: 4407500000000000000
  says: 'the contract holds 4.4075 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: distributeShares is public and pays team and artists by transfer in one loop (2094, 2098); push runs back it; only the owner can swap out a payee"
  claims: "9886e662a341b59a4ef1cae8f4cb42ccfcc8797cf5186345faa6f109f007f0b5"
related: []
---

## What happens

NFTBoxesBox sells boxes of art and shares each box's proceeds among a stored team and the box's artists, in one call anyone can make, each with transfer. If one payee's account has code that can't take the 2,300-gas stipend, the call reverts and none of them is paid.

## Evidence

- [distributeShares](https://etherscan.io/address/0x70732c08fb6dbb06a64bf619c816c22aed12267a#code) is open to anyone; it pays the team and the artists with transfer in one call, so one refusal reverts it for all.
- [The contract](https://etherscan.io/address/0x70732c08fb6dbb06a64bf619c816c22aed12267a#code) holds 4.4075 ETH. The proceeds of box 12 can be shared out now: 0.7392 ETH of them go to 0x3428b174.

## Reviewer notes

### Mechanism

distributeShares(id) works once per box that is sold out and not yet shared. It pays every member of `team` (set at line 1841) and every artist of the box its percentage with transfer (line 2094 and the artists' loop below it). A refusal reverts the whole call. The owner can change the artists of a box with removeArtist and addArtists, and the team with its own functions, and so take a coded payee out; that payee then loses its share, and until the owner acts nobody is paid. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out). The contract was read for #4209 or the 1 to 10 ETH tier and left out because anyone can send the payout; the ruling of 2026-12-22 04:48 on #4338 puts it back in.

At the block: balance 4.4075 ETH, 12 boxes, box 12 sold out and not shared. The simulated payee is the team member 0x3428b174 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim that pays one payee alone: none.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
