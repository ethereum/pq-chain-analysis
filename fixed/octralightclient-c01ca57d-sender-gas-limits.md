---
id: octralightclient-c01ca57d-sender-gas-limits
format: 2
title: Header submissions with tight gas limits fail once recovery costs more
status: candidate
severity: LOW
justification: A real header submission runs out of gas under EIP-8151; its sender can fix that by raising the gas
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  name: OctraLightClient
  label: 'Octra: Light Client'
  code: verified
  code_url: https://etherscan.io/address/0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 552
impact: liveness
action: Re-estimate the gas limit for submitHeader under EIP-8151 and leave a margin above it.
evidence_level: executed
checks:
- id: src-recover
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  line: 138
  has: address signer = ecrecover(headerId, v, r, s);
  says: each signature is recovered with the builtin ecrecover, which forwards all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: src-isval
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  line: 140
  has: if (!isValidator[signer]) revert UnknownSigner();
  says: the recovered address must be a stored validator
  for:
  - evidence-1
  - what
- id: src-quorum
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  line: 146
  has: if (valid < QUORUM) revert QuorumNotReached();
  says: the header is stored only with QUORUM valid signatures
  for:
  - what
- id: quorum
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: QUORUM()(uint256)
  is: 1
  says: one signature is needed
  for:
  - what
- id: count
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: validatorCount()(uint256)
  is: 1
  says: there is one validator
  for:
  - what
- id: val0
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: validators(uint256)(address)
  args:
  - 0
  is: '0x33f61fd783a92f04352eed64c43219ef1e327a51'
  says: the validator is the address recovered in real transactions
  for:
  - what
- id: paused
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: paused()(bool)
  is: false
  says: header submission is not paused
  for:
  - notes
- id: signer-code
  code: '0x33f61fd783a92f04352eed64c43219ef1e327a51'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: the validator holds an EIP-7702 delegation, which still recovers under EIP-8151
  for:
  - notes
- id: sender-eoa
  code: '0xa3fa453e18018456620ab7a55cc811e2a40ed228'
  is: empty
  says: the header submitter is an account without code that sets its own gas limit
  for:
  - action
- id: tx
  tx: '0x8eafce8220c7bb8c05dd667e5646999246576d451506bbd82bdd4b52974cf013'
  to: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  ok: true
  says: the header submission called this contract and succeeded
  for:
  - evidence-2
  - justification
  - what
- id: replay-today
  replay: '0x8eafce8220c7bb8c05dd667e5646999246576d451506bbd82bdd4b52974cf013'
  run: today
  ok: true
  says: the replay succeeds under today's rules
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0x8eafce8220c7bb8c05dd667e5646999246576d451506bbd82bdd4b52974cf013'
  run: eip8151
  ok: false
  says: the same transaction fails under EIP-8151 with its sender's gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c01ca57d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: OctraLightClient submitHeader: a real call''s sender left too little gas and the EIP-8151 replay
    runs out at that limit; the recovery forwards all gas: LOW under PQ-18. Stays a candidate: no more-gas replay.
    Refuter agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitHeader recovers via builtin ecrecover (line 138); tx 0x8eafce82 had gas limit 140,834 vs 139,697 used, 1,137 headroom below the 3,100 added for a cold recovered validator"
  claims: "34fd36b2c692b73183f64ce1fff8c2bdec6b6d0c9a3c68646ec7dd1a2fc20c75"
related: []
---

## What happens

This light client stores a bridge header when enough validators sign it with ECDSA; at the block it has one validator and needs one signature. A real header submission that succeeds today runs out of gas under EIP-8151, where each recovery costs more.

## Evidence

- [submitHeader](https://etherscan.io/address/0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d#code) recovers each signature with ecrecover and requires a stored validator.
- [This header submission](https://etherscan.io/tx/0x8eafce8220c7bb8c05dd667e5646999246576d451506bbd82bdd4b52974cf013) succeeds today and runs out of gas when replayed under EIP-8151.

## Reviewer notes

### Mechanism

submitHeader (lines 111-158) checks the header fields, hashes the header, then for each 65-byte signature calls ecrecover (line 138) through Solidity's builtin, which forwards all remaining gas, requires the recovered address to be a stored validator (line 140) and in ascending order, and requires at least QUORUM valid signatures (line 146). At the block QUORUM is 1, validatorCount is 1 and the validator is 0x33f6...7a51, an account with an EIP-7702 delegation, which still recovers under EIP-8151. The replayed transaction (block 26,410,911) is a direct call from an account without code to submitHeader with one signature; it used 139,697 gas today and runs out of gas under EIP-8151; the same happens with the signer delegated. The contract is not paused at the block. No gas amount is fixed in this code; the sender sets the limit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the call is Solidity's ecrecover, which forwards all gas (line 138); no constant below 6,100 applies.
- Ruled out: another signed step in the replayed transaction: it is a direct call to submitHeader from an account without code, with one signature, so only this contract's recovery is involved.
- Ruled out: pause: paused() is false at the block, so header submission is live.
- Ruled out: a separate migration notice: the validator set is fixed at construction (lines 82-91) with no setter, so a validator that moves to real code stops counting (replay with signer code reverts); that is a different issue for the reader to link, not folded here.

### Questions

- The dossier has no replay of run eip8151_more_gas for 0x8eafce82...f013; that more gas lets it succeed rests on ecrecover forwarding all gas, and the extra gas it needs is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
