---
id: bfhprimev1-e0236724-sender-gas-limits
format: 2
title: BFH Prime purchases sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: 1 of 8 recent purchases had 2,069 gas spare, under the 3,100 more its one recovery costs; the sender
  can raise it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  project: double-jump-tokyo
  name: BFHPrimeV1
  code: verified
  code_url: https://etherscan.io/address/0xe02367242b348caca4bf39fd1249b212a88adcec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56a5496e1c702c85d3fa599aeee04be96ba7a074'
value:
  usd: 290
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Raise the fixed 60,000 gas limit the purchase front end sends with buyPrimeRight, or have it estimate the
  limit under EIP-8151 rules.
evidence_level: executed
checks:
- id: buy
  source: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  file: BFHPrimeV1.sol
  lines:
  - 277
  - 279
  has: require(validateSig(msg.sender, _hash, _blockNum, msg.value, _signature), "invalid signature");
  says: a purchase needs a valid signature over the buyer, block and price
  for:
  - what
- id: store
  source: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  file: BFHPrimeV1.sol
  line: 280
  has: lastSignedBlock[msg.sender] = _blockNum;
  says: each purchase stores the buyer's signed block
  for:
  - evidence-2
- id: recover
  source: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  file: BFHPrimeV1.sol
  line: 286
  has: address signer = recover(ethSignedMessageHash(encodeData(_from, _hash, _blockNum, _priceWei)), _signature);
  says: validateSig recovers the signer
  for:
  - evidence-3
  - what
- id: match
  source: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  file: BFHPrimeV1.sol
  line: 287
  has: return (signer == validator);
  says: the signer must be the stored validator
  for:
  - evidence-3
  - what
- id: ecr
  source: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  file: BFHPrimeV1.sol
  line: 105
  has: return ecrecover(hash, v, r, s);
  says: the recovery is the plain ecrecover builtin
  for:
  - action
  - evidence-3
  - what
- id: gas-all
  bytecode: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  has: 855afa15
  says: 'the code''s one STATICCALL takes GAS: no fixed gas amount'
  for:
  - evidence-3
  - what
- id: validator
  call: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  fn: validator()(address)
  is: '0xa3833d8bf7f7b7166c07f3309f70459477a1a746'
  says: the stored validator is 0xa3833d8b
  for:
  - what
- id: validator-code
  code: '0xa3833d8bf7f7b7166c07f3309f70459477a1a746'
  is: empty
  says: the validator has no code and is not otherwise touched, so its recovery is cold
  for:
  - what
- id: paused
  call: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  fn: paused()(bool)
  is: false
  says: purchases are not paused at the block
  for:
  - what
- id: buyer-code
  code: '0xcadf27e9346996ee87dbe1f0459b772e543d283d'
  is: empty
  says: the tight purchase's buyer is a plain account whose wallet set the limit
  for:
  - action
- id: first-buy
  call: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  fn: lastSignedBlock(address)(uint256)
  args:
  - '0xcadf27e9346996ee87dbe1f0459b772e543d283d'
  is: 0
  at: 26422371
  says: the buyer had no purchase before 0xf982ca3f
  for:
  - evidence-2
- id: p1
  tx: '0x7442cbe918cf845526feeaa8b520e4fc54108cca3638dd516e25972fccf6a2c0'
  to: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  ok: true
  says: 'purchase from 0x943af184: limit 60,000, least that passes 43,553 (eth_call bisect)'
  for:
  - justification
  - what
- id: p2
  tx: '0xb298d0dc2ab631c59c7e08b57ad6cb74c23d68e7e41f078ac619e137e8a971d0'
  to: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  ok: true
  says: 'purchase from 0xcada38b3: limit 65,895, least that passes 43,553 (eth_call bisect)'
  for:
  - justification
  - what
- id: p3
  tx: '0x4d3845c18a0cc540099db7e00179a97e988e8c3687f100a3b9922bd4ec545c4d'
  to: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  ok: true
  says: 'purchase from 0x3c325dae: limit 60,000, least that passes 43,541 (eth_call bisect)'
  for:
  - justification
  - what
- id: p4
  tx: '0x10c89572d7dc857d69eba86a848c7ebccef1d54847fa1d297db0c60f965d62a3'
  to: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  ok: true
  says: 'purchase from 0x3c325dae: limit 60,000, least that passes 43,533 (eth_call bisect)'
  for:
  - justification
  - what
- id: p5
  tx: '0xf29f6089ab3643a2a1b5f441357f274e647cafd97b5cf364871d67bbbcb462f0'
  to: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  ok: true
  says: 'purchase from 0x943af184: limit 60,000, least that passes 43,553 (eth_call bisect)'
  for:
  - justification
  - what
- id: p6
  tx: '0xa85f39b8e1b6130f99ae97b02237242cea895f15066e7631e65e716f33642e67'
  to: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  ok: true
  says: 'purchase from 0xcada38b3: limit 65,865, least that passes 43,533 (eth_call bisect)'
  for:
  - justification
  - what
- id: p7
  tx: '0x42f2d1cef129bfae4c205fbef3d35de98b15e1d71973c6caaad545e78b286510'
  to: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  ok: true
  says: 'purchase from 0x3c325dae: limit 60,000, least that passes 43,529 (eth_call bisect)'
  for:
  - evidence-2
  - justification
  - what
