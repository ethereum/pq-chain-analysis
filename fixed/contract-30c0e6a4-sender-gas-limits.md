---
id: contract-30c0e6a4-sender-gas-limits
format: 2
title: Vesting claims sent with tight gas limits may fail once EIP-8151 is live
status: candidate
severity: LOW
justification: A claim with a tight gas limit may run out of gas; resending it with more gas works, so LOW.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  code: decompiled
  code_url: code/0xc01910bdeebd56caefba67f68ce9bfb5a29e02778dc6cb05053528a8449ca852.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xf3b9d9af8c6b7437623150c7a3987b130c390923'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 116
impact: liveness
action: 'Estimate claim gas limits again once EIP-8151 is live: the signature check then costs up to 3,100 more
  gas.'
evidence_level: bytecode
checks:
- id: fwd-gas
  bytecode: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  has: 60015afa
  says: the call to the recovery precompile 0x01 is given all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: claim-sel
  bytecode: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  has: 63ccaec863
  says: the code dispatches the claim function 0xccaec863 that real claims call
  for:
  - action
  - what
- id: claim-tx
  tx: '0x7924d15fb8868debdda74c538265d6b6dad96b694333adb6edd3208057778c3d'
  to: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  ok: true
  says: a real claim sent to this contract succeeded
  for:
  - evidence-1
  - justification
  - what
- id: claim-paid
  logs: '0x10b2b342111cf1f45f5c0ab2f3c1055549fe0a22'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000030c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  from: 26348871
  to: 26348871
  count: 1
  has: 00000000000000000000000000000000000000000000152d02c7e14af6800000
  says: in the claim's block this contract sent 100,000 BDSBC (0x152d02c7e14af6800000 at 18 decimals)
  for:
  - evidence-1
  - what
- id: held
  call: '0x10b2b342111cf1f45f5c0ab2f3c1055549fe0a22'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  is: '6805000000000000000000000'
  says: the contract holds 6,805,000 BDSBC (18 decimals)
  for:
  - what
  - whose
- id: decimals
  call: '0x10b2b342111cf1f45f5c0ab2f3c1055549fe0a22'
  fn: decimals()(uint8)
  is: 18
  says: BDSBC has 18 decimals
  for:
  - what
- id: reserved
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: totalReservedByToken(address)(uint256)
  args:
  - '0x10b2b342111cf1f45f5c0ab2f3c1055549fe0a22'
  is: '6805000000000000000000000'
  says: all 6,805,000 BDSBC held are reserved for vestings
  for:
  - what
  - whose
- id: paused
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: unlocked
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: unlockedIntervals(uint256)(uint256)
  args:
  - 27
  is: 10
  says: vesting 27 has all 10 intervals unlocked
  for:
  - what
- id: remaining
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: remainingAmount(uint256)(uint256)
  args:
  - 27
  is: '1350000000000000000000000'
  says: vesting 27 still has 1,350,000 BDSBC to claim
  for:
  - what
- id: signer
  call: '0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757'
  fn: eligibilitySigner()(address)
  is: '0xa2aa04daf9ae073df4c01c9b45694b1b3d3d438b'
  says: the stored eligibility signer
  for:
  - notes
- id: signer-eoa
  code: '0xa2aa04daf9ae073df4c01c9b45694b1b3d3d438b'
  is: empty
  says: the eligibility signer's account has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30c0e6a4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Kept as the author wrote it, a candidate from bytecode. The vesting contract 0x30c0e6a4 holds 6,805,000
    BDSBC, all reserved, is not paused and has every interval unlocked; its claim checks an eligibility signature
    through the ecrecover precompile with all remaining gas, so no gas amount is fixed in the code (not PQ-14),
    and a claim fails under EIP-8151 only for a sender whose gas limit is too low: PQ-18, LOW. That failure rests
    on the dossier''s fork replay, which the published record lacks, so it stays under Questions with who sets the
    claimants'' gas limits. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every call in the code passes GAS, and the only 0x01 call (60015afa) gets all of it; tx 0x7924 calls 0xccaec863, limit 90,394, used 84,685; not paused, vestings 0-27 fully unlocked"
  claims: "ee2dcb1fef31cdfe83514328a308c66c6bbed46bf59fa1607dc344e685b20266"
- who: "skylenet:T-01a2634b-b3f1-7685-a800-e7ef96381b10, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the ecrecover staticcall is given all remaining gas (60015afa in the code); both cited claims left about 5,700 gas of margin; the replay-record gap is stated as open questions; PQ-18 LOW fits"
  claims: "ee2dcb1fef31cdfe83514328a308c66c6bbed46bf59fa1607dc344e685b20266"
related: []
---

## What happens

This vesting contract holds 6,805,000 BDSBC reserved for beneficiaries, who claim with a signature it recovers on chain. Claims are open: it is not paused and all intervals are unlocked. The recovery gets all remaining gas, so only a sender's tight limit can fail.

## Evidence

- [A claim](https://etherscan.io/tx/0x7924d15fb8868debdda74c538265d6b6dad96b694333adb6edd3208057778c3d) to this contract that recovered a signature and paid 100,000 BDSBC.
- The [contract code](https://etherscan.io/address/0x30c0e6a4b247e706d3a75b6e88bb0645c3b39757#code) calls the signature check with all remaining gas.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. The claim function (selector 0xccaec863) requires the contract not paused, a reentrancy guard, an existing vesting whose beneficiary is the caller, a deadline at most 900 seconds ahead, the vesting's claim nonce and rank thresholds, then hashes the claim (EIP-712) and recovers a signature with STATICCALL to address 0x01 given GAS (bytes 60015afa, once in the code); the decompiler shows the result compared with the stored eligibilitySigner (0xa2aa04daf9ae073df4c01c9b45694b1b3d3d438b, an account with no code). It then transfers the claimable BDSBC. The batch claim 0x9aa2081e takes an array of signatures on the same terms. At the block the contract is not paused, every vesting has all 10 intervals unlocked, and 6,805,000 BDSBC are held and all reserved. The two claims read (0x7924..., gas limit 90,394, used 84,685; 0x47d8..., limit 90,335, used 84,627) left about 5,700 gas of margin; the study's fork engine reports both run out of gas under EIP-8151 as sent, but its published replay record holds no run of them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount (a constant-gas finding): the only call to the precompile passes GAS (60015afa), so the code fixes no amount.
- Ruled out: a proxy: the tool read no implementation; the code runs at this address itself.
- Ruled out: the eligibility signer already having real code: its account is empty at the block.
- Ruled out: a closed path: paused() is false, unlockedIntervals is 10 and remainingAmount is above zero for open vestings, so claims can run.
- Ruled out: a separate migration notice may apply to the eligibility signer (the owner can replace it with setEligibilitySigner, 0x018f090a); it is not folded into this card.

### Questions

- Does claim 0x7924d15fb8868debdda74c538265d6b6dad96b694333adb6edd3208057778c3d (gas limit 90,394, used 84,685) run out of gas under EIP-8151 as sent, and succeed with 300,000 more gas? The study's fork engine reports it fails as sent, but the published replay record holds no run of this transaction, and no run with more gas exists.
- Who sets the claimants' gas limit: the team's claim page or each wallet? Both claims read set it at about 1.067 times the gas they used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
