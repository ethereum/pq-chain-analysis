---
id: bonusroll-06c2eec9-fixed-gas-recovery
format: 2
title: Bonus roll game can never settle a roll once EIP-8151 is live
status: confirmed
severity: CRITICAL
justification: The random-number proof check gives signature recovery a fixed 3,000 gas, and the code cannot change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  name: BONUSROLL
  code: verified
  code_url: https://etherscan.io/address/0x06c2eec9ce3188301757531aee971fdbb9a7f0b1#code
  copies: 2
  family: ed3fae7663c765ee37ed68310ace6d65
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Stop offering rolls in this game before EIP-8151 activates; its code cannot be changed.
evidence_level: source
checks:
- id: fixed-gas
  bytecode: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  has: 6001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - justification
  - what
- id: fixed-gas-src
  source: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  file: BONUSROLL.sol
  line: 1137
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the recovery 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: roll
  source: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  file: BONUSROLL.sol
  lines:
  - 1391
  - 1401
  has: getRandom();
  says: roll queues the player and asks for a random number
  for:
  - what
- id: callback
  source: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  file: BONUSROLL.sol
  lines:
  - 1408
  - 1410
  has: oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0
  says: the roll settles only when the proof verifies
  for:
  - what
- id: stop
  source: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  file: BONUSROLL.sol
  line: 1418
  has: LedgerFailed("Stopping");
  says: after repeated proof failures the callback stops
  for:
  - evidence-1
  - what
- id: payout
  source: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  file: BONUSROLL.sol
  line: 1442
  has: tempPlayer.transfer((address(this).balance).div(2));
  says: a winning roll pays half the balance
  for:
  - what
- id: no-proxy
  storage: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the address is not an EIP-1967 proxy
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: oracle-a-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: oracle sender count at block 12,000,000
  for:
  - what
- id: oracle-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oracle-b-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: second oracle sender at block 13,000,000
  for:
  - what
- id: oracle-b-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: second oracle sender by January 2022
  for:
  - what
- id: oracle-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: whose
  source: '0x06c2eec9ce3188301757531aee971fdbb9a7f0b1'
  file: BONUSROLL.sol
  lines:
  - 1446
  - 1447
  has: msg.sender.transfer(address(this).balance);
  says: takeAll lets the owner withdraw the whole ETH balance, so the pot is the operator's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-06c2eec9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: BONUSROLL (verified): each roll''s Oraclize proof check gives ecrecover a constant 3,000 gas
    and the code cannot change; forceRoll only asks the oracle again and no owner setting settles without the proof:
    re-rated from MEDIUM to CRITICAL PQ-14. A failed proof is retried twice, then the roll stops; the player''s
    BNS tokens already went to the owner. Holds 0 ETH; the oracle has sent nothing since January 2022. The refuter
    agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover uses call(3000,1,...) (BONUSROLL.sol:1137, bytecode present); __callback settles only on proof success, else stops; no proxy or upgrade"
  claims: "ea12cbfb80ebe005aa8e6353dc320cb8b342fea96e20e9dc2ff9c1790e0a5719"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=operator holds: takeAll lets the owner withdraw the whole ETH balance, so the pot is the operator's, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "0702ae761a05af14da4d2c30afa25b1863d90d068706e8bc1c9d580079b0acae"
related: []
---

## What happens

A roll pays half the ETH to the player when a proof-checked Oraclize random number wins. The proof check gives signature recovery a fixed 3,000 gas, so after EIP-8151 every proof fails and no roll settles. It holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [proof check](https://etherscan.io/address/0x06c2eec9ce3188301757531aee971fdbb9a7f0b1#code) calls the recovery with a constant 3,000 gas; a failed proof only emits LedgerFailed and asks again.

## Reviewer notes

### Mechanism

roll (line 1391) takes the player's tokens and asks Oraclize for a random number with a Ledger proof. __callback (line 1408) runs oraclize_randomDS_proofVerify__returnCode, which verifies the proof's signatures through safer_ecrecover; that calls precompile 0x01 with call(3000, 1, ...) (line 1137; bytecode 610bb8f1). Under EIP-8151 recovery costs more than 3,000 gas, the call fails, the proof fails, and the callback re-requests up to three times, then emits LedgerFailed("Stopping"). startRaffle (payout, line 1442) is never reached. forceRoll (owner) only re-requests the same proof. Not a proxy, no upgrade function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an owner path that settles a roll without the proof: forceRoll (line 1493) only calls getRandom again; takeAll (line 1446) lets the owner, a live account (nonce 501, no code), withdraw the ETH, which is 0 at the block.
- Ruled out: a way to change the gas or the verifier: the 3,000 is a constant in the code and the contract has no proxy slot or upgrade function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to operator and backed by the owner's takeAll of the whole balance (task #2225).
