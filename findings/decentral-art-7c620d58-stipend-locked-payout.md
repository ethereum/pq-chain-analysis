---
id: decentral-art-7c620d58-stipend-locked-payout
format: 2
title: 'A coded winner reverts a token sale''s draw and loses its chance at the prize'
status: confirmed
severity: INFORMATIONAL
justification: 'The draw pays winners by transfer inside the last purchase; a coded winner reverts it, and the next block redraws.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2"
  name: "DECENTRAL_ART"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 484
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: 'Keep a buyer''s account free of code that can''t take 2,300 gas until its phase is drawn, or it can''t win a prize.'
evidence_level: source
checks:
- id: record
  source: '0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2'
  file: DECENTRAL_ART.sol
  line: 1080
  has: 'phases[actualPhase].buyers.push(msg.sender);'
  says: 'the payee is stored when it pays in'
  for: [what, evidence-1, whose]
- id: push
  source: '0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2'
  file: DECENTRAL_ART.sol
  line: 964
  has: 'payable(winners[i]).transfer(phases[actualPhase].prize);'
  says: 'the payout is a transfer, which reverts on failure'
  for: [what, evidence-1, justification, action]
- id: info
  call: '0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2'
  fn: info()(uint256,uint256,uint256,uint256)
  is: [7, 33, 261003199999999800, 322688450000000000]
  says: 'phase 7, 33 tokens sold'
  for: [evidence-2, notes]
- id: left
  storage: '0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2'
  slot: '0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2d9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000015'
  says: 'phase 7 has 21 tokens left'
  for: [evidence-2, notes]
- id: prize
  storage: '0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2'
  slot: '0xc65a7bb8d6351c1cf70c95a316cc6a92839c986682d98bc35f958f4883f9d2dc'
  is: '0x00000000000000000000000000000000000000000000000016744a6d6e950000'
  says: 'its prize is 1.618 ETH'
  for: [evidence-2, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2']
  is: 322688450000000000
  says: 'the contract holds 0.3227 ETH'
  for: [evidence-2, whose, notes]
- id: random
  source: '0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2'
  file: DECENTRAL_ART.sol
  line: 912
  has: 'block.difficulty, block.timestamp, salt, nonce'
  says: 'the draw hashes the block''s data, so it changes from block to block'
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
  note: "tools/verify_card.py, another model, from --prepare: drawLots pays by transfer (964) and redraws from block data (912), so a coded winner reverts one block's purchase; liveness, per the 07:08 ruling"
  claims: "87efa29e7cd4f3c4cf291464953c96a9a71a4b9343ee469bda50d782f66fbb26"
related: []
---

## What happens

This token sale runs in phases; the purchase that sells a phase's last token draws winners from the block's data and pays them with transfer. If a drawn winner's account has code that can't take the 2,300-gas stipend, that purchase reverts and the next redraws. The coded buyer loses only its chance.

## Evidence

- [buyTokens](https://etherscan.io/address/0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2#code) runs the draw when a phase is sold out and pays the drawn buyers with transfer, so one refusal reverts the purchase.
- [The contract](https://etherscan.io/address/0x7c620d582a6eae9635e4ca4b9a2b1339f20ee1f2#code) holds 0.3227 ETH. Phase 7 is open, with one prize of 1.618 ETH and 21 tokens left at 0.1618 ETH each.

## Reviewer notes

### Mechanism

buyTokens stores msg.sender among the phase's buyers (line 1080). When it sells the last token it calls drawLots, which anyone could also call, picks each winner from the block's data and pays the prize (line 964). A refusal reverts the purchase. The next attempt, in another block, draws again and may pick another buyer; with several winners, as in later phases, a coded winner reverts the others' prizes in that block too. Nothing is held for a winner the next block redraws, so the coded buyer loses only its chance (the lead on #4460, 2026-12-22 07:08). drawHodlers, only for the owner, pays up to 100 holders in one call the same way. The payee can still send the payout itself as long as its account's code takes a 2,300-gas transfer once warm; code that refuses it even warm, such as a receive that writes storage, fails whoever sends it (the lead on #4338, 2026-12-22 04:48: this does not take the contract out).

At the block: 33 tokens sold, phase 7 open with no token sold, balance 0.3227 ETH. Dormant: 21 purchases bring the next draw. The last prize, 0.786 ETH, was paid in block 20,684,314.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Not executed: replaying a draw picks other winners, because it uses the block's data. The payout was read in the source.
- Ruled out: an owner rescue: none for the prizes.


### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: impact funds-locked to liveness, by the lead's ruling of 07:08: a reverted draw is drawn again in another block; confirmed by a second reader.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; no refused account is established at 26,699,774.
