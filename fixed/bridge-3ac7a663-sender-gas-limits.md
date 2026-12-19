---
id: bridge-3ac7a663-sender-gas-limits
format: 2
title: Bridge payouts sent with tight gas limits can run out of gas under EIP-8151
status: candidate
severity: LOW
justification: 'A sender''s limit: 1,045 gas left, less than the 3,100 EIP-8151 adds to a cold recovery; a new estimate
  fixes it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ac7a6635d99f376c3c05442f7eef62d349c3a55'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x3ac7a6635d99f376c3c05442f7eef62d349c3a55#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 804
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell whoever sends unlock transactions (0x343a…db074) to re-estimate their gas limits once EIP-8151 is active.
evidence_level: source
checks:
- id: unlock-src
  source: '0x3ac7a6635d99f376c3c05442f7eef62d349c3a55'
  file: project:/contracts/Bridge.sol
  line: 161
  has: IValidator(validator).createUnlock(
  says: unlock hands the signature to the validator the bridge stores, as a plain external call
  for:
  - evidence-1
  - what
- id: payout-src
  source: '0x3ac7a6635d99f376c3c05442f7eef62d349c3a55'
  file: project:/contracts/Bridge.sol
  lines:
  - 178
  - 187
  has: WrappedToken(tokenAddress).mint(recipient, amountWithTokenPrecision);
  says: after that check the bridge mints the amount to the recipient, or sends ETH or a token
  for:
  - evidence-1
  - what
  - whose
- id: lock-src
  source: '0x3ac7a6635d99f376c3c05442f7eef62d349c3a55'
  file: project:/contracts/Bridge.sol
  lines:
  - 109
  - 113
  has: msg.sender, address(this), amountToLock
  says: the tokens the bridge holds are pulled from users' locks
  for:
  - whose
- id: user-deposit
  source: '0x3ac7a6635d99f376c3c05442f7eef62d349c3a55'
  file: project:/contracts/Bridge.sol
  line: 108
  has: transfer tokens from user to contract
  says: the code says the tokens moved in are the user's, held until a payout
  for:
  - whose
- id: active-slot
  storage: '0x3ac7a6635d99f376c3c05442f7eef62d349c3a55'
  slot: '0x3'
  is: '0x0000000000000000000000f787128e3eb8161174944117b9fe1204a22097fb01'
  says: the bridge is active (low byte 1) and stores validator 0xf787...97fb
  for:
  - evidence-1
  - what
- id: oracle-slot
  storage: '0xf787128e3eb8161174944117b9fe1204a22097fb'
  slot: '0x3'
  is: '0x000000000000000045544800ccb4bdffafe90a90e1a06a3307b59394d5ddaefb'
  says: the validator's stored oracle is 0xccb4...aefb; the same slot holds chain id 0x45544800
  for:
  - evidence-2
  - justification
  - what
- id: recover-src
  source: '0xf787128e3eb8161174944117b9fe1204a22097fb'
  file: project:/contracts/Validator.sol
  line: 118
  has: return ecrecover(message, v, r, s);
  says: exactly one signature is recovered with ecrecover, given all remaining gas
  for:
  - evidence-2
  - what
- id: oracle-check
  source: '0xf787128e3eb8161174944117b9fe1204a22097fb'
  file: project:/contracts/Validator.sol
  line: 88
  has: 'require(recoverSigner(prefixed(hash), signature) == oracle, "Validator: invalid signature");'
  says: the recovered address must equal the stored oracle
  for:
  - evidence-2
  - what
- id: tx
  tx: '0xd3d3222dd22f603fe2714f975bbe53a5d6e34e95e3922fd58ac136e1cd36eed7'
  to: '0x3ac7a6635d99f376c3c05442f7eef62d349c3a55'
  ok: true
  says: 'the transfer reached this bridge and succeeded: limit 117,390, gasUsed 116,345'
  for:
  - evidence-3
  - justification
  - what
- id: same-call
  call: '0x3ac7a6635d99f376c3c05442f7eef62d349c3a55'
  data: '0x14b824e0000000000000000000000000000000000322ca368b9b5487bf718cd0d9996800000000000000000000000000343a1450087f1e3536f3f7efa1019ef6897db074000000000000000000000000000000000000000000000000000000010c388d0057415645000000000000000000000000000000000000000000000000000000005741564500000000000000000000000000000000000000000000000000000000574156450000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000418493383bbd6802a80c8f25d8c408c64426834aab973d8ee87d1664c5e5060e1205c58bc25b28d80247f05f4baf8cb28e1202cfc201268e47ee47dd4fb2d6acba1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x343a1450087f1e3536f3f7efa1019ef6897db074'
  at: 26390798
  is: 0x
  says: the same calldata from the same sender succeeds at the block before the transaction
  for:
  - action
  - evidence-3
  - justification
  - what
- id: oracle-code
  code: '0xccb4bdffafe90a90e1a06a3307b59394d5ddaefb'
  is: empty
  says: the recovered account has no code, so EIP-8151 still returns it
  for:
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0x343a1450087f1e3536f3f7efa1019ef6897db074'
  is: empty
  says: the sender is an account with no code, so it sets the limit itself
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 charges 3,100 gas more for a cold recovery, 6,100 in all
  for:
  - action
  - justification
  - what
- id: received-log
  logs: '0x3ac7a6635d99f376c3c05442f7eef62d349c3a55'
  topic: '0xeeff8dc309b75f785752dd67594b2d8a3a9fd4ff6ecd65fcfe670cee0d851ce4'
  from: 26390799
  to: 26390799
  count: 1
  says: that transaction emitted one Received event from this bridge
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3ac7a663, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: 'agree: questions (first): the failure is measured, not open — the study''s shipped dossier for the Validator
    (review/data/dossiers.jsonl.gz, key sender-gas-limits|0xf787128e…, the row this one was added from) records
    the today run reproducing the receipt (116,345) and the eip8151 run failing with OutOfGasError using all 117,390
    gas; only eip8151_more_gas is missing. The card should say the row''s dossier lists no replay while the study''s
    record has the eip8151 run failing out of gas, instead of ''the fail (the card was edited after this answer)'
- who: reader-63, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: author a-3ac7a663 + refuter r-3ac7a663 agree: 1,045 gas of headroom, 3,100 cold recovery, card corrected
    to say all but 1/64'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the transaction goes to this Bridge, 116,345 of 117,390 is the least limit that passes, and the recovery sits one call deeper in the validator whose oracle has no code, so the 3,100 cold price breaks it and a higher limit fixes it."
  claims: "39f413035d77170943301a5226d6da8f9085566626986df3da4932b55592589c"
related: []
---

## What happens

The bridge mints a wrapped token, or sends ETH or a token, once the validator it stores accepts the signature. A real payout from it used 116,345 of the 117,390 gas its sender set. EIP-8151 adds 3,100 gas to a cold recovery, more than the 1,045 left, so the same payout runs out of gas.

## Evidence

- [unlock](https://etherscan.io/address/0x3ac7a6635d99f376c3c05442f7eef62d349c3a55#code) asks the validator it stores to check the signature, then mints or sends the amount.
- [The validator](https://etherscan.io/address/0xf787128e3eb8161174944117b9fe1204a22097fb#code) recovers one signature and requires its stored oracle, an account with no code.
- [This payout](https://etherscan.io/tx/0xd3d3222dd22f603fe2714f975bbe53a5d6e34e95e3922fd58ac136e1cd36eed7) succeeded at a 117,390 gas limit, using 116,345, 1,045 below it.

## Reviewer notes

### Mechanism

unlock (Bridge.sol lines 154-190) is gated by isActive, calls IValidator(validator).createUnlock at line 161, a plain external call that gives the validator all but 1/64 of the gas left, then mints a wrapped token (line 186) or sends ETH or a token (lines 180, 183) to the recipient. The validator the bridge stores at slot 3 (0xf787128e...; the same slot's low byte is active = 1) recovers exactly one signature with Solidity's ecrecover (Validator.sol line 118) and requires it to equal its stored oracle (line 88), 0xccb4bdffafe90a90e1a06a3307b59394d5ddaefb (validator slot 3, low 20 bytes). Transaction 0xd3d322... (block 26,390,799) from 0x343a14... is that unlock: limit 117,390, gasUsed 116,345. Bisecting eth_call of its calldata from its sender at block 26,390,798 gives a smallest passing limit of 116,345, the receipt's gasUsed, so no refund, 1,045 below the limit the sender set. The recovered account is the oracle: no code, not the sender, nothing earlier in the transaction touches it (empty access list), so EIP-8151 charges the cold price, 3,100 more, at least 2,055 above the limit. The oracle has no code, so EIP-8151 still returns it and only the price changes. No eip8151_more_gas run is in the dossier: that more gas fixes it rests on the code fixing no gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the bridge's call to the validator (161) and the validator's ecrecover (118) get all gas left but 1/64, so the fault is the sender's limit.
- Ruled out: a handled failure: the bridge's call to the validator has no try/catch, so an out-of-gas there reverts the unlock.
- Ruled out: the code check instead of the price: the oracle has no code at the block, so EIP-8151 still returns it and only charges more.
- Ruled out: a path closed for good: the bridge is active at the block (slot 3) and the same calldata succeeds at block 26,390,798.
- Ruled out: another signed step in the transaction: it calls only this bridge, whose only signature check is the validator's one recovery; the token mint checks no signature.
- Ruled out: the row on the validator 0xf787128e...: the transaction does not call the validator itself; the bridge calls it, and the bridge's senders set the limit, so the card is this address's.
- Ruled out: copies: the dossier lists no other address with this code.

### Questions

- Replay 0xd3d3222d... with an eip8151_more_gas run: the row's dossier lists no replay, while the study's record has the eip8151 run failing out of gas, so the limit that would pass is not measured.
- How many unlock transactions were sent to this bridge in the 90 days to the block, and by which senders: the dossier has no activity read for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
