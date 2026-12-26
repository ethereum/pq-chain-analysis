---
id: ethpledge-10ec03b7-stipend-locked-payout
format: 2
title: 'EthPledge pays a charity by transfers in the last donation or a cancellation'
status: confirmed
severity: INFORMATIONAL
justification: 'The last donor''s call pays the charity by transfer; a coded charity makes it revert, and the pledge is locked too.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x10ec03b714a2660581040c1a0329d88e381ca603"
  name: "EthPledge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x10ec03b714a2660581040c1a0329d88e381ca603#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd17431427186933da4715acbd1a89a51f855d738"
value:
  usd: 165
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a campaign''s charity account free of code that can''t take 2,300 gas until it is paid; no function changes the charity.'
evidence_level: source
checks:
- id: record
  source: '0x10ec03b714a2660581040c1a0329d88e381ca603'
  file: EthPledge.sol
  line: 72
  has: 'campaign[totalCampaigns].charity = charity;'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x10ec03b714a2660581040c1a0329d88e381ca603'
  file: EthPledge.sol
  line: 118
  has: 'campaign[campaignID].charity.transfer(campaign[campaignID].amountRaised + campaign[campaignID].amountPledged);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: push-plain
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73b30cb3b3e03a508db2a0a3e07ba1297b47bb0fb131611fe0527f0b7ef89b00000000000000000000000000000000000000000000000000000000610000527f0000000000000000000000000000000000000000000000000000000000000000610020525f5f6100245f7f000000000000000000000000000000000000000000000000013fbe85edc900007310ec03b714a2660581040c1a0329d88e381ca6035af161200052611fe05173b30cb3b3e03a508db2a0a3e07ba1297b47bb0fb13103612020526040612000f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000002c68af0bb140000'
  says: 'a third party''s 0.09 ETH donation completes the campaign and pays the charity 0.2 ETH'
  for: [evidence-1, evidence-2, justification, what, action]
- id: push-coded
  call: '0x00000000219ab540356cbb839cbe05303d7705fa'
  data: '0x00000000'
  override:
    '0x00000000219ab540356cbb839cbe05303d7705fa':
      code: '0x73b30cb3b3e03a508db2a0a3e07ba1297b47bb0fb131611fe0527f0b7ef89b00000000000000000000000000000000000000000000000000000000610000527f0000000000000000000000000000000000000000000000000000000000000000610020525f5f6100245f7f000000000000000000000000000000000000000000000000013fbe85edc900007310ec03b714a2660581040c1a0329d88e381ca6035af161200052611fe05173b30cb3b3e03a508db2a0a3e07ba1297b47bb0fb13103612020526040612000f3'
    '0xb30cb3b3e03a508db2a0a3e07ba1297b47bb0fb1':
      code: '0x5f545f555f5ff3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, evidence-2, justification, what, action]
- id: charity-code
  code: '0xb30cb3b3e03a508db2a0a3e07ba1297b47bb0fb1'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: campaigns
  call: '0x10ec03b714a2660581040c1a0329d88e381ca603'
  fn: totalCampaigns()(uint256)
  is: 2
  says: 'two campaigns exist'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x10ec03b714a2660581040c1a0329d88e381ca603']
  is: 110000000000000000
  says: 'the contract holds 0.11 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: last donation and cancelCampaign pay the charity by transfer; push pays 0.2 ETH and coded charity reverts; campaign 0 active, 0.11 ETH held; no function changes the charity."
  claims: "f75d55fd24281d52e1c86993a2916781c2db7dfe43db46b544724e98bc9f0959"
related: []
---

## What happens

EthPledge matches donations: a benefactor pledges ETH, and the donation that completes a campaign sends the charity everything with transfer. If the charity's account has code that can't take the 2,300-gas stipend, that donation and any cancellation revert, and the ETH stays locked.

## Evidence

- [contributeToCampaign](https://etherscan.io/address/0x10ec03b714a2660581040c1a0329d88e381ca603#code) pays the stored charity with transfer inside the last donor's transaction, so a refusal reverts the donation.
- [The contract](https://etherscan.io/address/0x10ec03b714a2660581040c1a0329d88e381ca603#code) holds 0.11 ETH of campaign 0: a 0.1 ETH pledge and a 0.01 ETH donation. A further 0.09 ETH completes it.

## Reviewer notes

### Mechanism

createCampaign stores the benefactor's pledge and the charity (line 72). contributeToCampaign adds a donation and, once the donations times the multiplier reach the pledge, sends the charity both (line 118). cancelCampaign, only for the benefactor, first sends the charity the matched part with transfer and then returns the rest, so it fails as well. No function changes the charity or lets a donor take its ETH back.

At the block: campaign 0 is active; its charity 0xb30cb3b3 (no code) can still be paid by anyone's donation; balance 0.11 ETH. Campaign 1 is finished.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and fails once it has code that writes storage (over 2,300 gas).
- Ruled out: the charity's own path: none; it could complete the campaign with its own ETH, and the same transfer would pay it.
- Ruled out: an owner rescue: the owner can only change the smallest pledge.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
