---
id: api3serverv1-709944a4-sender-gas-limits
format: 2
title: API3 price feed updates sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: A real signed update runs out of gas at its sender's limit; the sender fixes it by setting a higher
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x709944a48caf83535e43471680fda4905fb3920a'
  name: Api3ServerV1
  project: api3
  code: verified
  code_url: https://etherscan.io/address/0x709944a48caf83535e43471680fda4905fb3920a#code
  copies: 2
  family: 0fcfb15c3ee0c219fbb9f10fe9eacf7c
value:
  usd: 9
  basis: held
activity:
  txs_90d: 6863
impact: liveness
action: Re-estimate the gas limit of signed beacon updates under EIP-8151's higher recovery price before it activates.
evidence_level: executed
checks:
- id: recover
  source: '0x709944a48caf83535e43471680fda4905fb3920a'
  file: contracts/api3-server-v1/BeaconUpdatesWithSignedData.sol
  lines:
  - 33
  - 39
  has: .recover(signature) == airnode,
  says: the signed beacon update recovers the signer with ECDSA and requires it to be the airnode argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  source: '0x709944a48caf83535e43471680fda4905fb3920a'
  file: contracts/api3-server-v1/Api3ServerV1.sol
  line: 8
  has: API3 uses to serve data feeds
  says: the verified source names API3 as the team that uses this contract
  for:
  - project
  - what
- id: tx
  tx: '0xb1941e160413ed1bda637668527e160e95db3a9e2a512f4b0e53115c2e136b74'
  to: '0x709944a48caf83535e43471680fda4905fb3920a'
  ok: true
  says: the real signed update calls this address directly and succeeded
  for:
  - evidence-2
  - justification
  - what
- id: today
  replay: '0xb1941e160413ed1bda637668527e160e95db3a9e2a512f4b0e53115c2e136b74'
  run: today
  ok: true
  says: replayed with today's rules the update succeeds as it did on chain
  for:
  - evidence-2
  - justification
  - what
- id: fails
  replay: '0xb1941e160413ed1bda637668527e160e95db3a9e2a512f4b0e53115c2e136b74'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with its sender's gas limit the update fails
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
- who: r-709944a4-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: 0x709944a4 is API3''s Api3ServerV1 (verified): a signed Beacon update recovers the Airnode''s ECDSA
    signature with OpenZeppelin ECDSA (all gas forwarded, no fixed amount). Transaction 0xb1941e16… sent straight
    to it with a 37,561 gas limit used 37,197 and fails when replayed under EIP-8151 alone. PQ-18, LOW: the sender
    raises its gas limit. Candidate: no replay with more gas is recorded, so the fix rests on the code forwarding
    all gas. Refuter agrees; no corrections. The Airnode-key migration notice is this address''s rotate-signer row.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: recover and team confirmed in verified source (.recover(signature) == airnode, no fixed gas), tx re-run ok, replays taken as stated; tight sender limit fits PQ-18"
  claims: "514a3d0827d26a68281c3ec4fde09dd40daa3e75cffe2d9624dd2adbccc21ae7"
related: [api3serverv1-709944a4-rotate-signer-before-migrating]
---

## What happens

API3's data feed server updates a price beacon when anyone sends data that the beacon's Airnode signed. A real update sent with a tight gas limit succeeds today and runs out of gas once the signature check costs more.

## Evidence

- [updateBeaconWithSignedData](https://etherscan.io/address/0x709944a48caf83535e43471680fda4905fb3920a#code) recovers the signer with ECDSA and requires it to be the Airnode.
- [This update](https://etherscan.io/tx/0xb1941e160413ed1bda637668527e160e95db3a9e2a512f4b0e53115c2e136b74) succeeds today and runs out of gas when replayed under EIP-8151.

## Reviewer notes

### Mechanism

updateBeaconWithSignedData (BeaconUpdatesWithSignedData.sol, lines 26-47) hashes templateId, timestamp and data, recovers the signer with OpenZeppelin ECDSA.recover (Solidity ecrecover, which forwards all remaining gas) and requires it to equal the airnode argument, then processes the update. Transaction 0xb1941e16... (block 26,416,983) is a direct call from 0xc680bcda... to this address with selector 0x1a0a0b3e, one update and no other signed step; its gas limit was 37,561 and it used 37,197 (364 to spare). Replayed under EIP-8151 it fails with out-of-gas at 37,561; the recovery costs up to 3,100 more. The contract fixes no gas amount, so the sender's limit decides.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the precompile: the recovery is Solidity's ecrecover, which forwards all remaining gas (ECDSA.sol line 152).
- Ruled out: other signed steps in the failing transaction: it is a direct call to this address with one update (selector 0x1a0a0b3e).
- Ruled out: the other replay of the family (0x41c26f66..., a multicall of many updates) succeeds under EIP-8151 alone.
- Ruled out: a migration notice beside this issue: the eip8151_signer_code run of the same transaction reverts when the Airnode signer takes real code; a beacon's id is derived from its Airnode address, so that is a separate notice the reader may link; Airnode signers seen hold no code at the block (dossier signers).

### Questions

- No replay with more gas is recorded for this transaction; that a higher gas limit fixes it rests on the code forwarding all remaining gas to the recovery (ECDSA.sol line 152).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
