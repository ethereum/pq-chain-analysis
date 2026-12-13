---
id: beefyclient-0d8b53e6-sender-gas-limits
format: 2
title: Bridge light client relays with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A relay with 3,767 gas spare needs about 43,400 more under EIP-8151; relayers must raise their limit
  before the fork.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  name: BeefyClient
  code: verified
  code_url: https://etherscan.io/address/0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Raise the gas limit set for submitFiatShamir relays, re-estimated under EIP-8151, before the fork.
evidence_level: onchain
checks:
- id: vara
  source: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  file: src/beefy/BeefyClient.sol
  line: 3
  has: Modified for the Vara bridge
  says: the code is Snowfork's BEEFY client modified for the Vara bridge
  for:
  - what
- id: verify
  source: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  file: src/beefy/BeefyClient.sol
  lines:
  - 751
  - 755
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: each validator proof's signature is recovered and compared with the account it names
  for:
  - evidence-1
  - what
- id: builtin
  source: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  file: dependencies/@openzeppelin-contracts-5.7.0/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover builtin, with no gas argument
  for:
  - evidence-1
  - what
- id: gas
  bytecode: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  has: 82805260015afa15
  says: the recovery is a STATICCALL to precompile 1 given GAS, not a fixed amount
  for:
  - action
  - evidence-1
  - justification
- id: sha-gas
  bytecode: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  has: 60025afa
  says: the SHA-256 calls also take GAS
  for:
  - notes
- id: no-1271
  bytecode: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: required
  source: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  file: src/beefy/BeefyClient.sol
  lines:
  - 666
  - 668
  has: numValidators / 3 + 1
  says: a submission carries a third of the set plus one proofs
  for:
  - notes
- id: vset
  call: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  fn: currentValidatorSet()(uint128,uint128,bytes32)
  is:
  - '258'
  - '41'
  - '0x5b144b099b8837db9aa7fdf28faa0282a3c28ee0b1883083c040d7b73f094a86'
  says: the current set has 41 validators, so 14 proofs per submission
  for:
  - notes
- id: tx
  tx: '0x4a0358e8ce16961487a22a1e34af9243a250115b3df50a2cf70d5ce832561db6'
  to: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  ok: true
  says: 'direct submitFiatShamir, empty access list, 14 proofs of distinct validators: limit 331,335, gas used 327,568'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender
  code: '0x835549b0815e67f799d4df9434d77c90f1b86574'
  is: empty
  says: 'the relay''s sender has no code: its gas limit comes from the relayer''s software'
  for:
  - action
  - evidence-2
- id: v-code-1
  code: '0x72475c5ddd5cc8ee17d382bf2acc0d15cfa3fdb7'
  is: empty
  says: a recovered validator of the relay has no code
  for:
  - notes
- id: v-code-2
  code: '0xf1210b13362793bd3a1a30cffa9b91309c2ff2a1'
  is: empty
  says: a recovered validator of the relay has no code
  for:
  - notes
- id: v-code-3
  code: '0x69eb39cd6c614b291cd6a30e16170dbcae5fc08c'
  is: empty
  says: a recovered validator of the relay has no code
  for:
  - notes
- id: live
  call: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  fn: isLive()(bool)
  is: true
  says: the client accepts submissions at the block
  for:
  - what
- id: latest
  call: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  fn: latestBeefyBlock()(uint64)
  is: 37773038
  says: the client has accepted Vara block 37,773,038, so it is in use
  for:
  - notes
- id: last-ts
  call: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  fn: lastAuthenticatedSourceTimestampMs()(uint64)
  is: 1794967767000
  says: the last accepted source timestamp, which starts the 24-hour window
  for:
  - evidence-3
