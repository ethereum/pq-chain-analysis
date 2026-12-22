---
id: authregistry-2f75ba58-sender-gas-limits
format: 2
title: Brava auth updates sent with tight gas limits fail as signature checks cost more
status: candidate
severity: LOW
justification: Real auth updates fail under the change at the gas limit they were sent with; the sender can raise
  its limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  name: AuthRegistry
  project: brava-finance
  code: verified
  code_url: https://etherscan.io/address/0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116#code
  copies: 3
  family: 700737b59bd9adf4d29ffe01bdbabcba
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 105
impact: liveness
action: Re-estimate the gas limit of applyAuthBundle transactions under EIP-8151 instead of sending them with a
  small margin.
evidence_level: executed
checks:
- id: recover
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  line: 124
  has: address signer = ECDSA.recover(digest, _signature);
  says: applyAuthBundle recovers the bundle's signer with ECDSA
  for:
  - evidence-1
  - what
- id: owner
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  lines:
  - 144
  - 153
  has: if (!IOwnerManager(_safe).isOwner(_signer)) {
  says: the recovered signer must be an owner of the Safe
  for:
  - evidence-1
  - what
- id: single
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  lines:
  - 18
  - 19
  has: 'The single write path is `applyAuthBundle`: a permissionless relayer entry'
  says: applyAuthBundle, entered by relayers, is the only way to change the registry
  for:
  - what
- id: registry
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  line: 16
  has: Per-chain registry of authorised managers, co-signers, and co-signing thresholds per Safe
  says: the registry holds the managers and co-signers of users' Safes
  for:
  - what
  - whose
- id: team
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: project/contracts/auth/AuthRegistry.sol
  line: 15
  has: '@author Brava Finance'
  says: the verified source names Brava Finance as its author
  for:
  - project
- id: builtin
  source: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  file: npm/@openzeppelin/contracts@5.4.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which fixes no gas amount
  for:
  - action
  - justification
- id: sel
  selector: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  fn: applyAuthBundle(address,(uint256,(uint256,address[],address[],uint256,(address,uint8[])[])),bytes)
  says: the deployed code has applyAuthBundle, the function the real transactions call
  for:
  - evidence-1
- id: tx1
  tx: '0x4e1a44113acb78ffca27f9720b5ba96fd3a471dfa3c85ee5ed882ac7eba87754'
  to: '0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116'
  ok: true
  says: a real auth update to this registry succeeded
  for:
  - evidence-2
- id: r1today
  replay: '0x4e1a44113acb78ffca27f9720b5ba96fd3a471dfa3c85ee5ed882ac7eba87754'
  run: today
  ok: true
  says: the replay reproduces the update's success today
  for:
  - evidence-2
  - justification
  - what
- id: r1new
  replay: '0x4e1a44113acb78ffca27f9720b5ba96fd3a471dfa3c85ee5ed882ac7eba87754'
  run: eip8151
  ok: false
  says: the same update fails under EIP-8151 with its original gas limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r2today
  replay: '0xff52b3575a0999d97243edae9f4f22dd71b5499491aafcfec300d1102edf611e'
  run: today
  ok: true
  says: the replay reproduces the second update's success today
  for:
  - justification
  - what
- id: r2new
  replay: '0xff52b3575a0999d97243edae9f4f22dd71b5499491aafcfec300d1102edf611e'
  run: eip8151
  ok: false
  says: the second update fails under EIP-8151 with its original gas limit
  for:
  - action
  - justification
  - what
- id: r2deleg
  replay: '0xff52b3575a0999d97243edae9f4f22dd71b5499491aafcfec300d1102edf611e'
  run: eip8151_signer_delegated
  ok: false
  says: it fails the same way when its signer holds only an EIP-7702 delegation
  for:
  - notes
- id: s1code
  code: '0x15610084d8a743b3aa5a32af53a17ca3b9c8424a'
  is: empty
  says: the first update's signer has no code
  for:
  - what
- id: s2code
  code: '0x025d4ab26563526e6f13b2d5313da1c2d65b3bde'
  is: empty
  says: the second update's signer has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2f75ba58-g, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Brava AuthRegistry: two real applyAuthBundle updates used nearly all their senders'' gas and fail
    under EIP-8151 in the study''s replays with signers without code; the recovery fixes no gas, so LOW PQ-18, candidate
    until a more-gas replay is recorded. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: applyAuthBundle recovers with the ecrecover builtin (no fixed gas, AuthRegistry.sol 124); both signers have no code; the study's replays fail at the senders' own limits under EIP-8151"
  claims: "1f6b757df78883e964fe13ecbc78c53ae6f62ff14cbc1a9bf3be7dc73fe59916"
related: []
---

## What happens

This registry holds the managers and co-signers of each Brava Safe, and changes them only when a Safe owner's ECDSA signature is relayed in. Two real updates, sent with little gas to spare, fail when replayed under the change, though their signers hold no real code.

## Evidence

- [applyAuthBundle](https://etherscan.io/address/0x2f75ba58ab7ac6e627cbe1cfbb14a1ababc59116#code) recovers the signer with ECDSA and requires it to be an owner of the Safe.
- [This update](https://etherscan.io/tx/0x4e1a44113acb78ffca27f9720b5ba96fd3a471dfa3c85ee5ed882ac7eba87754) succeeds today and reverts when replayed under the change with the same gas limit.

## Reviewer notes

### Mechanism

applyAuthBundle (AuthRegistry.sol lines 111-136) is permissionless: any relayer submits an owner-signed bundle. It recovers the signer with OpenZeppelin ECDSA.recover (line 124), which calls the ecrecover builtin with all remaining gas (ECDSA.sol line 148), then _assertSignerIsOwner (lines 144-154) asks the Safe isOwner, or for an undeployed Safe matches predictSafeAddress. No gas amount is fixed in the code; the gas limit is the sender's. Tx 0x4e1a... was sent with limit 173,675 and used 171,149; its EIP-8151 replay reverts after 173,491. Tx 0xff52... was sent with limit 107,016 and used 92,046 after refunds; its EIP-8151 replay reverts after 106,914, and the run with the signer delegated reverts the same way. Both recovered signers are accounts with no code, so recovery still returns them under the change; what changes is the gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 148), so this is not a fixed-gas fault.
- Ruled out: a failure caused by signer code: both recovered signers have no code at the block, and the replay with the signer delegated fails the same way as the plain run.
- Ruled out: a separate migration notice may apply: a Safe owner whose account takes real code can no longer sign auth bundles, and the source calls applyAuthBundle the single write path; that is not this card.

### Questions

- No replay with more gas (run eip8151_more_gas) is recorded for 0x4e1a44113acb78ffca27f9720b5ba96fd3a471dfa3c85ee5ed882ac7eba87754 or 0xff52b3575a0999d97243edae9f4f22dd71b5499491aafcfec300d1102edf611e: does each succeed under EIP-8151 with a higher gas limit? The reverts end near each limit, which points to out of gas, but this is not shown.
- Who runs the relayers that send these transactions (0xEAb1B12F9a6cb2cb25a6d41FaEBCc9644e030DEb, 0x6DAb860762792610aDD75730331e3526CBa89687), and is it the Brava team?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
