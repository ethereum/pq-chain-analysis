---
id: contract-fe531ad1-rotate-signer-before-migrating
format: 2
title: 'Users'' deposits lock if four of eight validators take real code'
status: confirmed
severity: CRITICAL
justification: 'Depositors can''t make a validator vouch; if four move, nothing pays out, and only the validators can change the set.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  code: bytecode
  code_url: https://etherscan.io/address/0xfe531ad1b3f4a2fb971eebec315e9da3512485b1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1011
  whose: users
  basis: held
activity:
  txs_90d: 35
impact: funds-locked
unfixed: third-party
action: Replace any validator key through the set update, signed by the current validators, before that account
  moves to real code.
evidence_level: executed
checks:
- id: ecrecover
  bytecode: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  has: 60015afa156113ee57
  says: the signature recovery staticcalls the ecrecover precompile with all remaining gas and rejects a failed
    call
  for:
  - evidence-1
  - what
- id: verifier
  bytecode: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  has: 5b919060025482106115ba57
  says: the shared verifier reverts when the signature list is shorter than the stored threshold
  for:
  - action
  - what
- id: walk
  bytecode: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  has: 5b916001600160a01b0380841692168211156115a8576001915f5252604060ff815f20541615611598575060019092019161151456
  says: each recovered signer must be above the previous one and flagged in the validator mapping to be counted
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  bytecode: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  has: 9161025e8f94889796958d8b819c9b611445565b5f526005602052855f2060
  says: the withdrawal path sends its signatures to the shared verifier and then marks the withdrawal used
  for:
  - what
- id: rotate
  bytecode: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  has: 6102639161025e8b896003968d60035460481c169261124a565b611505565b5f54845f5b828110610477575050505f545f805580610434575b505f9993995b848110610347575050505081600255
  says: the set update sends its signatures to the shared verifier, then resets the validator count and writes the
    threshold
  for:
  - action
  - justification
- id: no1271
  selector: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature
  for:
  - what
- id: no1271-legacy
  selector: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  fn: isValidSignature(bytes,bytes)(bytes4)
  absent: true
  says: the code has no legacy isValidSignature
  for:
  - what
- id: threshold
  call: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  fn: threshold()(uint256)
  is: 5
  says: the stored threshold is 5
  for:
  - what
- id: count
  call: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  fn: validatorCount()(uint256)
  is: 8
  says: the stored validator set has 8 members
  for:
  - what
- id: val4
  call: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  fn: validators(uint256)(address)
  args:
  - 4
  is: '0x6142Bb101537c1B2565E327Df7fD996cA445990d'
  says: validator 4 is 0x6142bb10, the signer whose account is given real code in the replay
  for:
  - evidence-2
- id: tx
  tx: '0x1ff5f0ec7432c9a10c09a7adb980a2a08518ddb25080727731842066da6ff98b'
  to: '0xfe531ad1b3f4a2fb971eebec315e9da3512485b1'
  ok: true
  says: a real withdrawal sent to this contract succeeded
  for:
  - evidence-2
- id: replay-today
  replay: '0x1ff5f0ec7432c9a10c09a7adb980a2a08518ddb25080727731842066da6ff98b'
  run: today
  ok: true
  says: replayed as it ran, the withdrawal succeeds
  for:
  - evidence-2
- id: replay-code
  replay: '0x1ff5f0ec7432c9a10c09a7adb980a2a08518ddb25080727731842066da6ff98b'
  run: eip8151_signer_code
  ok: false
  says: with real code at one of its signers, the withdrawal reverts
  for:
  - evidence-2
- id: "user-deposit"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a78660039a961a6904d58efb4f109163f3c5e4e0", "0x000000000000000000000000fe531ad1b3f4a2fb971eebec315e9da3512485b1"]
  from: 26380087
  to: 26380087
  count: 1
  says: "an account that is not the governance deposited USDT"
  for:
  - whose
  - what
  - justification
  - notes
- id: "user-deposit-2"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000009adbae94333f98f6c3c956822e9722d3cf828714", "0x000000000000000000000000fe531ad1b3f4a2fb971eebec315e9da3512485b1"]
  from: 26391364
  to: 26391364
  count: 1
  says: "a second account deposited USDT"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe531ad1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Withdrawals stop counting validators whose accounts take real code. Withdrawals need signatures from
    at least the threshold of stored validators, 5 of 8 now. Each signature is recovered with ecrecover and matched
    to the stored set; there is no ERC-1271 path. A validator whose account takes real code stops counting; an EIP-7702
    delegation keeps working. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact liveness, whose
    None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifier bytecode recovers each signature with ecrecover and counts only mapped validators, no 1271; set update goes through same verifier; checks ok"
  claims: "dfe32636758d05615f18f91b3e0aade68c469a1e55e72cf044b3d7e4b111809b"
- who: "skylenet:T-01a2bcfc-a34a-7287-9ed6-e41bfd97c075, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 5-of-8 quorum over signers; set update needs the same signatures; replay fails (validator 4 error); validators alone can rotate the set; live proxy; CRITICAL."
  claims: "71c656df41d59f663b27c26c9557f0af5c8e73c80c218ee0d02befc6c0a1d394"
related: []
---

## What happens

This contract holds tokens that users deposit and pays them out when five of its eight validators sign with ECDSA; they also sign new sets. If four take real code, nothing pays out and nobody else can change that. Users can't make a validator vouch; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0xfe531ad1b3f4a2fb971eebec315e9da3512485b1#code) recovers each signature with ecrecover and counts it only if the signer is in the stored validator set.
- [A real withdrawal](https://etherscan.io/tx/0x1ff5f0ec7432c9a10c09a7adb980a2a08518ddb25080727731842066da6ff98b) fails when replayed with real code at one of its signers, a stored validator.

## Reviewer notes

### Mechanism

One shared verifier (code 0x1505-0x15ba) takes a list of 65-byte signatures. It reverts if there are fewer than the threshold (slot 2). Each signature goes through an ECDSA recover (0x1347) that staticcalls precompile 1 with all gas, rejects a zero result, and then must be above the previous signer and flagged in the validator mapping (slot 1). Withdrawal (0x372f2c1f) and the set update (0xddefb3a0) both call it. The set update (0x0263-0x04a3) clears and rewrites the validator list, the mapping and the threshold. The validator set nonce is 0 at the block. Replay of the withdrawal in the dossier: today ok; with real code at validator 0x6142bb10 reverts. One account relays the withdrawals; users deposit and wait for them. The governance account lists tokens, names the guardian and lifts a pause; the guardian pauses. Neither pays anything out, from the decompiled code. The one who loses can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: others' funds would lock for good, and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the code; the other staticcall in the code is a token balance read (selector 0x70a08231 at 0x161a).
- Ruled out: A fixed gas amount: the ecrecover call passes GAS (all remaining), so not PQ-14.
- Ruled out: A direct-call shortcut for validators: no function takes a validator's own call as approval, so not PQ-19.
- Ruled out: Other writers of the validator set: in the disassembly only the set update writes slots 0 to 2 and the slot-1 mapping; governance (0xb1d76e79) sets the guardian, token listing and a deposit flag, the guardian only pauses. Read from the disassembly; decompiled output was a lead only.
- Ruled out: Project and holder of the validator keys are not shown by the chain or a source here; the contract is unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