- id: requirelive
  source: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  file: src/beefy/BeefyClient.sol
  lines:
  - 601
  - 605
  has: if (block.timestamp * 1000 > uint256(lastAuthenticatedSourceTimestampMs) + MAX_SOURCE_AGE_MS) {
  says: submissions revert once the last accepted timestamp is older than the maximum age
  for:
  - evidence-3
- id: maxage
  source: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  file: src/beefy/BeefyClient.sol
  line: 202
  has: MAX_SOURCE_AGE_MS = 86_400_000;
  says: the maximum age is 24 hours, a constant
  for:
  - evidence-3
- id: accept
  source: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  file: src/beefy/BeefyClient.sol
  line: 580
  has: lastAuthenticatedSourceTimestampMs = snapshot.sourceTimestampMs;
  says: only an accepted commitment moves the timestamp forward
  for:
  - evidence-3
- id: ctor
  source: '0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0'
  file: src/beefy/BeefyClient.sol
  line: 262
  has: lastAuthenticatedSourceTimestampMs = initialSourceTimestampMs_;
  says: the only other write is the constructor's
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more for a cold address
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0d8b53e6-b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: 3,767 gas is above, not below, one cold recovery''s extra 3,100; say
    the relay''s 14 cold recoveries add about 43,400 gas against 3,767 spare.; evidence-2/justification gas figures
    (limit 331,335, used 327,568, 14 proofs, empty access list) are true on my reads but no check on the card re-runs
    them; the tx check re-runs only target and status.; What happens should say that if relays fail for 24 hours
    the client expires for good (no admin, no upgrade resets the timestamp), (the card was edited after this answer)'
- who: reader-71, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: BeefyClient (Vara bridge): a real relay recovering 14 cold validators left 3,767 gas, and EIP-8151
    adds about 43,400; all gas forwarded (not PQ-14); 24 h without a relay stops it for good. Redo after the question
    was refuted. Second refuter objected to the arithmetic wording; fixed in what-2 and the justification. PQ-18
    LOW candidate (no more-gas replay).'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BeefyClient: live; a real relay with 3,767 spare gas needs ~43,400 more for 14 cold recoveries under EIP-8151; all gas forwarded. tx and source checks; no more-gas replay, stays candidate. PQ-18 LOW."
  claims: "61b02c7e0b58d91af9b6975e326f2382746ec289797917e38e80fa0489083e4f"
related: []
---

## What happens

This Vara bridge light client accepts a commitment only after recovering a sample of validator signatures with ecrecover; it is live at the block. A recent relay recovered 14 signatures with 3,767 gas spare; EIP-8151 adds about 43,400 for them, so it fails.

## Evidence

- [The verified code](https://etherscan.io/address/0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0#code) recovers each sampled validator signature with ecrecover and gives the recovery all remaining gas.
- [submitFiatShamir of 2026-11-17](https://etherscan.io/tx/0x4a0358e8ce16961487a22a1e34af9243a250115b3df50a2cf70d5ce832561db6) recovered 14 signatures with a limit of 331,335 gas, 3,767 above what it used.
- [The code](https://etherscan.io/address/0x0d8b53e6f7cf0e9e2334f19fc7b530137357e3b0#code) refuses every submission once 24 hours pass without an accepted commitment.

## Reviewer notes

### Mechanism

submitFiatShamir (BeefyClient.sol 511-550) calls _requireLive, then verifyFiatShamirCommitment (716-749), which requires numValidators/3+1 proofs (666-668; 14 for the 41-validator set at the block) and for each calls _verifySignature (751-755): ECDSA.recover, the ecrecover builtin (OZ ECDSA.sol 190), compared with the proof's account. The STATICCALL to precompile 1 takes GAS (bytecode 82805260015afa15), so no gas amount is fixed in the code. Tx 0x4a0358e8 (block 26,437,664, type 2, empty access list) from 0x8355...6574, an account without code, carried 14 proofs for 14 distinct validator accounts (decoded from its input); nothing else in the call touches them, so each recovery is cold and costs 3,100 more under EIP-8151, about 43,400 in all, against 3,767 spare (327,568 of 331,335). _requireLive (601-605) reverts once block time passes lastAuthenticatedSourceTimestampMs plus 86,400,000 ms (202); that timestamp is set only in the constructor (262) and _acceptCommitment (580), so a day without an accepted commitment closes the client for good. At the block isLive() is true and the timestamp is 1,794,967,767,000 ms.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: all three STATICCALLs (two to SHA-256, one to ecrecover) take GAS (60025afa, 60015afa), so this is not a fixed-gas finding.
- Ruled out: an ERC-1271 path for validators with code: the ERC-1271 selector 1626ba7e is absent from the code, and _verifySignature only compares the recovered address (751-755).
- Ruled out: a proxy or unused implementation: the address is not a proxy and is called directly; latestBeefyBlock is 37,773,038 at the block.
- Ruled out: validators with real code: three of the fourteen recovered validators (0x7247...fdb7, 0xf121...f2a1, 0x69eb...c08c) have no code at the block.
- Ruled out: an owner or reset path: owner() and admin() give no answer, and nothing but _acceptCommitment and the constructor sets lastAuthenticatedSourceTimestampMs.

### Questions

- No replay of this address is in the study's record: does tx 0x4a0358e8 fail under EIP-8151 at its 331,335 limit and pass in an eip8151_more_gas run, and how much more gas does it use? That a higher limit fixes it rests on the recovery getting all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
