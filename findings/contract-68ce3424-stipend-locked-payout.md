---
id: contract-68ce3424-stipend-locked-payout
format: 2
title: 'Pool pays its contributors by sends that any one of them triggers'
status: confirmed
severity: INFORMATIONAL
justification: 'Any contributor''s call pays the contributors by unchecked send; a coded one gets nothing and its share is split again.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x68ce34241670071eb18daa687bccd2f285f7b726"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x68ce34241670071eb18daa687bccd2f285f7b726#code
  proxy_of:
  copies: 34
  family: "0xe85e611d780592443654092ef82a15b9961f936247fed7fe253c4848b44b38d2"
  upgradeable: "no"
  admin:
value:
  usd: 1057
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep a contributor''s account free of code that can''t take 2,300 gas until the pool has paid out; a missed share is not kept for it.'
evidence_level: bytecode
checks:
- id: fn-b73c6ce9
  bytecode: '0x68ce34241670071eb18daa687bccd2f285f7b726'
  has: '0x63b73c6ce9'
  says: 'the payout function withdrawEarnings()'
  for: [what, evidence-1, justification]
- id: fn-ca8cfce9
  bytecode: '0x68ce34241670071eb18daa687bccd2f285f7b726'
  has: '0x63ca8cfce9'
  says: 'the contribution function 0xca8cfce9'
  for: [what, notes]
- id: push-plain
  call: '0x6c4ad3393769ad2d8208657ffe4e93f857a02f51'
  data: '0x00000000'
  from: '0x6c4ad3393769ad2d8208657ffe4e93f857a02f51'
  override:
    '0x6c4ad3393769ad2d8208657ffe4e93f857a02f51':
      code: '0x3415600657005b7337df2fe37cbdf79a130950f6a37ee8b6a6055ab731611fe0527fb73c6ce900000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007368ce34241670071eb18daa687bccd2f285f7b7265af161200052611fe0517337df2fe37cbdf79a130950f6a37ee8b6a6055ab73103612020526040612000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009e85e243a952a5'
  says: 'one contributor''s withdrawEarnings pays another 0.0446 ETH'
  for: [evidence-1, justification, what, action]
- id: push-coded
  call: '0x6c4ad3393769ad2d8208657ffe4e93f857a02f51'
  data: '0x00000000'
  from: '0x6c4ad3393769ad2d8208657ffe4e93f857a02f51'
  override:
    '0x6c4ad3393769ad2d8208657ffe4e93f857a02f51':
      code: '0x3415600657005b7337df2fe37cbdf79a130950f6a37ee8b6a6055ab731611fe0527fb73c6ce900000000000000000000000000000000000000000000000000000000610000526000600061000460007f00000000000000000000000000000000000000000000000000000000000000007368ce34241670071eb18daa687bccd2f285f7b7265af161200052611fe0517337df2fe37cbdf79a130950f6a37ee8b6a6055ab73103612020526040612000f3'
    '0x37df2fe37cbdf79a130950f6a37ee8b6a6055ab7':
      code: '0x60005460005560006000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: 'the same with code at that account that needs more than 2,300 gas: the call still succeeds and nothing reaches it'
  for: [evidence-1, justification, what, action]
- id: payee-code
  code: '0x37df2fe37cbdf79a130950f6a37ee8b6a6055ab7'
  is: empty
  says: 'that account has no code at the block'
  for: [notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x68ce34241670071eb18daa687bccd2f285f7b726']
  is: 705000000000000077
  says: 'the contract holds 0.705 ETH'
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
  note: "tools/verify_card.py, another model, from --prepare: the stipend send at 0x81c skips on failure; push runs pay a plain contributor and pay nothing once coded; its share is split again, nothing kept for it"
  claims: "5a23fe2a75e518c8f5cc92d7649e55b083dcfe20be4596f9aa4e29208043e48a"
- who: "skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block and the header facts match the node: withdrawEarnings() pays contributors by unchecked send; a contributor's call pays another 0.0446 ETH, and with code that needs more than 2,300 gas the call still succeeds and nothing reaches it; the payee has no code at the block; the contract holds 0.705 ETH. The only change is the header copies 1 -> 9 with family 0xe85e611d and the matching Reviewer-notes line and History entry."
  claims: "2116702ab583834c4d13d6a514c71f0c2cdf16179f260008cfe8bd79946ecd45"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The wording is corrected; every check re-ran and passed, and no fact, rating or check changed."
  claims: "dd3ddb9c868c7eb254a6004cbdfb1839205eda5fe084030ce9b6adce86438929"
- who: "skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block and the header facts match the node: withdrawEarnings() pays contributors by unchecked send; a contributor's call pays another 0.0446 ETH, and with code that needs more than 2,300 gas the call still succeeds and nothing reaches it; the payee has no code at the block; the contract holds 0.705 ETH. Main's corrected wording (#4895) is taken and the header copies 9 with family 0xe85e611d and the matching Reviewer-notes and History lines are kept."
  claims: "c72aaf9028cb24deb67595beef59bc7656bc1e31ebbb59166ce93203680ae942"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Since its last accepted check only nothing in its claims but bookkeeping changed (the explorer's reading and its copies list); every fact and check passes on the node at block 26660000."
  claims: "f1ac185a91d26ea4ee193859ce4ea7045e348318c66987c3595e9c0d3285eec3"
related: []
---

## What happens

This pool shares its ETH among its contributors in one call that any of them can make, each with send. If one contributor's account has code that can't take the 2,300-gas stipend, the call goes on without it, and its share stays in the pool to be split among them again.

## Evidence

- [withdrawEarnings](https://etherscan.io/address/0x68ce34241670071eb18daa687bccd2f285f7b726#code) pays the stored contributors with an unchecked send in one call that any contributor can make.
- [The contract](https://etherscan.io/address/0x68ce34241670071eb18daa687bccd2f285f7b726#code) holds 0.705 ETH, which such a call would pay out now.

## Reviewer notes

### Mechanism

0xca8cfce9(shares) stores msg.sender as a contributor. withdrawEarnings() (0xb73c6ce9), for the owner and the contributors, goes through the list and sends its contributors parts of the balance with a CALL that carries the 2,300-gas stipend. The decompiled code does not check the result, and in the simulated call it went on when one refused. So a refusal does not stop the call here, unlike the other contracts of the same ruling; the coded contributor alone loses, and no record of its share is left.

The contributor can make the call itself as long as its account's code takes a 2,300-gas transfer once warm, but any other contributor can make it first.

At the block: balance 0.705 ETH, 12 contributors by the transaction list. The simulated payee is 0x37df2fe3 (no code).

### Checks

- Header facts: this address alone, at block 26,660,000; 9 addresses run this code.
- Source: none verified. Read from the runtime code and its decompilation; function names that aren't in the code itself come from public signature lists.
- Executed as a read-only call at the block, with a stand-in for the sender: the push pays the account while it has no code, and pays nothing once it has code that writes storage (over 2,300 gas).
- Ruled out: a claim that pays the contributor its own share alone: none in the code.

- Copies (#4478): 9 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 1, was the card's own address.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4338: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold 0.1 to 1 ETH.
- 2026-12-22: #4460: confirmed by a second reader: the payout path and its guards read again, every check re-run on the node at the block.
- 2026-12-22: copies 1 -> 9, the in-use accounts, with their list (#4478, skylenet:T-01a29927-80e9-73f3-b219-9289c9a0691b).
- 2026-12-23: wording corrected.
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
