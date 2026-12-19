---
id: lithium-cc4c47cf-sender-gas-limits
format: 2
title: Lithium channel updates sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Real calls fail at their senders' gas limits once recovery costs more; a higher limit is a simple
  fix.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  name: Lithium
  project: hydranet
  code: verified
  code_url: https://etherscan.io/address/0xcc4c47cf0175aa8108e78679c2586a0a6abb242a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 12358
  whose: users
  basis: held
activity:
  txs_90d: 1013
impact: liveness
action: Re-estimate gas limits for updateChannel calls under EIP-8151 instead of reusing today's tight estimates.
evidence_level: executed
checks:
- id: entry
  source: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  file: src/Lithium.sol
  line: 45
  has: function updateChannel(ChannelConfig calldata channelConfig, SignedAssetState[] calldata assetStates)
  says: updateChannel, the function both transactions called
  for:
  - action
  - evidence-1
  - what
- id: loop
  source: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  file: src/libraries/LithiumUpdater.sol
  line: 104
  has: LithiumVerification.verifyAssetChannelStateSignaturesCalldata(channelConfig, signedAssetState);
  says: each asset state in an update goes through the two-signature check
  for:
  - evidence-1
  - what
- id: verify
  source: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  file: src/libraries/LithiumVerification.sol
  lines:
  - 95
  - 100
  has: if (ECDSA.recover(ethSignedHash, signedAssetState.bobSignature) != bob) {
  says: Alice's and Bob's signatures are each recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  has: 606082015282805260015afa
  says: the recovery is a STATICCALL to address 1 with no fixed gas amount
  for:
  - action
  - evidence-1
  - justification
- id: sender
  source: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  file: src/libraries/LithiumUpdater.sol
  line: 95
  has: if (msg.sender != channelConfig.alice && msg.sender != channelConfig.bob) revert InvalidSender();
  says: only a channel party can send updateChannel
  for:
  - what
  - whose
- id: txa
  tx: '0x9278bf51b908461e2d432b6d0bf2550517f0d0cc437eed3feb4190c9dc9026ea'
  to: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  ok: true
  says: a channel party's updateChannel call to Lithium succeeded
  for:
  - evidence-2
  - what
- id: ra-today
  replay: '0x9278bf51b908461e2d432b6d0bf2550517f0d0cc437eed3feb4190c9dc9026ea'
  run: today
  ok: true
  says: it passes as sent on the fork engine
  for:
  - evidence-2
  - what
- id: ra-8151
  replay: '0x9278bf51b908461e2d432b6d0bf2550517f0d0cc437eed3feb4190c9dc9026ea'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its sender's limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: txb
  tx: '0x5c9d200171ba634ec878f8481a311a42b452742aba30ec3de9f48b761fc52e9b'
  to: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  ok: true
  says: another channel party's updateChannel call to Lithium succeeded
  for:
  - evidence-3
  - what
- id: rb-today
  replay: '0x5c9d200171ba634ec878f8481a311a42b452742aba30ec3de9f48b761fc52e9b'
  run: today
  ok: true
  says: it passes as sent on the fork engine
  for:
  - evidence-3
  - what
- id: rb-8151
  replay: '0x5c9d200171ba634ec878f8481a311a42b452742aba30ec3de9f48b761fc52e9b'
  run: eip8151
  ok: false
  says: under EIP-8151 it reverts at its sender's limit
  for:
  - action
  - evidence-3
  - justification
  - what
- id: sa
  code: '0x53f1067c4d85000f24d8019b8d676fbf7f321ca3'
  is: empty
  says: the first sender, 0x53f1...1ca3, has no code
  for:
  - what
- id: sb
  code: '0x33564e0d852993e84d3b2f98cdb4b69afa0a1246'
  is: empty
  says: the second sender, 0x3356...1246, has no code
  for:
  - what
- id: pays
  source: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  file: src/libraries/LithiumSettler.sol
  lines:
  - 537
  - 558
  has: LithiumTransfer.payoutOrEscrow(store, bob, assetVariant, assetAddress, tokenNumberId, bobAmount);
  says: channel balances are paid out to the two parties
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  is: '5399669415695511697'
  says: Lithium holds 5.40 ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  is: '2614667788'
  says: Lithium holds 2,614.67 USDC
  for:
  - notes
- id: author
  source: '0xcc4c47cf0175aa8108e78679c2586a0a6abb242a'
  file: src/Lithium.sol
  line: 30
  has: /// @author Hydranet
  says: the verified source names Hydranet as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cc4c47cf, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Lithium (Hydranet) updateChannel recovers both parties'' signatures with OpenZeppelin ECDSA, no fixed
    gas; the sending party is warm (+200), the counterparty cold (+3,100). Txs 0x9278bf51 (803 spare) and 0x5c9d2001
    (489 spare; author''s and refuter''s eth_call bisects) fail in the EIP-8151 replays; channel parties set their
    limits. LOW PQ-18, liveness, users, candidate (no more-gas run). Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team hydranet rests on `author`: src/Lithium.sol lines 30-30: /// @author Hydranet"
  claims: "5014a401d9697a0e22853cc886232236ffa0b687be6a2890dc89d4064b15c1d4"
related: []
---

## What happens

Lithium, a payment channel contract, checks both parties' ECDSA signatures on every state sent to updateChannel. Two real updateChannel calls by channel parties had gas limits so tight that, replayed under EIP-8151, they fail.

## Evidence

- [updateChannel](https://etherscan.io/address/0xcc4c47cf0175aa8108e78679c2586a0a6abb242a#code) recovers Alice's and Bob's signatures with ECDSA for each asset state, fixing no gas amount for the recovery.
- [This call](https://etherscan.io/tx/0x9278bf51b908461e2d432b6d0bf2550517f0d0cc437eed3feb4190c9dc9026ea) succeeded; replayed under EIP-8151 it runs out of gas at its sender's limit.
- [This call](https://etherscan.io/tx/0x5c9d200171ba634ec878f8481a311a42b452742aba30ec3de9f48b761fc52e9b) succeeded; replayed under EIP-8151 it reverts at its sender's limit.

## Reviewer notes

### Mechanism

updateChannel (Lithium.sol line 45) may be sent only by a channel party (LithiumUpdater line 95) and, for each asset state, recovers Alice's and Bob's signatures with OpenZeppelin ECDSA (LithiumVerification lines 95-100); the recovery is a STATICCALL to address 1 with no fixed gas amount, so no gas amount is fixed in the code. Transaction 0x9278bf51... (block 26,409,235) from 0x53f1067c4d85000f24d8019b8d676fbf7f321ca3, no code, had gas limit 56,381 and used 55,578; 0x5c9d2001... (block 26,401,193) from 0x33564e0d852993e84d3b2f98cdb4b69afa0a1246, no code, had gas limit 105,304 and used 99,808 after refunds. Not re-runnable: bisecting eth_call at the block before each, the smallest limit that passes today is 55,578 for 0x9278bf51... (803 below its limit) and 104,815 for 0x5c9d2001... (489 below its limit). Under EIP-8151 each asset state's two recoveries cost about 3,300 more (3,100 for the cold party, 200 for the sender, which is warm), above both margins; the replays fail at the senders' limits. No replay with more gas exists, so that more gas alone fixes them rests on the code fixing no gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed-gas-recovery: the recovery and the code around it forward all but 1/64 of the remaining gas.
- Ruled out: signer with code: both senders have no code, and the replays fail with the parties' accounts unchanged (EIP-8151 alone).
- Ruled out: consistency: lithium-cc4c47cf-signature-rechecked (CRITICAL) covers a party moving its account to real code to void co-signed states; it names these two replays as this row's, not its own. Different issue, same signature check.
- Ruled out: copies: the dossier lists no other address with this code.

### Questions

- No eip8151_more_gas replay exists for 0x9278bf51b908461e2d432b6d0bf2550517f0d0cc437eed3feb4190c9dc9026ea or 0x5c9d200171ba634ec878f8481a311a42b452742aba30ec3de9f48b761fc52e9b; can the reader run one to confirm that more gas alone makes them pass under EIP-8151?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
