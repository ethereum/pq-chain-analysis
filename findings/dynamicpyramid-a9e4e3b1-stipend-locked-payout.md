---
id: dynamicpyramid-a9e4e3b1-stipend-locked-payout
format: 2
title: 'DynamicPyramid pays queued participants only by sends a later entrant triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'A later entry pays the queue by unchecked send; a coded participant is passed over and its payout stays, with no exit.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa9e4e3b1da2462752aea980698c335e70e9ab26c"
  name: "DynamicPyramid"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa9e4e3b1da2462752aea980698c335e70e9ab26c#code
  proxy_of:
  copies: 5
  family: "0x6291d69f86f62322716234e4ab2d3449eca5bf0c3a31d6b69e332c708d5e6940"
  upgradeable: "no"
  admin:
value:
  usd: 55447
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a queued participant''s account free of code that can''t take 2,300 gas until it is paid; the owner can only take fees.'
evidence_level: source
checks:
- id: queue
  source: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  file: DynamicPyramid.sol
  line: 49
  has: 'participants.push(Participant(msg.sender, (msg.value * pyramidMultiplier) / 100));'
  says: 'each entry queues its sender with a payout'
  for: [what, evidence-1, whose]
- id: loop
  source: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  file: DynamicPyramid.sol
  line: 60
  has: 'while (balance > participants[payoutOrder].payout) {'
  says: 'a later entry pays queued participants while the pool covers them'
  for: [what, evidence-1]
- id: push
  source: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  file: DynamicPyramid.sol
  line: 62
  has: 'participants[payoutOrder].etherAddress.send(payoutToSend);'
  says: 'the payout is a send whose result is not checked'
  for: [what, evidence-1, justification, action]
- id: advance
  source: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  file: DynamicPyramid.sol
  lines: [64, 65]
  has: 'balance -= participants[payoutOrder].payout;'
  says: 'the pool and the queue move on either way'
  for: [what, justification]
- id: fees
  source: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  file: DynamicPyramid.sol
  lines: [70, 75]
  has: 'function collectAllFees() onlyowner {'
  says: 'the owner can take only collectedFees'
  for: [action, notes]
- id: pool
  storage: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000e42c384174932ded'
  says: 'the pool for queued payouts is 16.44 ETH'
  for: [evidence-2, notes, whose]
- id: fees-held
  storage: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  slot: '0x1'
  is: '0x000000000000000000000000000000000000000000000000008579f397434cd0'
  says: 'the creator''s uncollected fees are 0.03757 ETH'
  for: [whose, notes]
- id: order
  storage: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000088'
  says: 'payoutOrder is 136'
  for: [evidence-2, notes]
- id: count
  storage: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000140'
  says: '320 participants have entered'
  for: [notes]
- id: head
  storage: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  slot: '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0e4f'
  is: '0x0000000000000000000000001e2c1dfaa5beda103a3bf4b7b868cc5f5e29f69d'
  says: 'participant 136, next in line, is 0x1e2c1dfa'
  for: [evidence-2, notes]
- id: head-payout
  storage: '0xa9e4e3b1da2462752aea980698c335e70e9ab26c'
  slot: '0xf652222313e28459528d920b65115c16c04f3efc82aaedc97be59f3f377c0e50'
  is: '0x000000000000000000000000000000000000000000000007518058bd45bc0000'
  says: 'participant 136 is owed 135 ETH'
  for: [evidence-2, notes]
- id: head-code
  code: '0x1e2c1dfaa5beda103a3bf4b7b868cc5f5e29f69d'
  is: empty
  says: 'that participant''s account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xa9e4e3b1da2462752aea980698c335e70e9ab26c']
  is: 36979148452426971840
  says: 'the contract holds 36.97914845242697184 ETH'
  for: [evidence-2, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: addPayout pays the queue by unchecked send in a later entrant's transaction; no withdraw; head 0x1e2c1dfa no code; 36.98 ETH held, whose mixed (0.038 ETH creator fees)."
  claims: "a64fa2ac988176ccc2efe68603528eec5c99831d30022585970af47c0eb33abd"
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies set to the in-use list (4 accounts on this code holding ETH or called in the 90 days to block 26,660,000); the other claims are unchanged and all checks pass."
  claims: "407ee499435b98c446b16e81982e37003cb3eb79b1b31674e3ae05a402298543"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "caf796adea2dd544b4e938823b19325e37bc989a2dec2120c5f073255be28972"
related: []
---

## What happens

DynamicPyramid is a 2016 pyramid: each entry of 1 ETH or more queues its sender for a multiple back, and later entries pay the queue in order with send. A participant whose account has code that can't take the 2,300-gas stipend is passed over and its payout stays in the contract.

## Evidence

- [The fallback](https://etherscan.io/address/0xa9e4e3b1da2462752aea980698c335e70e9ab26c#code) queues each entrant and pays earlier ones with an unchecked send in the later entrant's transaction, moving on either way.
- [The contract](https://etherscan.io/address/0xa9e4e3b1da2462752aea980698c335e70e9ab26c#code) holds 36.98 ETH; its pool is 16.44 ETH and the next participant in line is owed 135 ETH, so about 119 ETH of entries must come first.

## Reviewer notes

### Mechanism

The fallback calls init (lines 27-44), which for 1 ETH or more calls addPayout (lines 47-67): it queues msg.sender with a payout of msg.value times the multiplier (line 49), adds the entry less the fee to balance, then while balance exceeds the head's payout sends it (line 62) with no check of the result, reduces balance and advances payoutOrder (lines 64-65). A send to an account whose code needs more than 2,300 gas fails, the entrant's transaction succeeds, the participant is passed over for good, and the ETH stays outside balance and collectedFees. The owner's functions (lines 70-110) take only collectedFees or change parameters. At the block: pool 16.44 ETH, payoutOrder 136 of 320 participants, the head 0x1e2c1dfa (no code) owed 135 ETH; collectedFees is 0.03757 ETH, the creator's (collectAllFees, line 70), and the balance holds about 20.5 ETH more than the pool and fees, which nothing can move; whose is mixed.

### Checks

- Header facts: this address alone, at block 26,660,000; 4 addresses run this code.
- Ruled out: the participant's own path: there is no withdraw; it can only enter again.
- Ruled out: an owner rescue: collectAllFees, collectFeesInEther and collectPercentOfFees pay only collectedFees to the creator.
- Copies (#4356): 4 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH.
- 2026-12-22: copies 1 -> 4, the in-use accounts, with their list (#4356, skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43).
- 2026-12-24: #5097: at 26,690,000, 128 accounts are owed or hold value; at 26,699,774, 6 have code or an EIP-7702 delegation: 0x2b5bd3537d3bdd3c4e87e40262b1e9ee76bbb570 (contract), 0x138506dc8b869497095e758a4617737515943a8b (contract), 0xf2b5bd9691915636f3f78f26c887451dc86d0551 (contract), 0x604bdd22082d5e3a90c29a69f49b86b5e302cab7 (contract), 0xeda69db41594d3e94a51d4e075ef613ef860d1d6 (contract), 0x44365d3364902670b9a750faff5354d6b8fc1661 (contract).