- id: p8
  tx: '0xf982ca3f6547efd69ff8d0a4e48a7f4e5ab7bcd204c6af57997fc2db4e56d8bf'
  to: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  ok: true
  says: 'purchase from 0xcadf27e9: limit 60,000, least that passes 57,931 (eth_call bisect)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-today
  replay: '0xf982ca3f6547efd69ff8d0a4e48a7f4e5ab7bcd204c6af57997fc2db4e56d8bf'
  run: today
  ok: true
  says: the purchase succeeds as sent today
  for:
  - evidence-1
  - justification
  - what
- id: r-eip
  replay: '0xf982ca3f6547efd69ff8d0a4e48a7f4e5ab7bcd204c6af57997fc2db4e56d8bf'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 60,000 limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more when the recovered address is cold
  for:
  - justification
  - what
- id: team
  source: '0xe02367242b348caca4bf39fd1249b212a88adcec'
  file: BFHPrimeV1.sol
  line: 1
  has: 'Copyright (c) 2018-2020 double jump.tokyo inc.'
  says: the source's copyright line names double jump.tokyo
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e0236724, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the tight limit is a fixed 60,000. Three unrelated buyers, both tx types, used exactly
    60,000 for every purchase whether it needed 43,529 or 57,931; only 0xcada38b3''s wallet estimates. The action
    should read: "Raise the fixed 60,000 gas limit the purchase front end sends with buyPrimeRight, or have it estimate
    the limit under EIP-8151 rules".; evidence-2: every purchase stores a new signed block (line 280), so that is
    not why a first purchase costs more. Say instead: "It was that buyer''s (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: BFHPrimeV1: buyPrimeRight recovers the stored validator (cold, +3,100) with no fixed gas; 1 of 8
    purchases (a buyer''s first, 2026-11-15) had a limit 2,069 above the least that passes (author''s and refuter''s
    bisects) under the front end''s fixed 60,000 limit; the replay runs out of gas under EIP-8151. LOW PQ-18, liveness,
    candidate (no more-gas run). Refuter''s action and evidence-2 fixes applied by the reader; resubmitted ACCEPTED.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-read passes; the card's claims are backed, and the new team check reads the verified source line that names the team."
  claims: "62b08318332571ff400da2441c42cb8c84633fd7c660732dcb3a5a8220063ecd"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: double-jump-tokyo: BFHPrimeV1.sol:1 reads \"Copyright (c) 2018-2020 double jump.tokyo inc.\"; 20 checks and the header facts hold on the node, 3 replays or refs not re-run here"
  claims: "0267cd5f674fdeaa8ebba036455b4aee4e54f1f5d175544aca6f7e0fadfec809"
related: []
---

## What happens

BFHPrimeV1 sells a prime right for ETH when its stored validator signed the purchase, recovered with ecrecover and no fixed gas amount. 1 of 8 purchases found in 90 days, the last on 2026-11-15, had a limit 2,069 above the least that passes, under the 3,100 more the cold validator costs; it fails.

## Evidence

- [The last purchase found](https://etherscan.io/tx/0xf982ca3f6547efd69ff8d0a4e48a7f4e5ab7bcd204c6af57997fc2db4e56d8bf), on 2026-11-15, set a limit 2,069 above the least that passes; replayed under EIP-8151 it runs out of gas.
- It was that buyer's first purchase, which writes its empty lastSignedBlock slot; [a repeat purchase](https://etherscan.io/tx/0x42f2d1cef129bfae4c205fbef3d35de98b15e1d71973c6caaad545e78b286510) with the same limit left 16,471.
- [validateSig](https://etherscan.io/address/0xe02367242b348caca4bf39fd1249b212a88adcec#code) recovers the signer with the plain ecrecover, which gets no fixed gas amount, and requires the stored validator.

## Reviewer notes

### Mechanism

buyPrimeRight (lines 277-282, payable, not paused) checks the block window (isApplicable), then validateSig (284-288): it recovers the prefixed hash of buyer, hash, block and price through ECDSA.recover, which calls the plain ecrecover (line 105; the code's one STATICCALL takes GAS), and requires the result to be validator(), 0xa3833d8b (no code, nonce 0). It then stores lastSignedBlock for the buyer. BuyPrimeRight logs, blocks 25,790,999-26,438,999 (2,000-block eth_getLogs), give 8 purchases from 4 buyers, all plain accounts. Bisecting eth_call at the block before, from the buyer with the same calldata and value: the least that passes equals the gas used for all 8. The seven others used about 43,550 with limits 60,000 or about 65,900 (16,447 to 22,342 spare). 0xf982ca3f (block 26,422,372), the buyer's first purchase (lastSignedBlock was 0), used 57,931 of 60,000: 2,069 spare. The validator is not touched before the recovery, so EIP-8151 adds 3,100; the study's replay of 0xf982ca3f succeeds today and runs out of gas under EIP-8151.

### Checks

- Team: line 1 of BFHPrimeV1.sol in the verified source reads "Copyright (c) 2018-2020 double jump.tokyo inc.".
- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: ecrecover is Solidity's builtin, given all but 1/64 of the gas left; the sender's limit decides.
- Ruled out: a closed sale: paused() is false at the block, and purchases continue to 2026-11-15.
- Ruled out: other signed steps in 0xf982ca3f: it calls only this contract, whose one recovery is the validator's.
- Ruled out: the validator's migration notice is the separate card bfhprimev1-e0236724-rotate-signer-before-migrating; not folded here.
- Ruled out: whose: the 0.16 ETH held is purchase payments that withdrawEther sends to an operator; as on the rotate card, whose is left unset.

### Questions

- The dossier lists no eip8151_more_gas run for 0xf982ca3f, so that a higher limit lets the purchase pass rests on the code giving the recovery all but 1/64 of the remaining gas, and gives no figure for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
