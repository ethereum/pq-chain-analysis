---
id: rewards-d69e5733-sender-gas-limits
format: 2
title: Tokemak rewards claims with a tight gas limit may run out of gas under EIP-8151
status: confirmed
severity: LOW
justification: A claim sent with little spare gas fails once each check costs more; a higher gas limit fixes it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd69e57336377460707d579cb24f9ba0aedf88003'
  name: Rewards
  project: tokemak
  code: verified
  code_url: https://etherscan.io/address/0xd69e57336377460707d579cb24f9ba0aedf88003#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Raise the gas limit of claim transactions to leave room for up to 3,100 more gas per signature check before
  activation.
evidence_level: onchain
checks:
- id: claim
  source: '0xd69e57336377460707d579cb24f9ba0aedf88003'
  file: src/rewarders/Rewards.sol
  lines:
  - 140
  - 142
  has: address signatureSigner = genHash(recipient).recover(v, r, s);
  says: the claim signature is recovered with ECDSA and compared with rewardsSigner
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xd69e57336377460707d579cb24f9ba0aedf88003'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call with no gas amount given, so all remaining gas goes to it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0x4ac66b76a92c4b8c76ac4bb6a2dd23ba7b48c0d4b08f55b76b52dbb253786874'
  to: '0xd69e57336377460707d579cb24f9ba0aedf88003'
  ok: true
  says: a real claim to this contract succeeded
  for:
  - evidence-2
- id: bal
  call: '0x2e9d63788249371f1dfc918a52f8d799f4a38c94'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd69e57336377460707d579cb24f9ba0aedf88003'
  is: '578585321947927077883888'
  says: the contract holds reward tokens to pay claims
  for:
  - what
  - whose
- id: team
  source: '0xd69e57336377460707d579cb24f9ba0aedf88003'
  file: src/rewarders/Rewards.sol
  line: 2
  has: Tokemak Foundation
  says: the source names Tokemak Foundation as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d69e5733, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Refuter agreed (the copy that received the failing transaction; its margin is 882 gas, below the
    extra cost of a recovery).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Rewards.sol:140 recovers via OZ ECDSA.sol:152 plain ecrecover (all gas forwarded); no pause or expiry, a claim succeeded 2,791 blocks before the block, so PQ-18 fits."
  claims: "33f71d159e0d202f63da00dcac4e01c18ee0f1185597ed0235d3c4b432050deb"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract holds reward tokens to pay claims, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "0fde3984e28dc8837538527ecba06f91b0ee12b485493ff231794d976d5ec578"
related: []
---

## What happens

Tokemak's Rewards pays token rewards to a claimant who holds a signature from its rewards signer. It recovers the signer with ECDSA, which passes all remaining gas to the check. A claim with little spare gas can run out once each check costs up to 3,100 more.

## Evidence

- [_claim](https://etherscan.io/address/0xd69e57336377460707d579cb24f9ba0aedf88003#code) recovers the signer with ECDSA, which forwards all remaining gas.
- [A claim](https://etherscan.io/tx/0x4ac66b76a92c4b8c76ac4bb6a2dd23ba7b48c0d4b08f55b76b52dbb253786874) reached this contract and succeeded today.

## Reviewer notes

### Mechanism

claim and claimFor call _claim (Rewards.sol 140-142), which recovers the EIP-712 signature with OpenZeppelin ECDSA.recover; line 152 of ECDSA.sol calls the ecrecover precompile, and Solidity forwards all remaining gas to it. EIP-8151 raises a recovery to up to 6,100 gas. The real claim 0x4ac66b..6874 (block 26,436,208) sent 76,293 gas and used 75,411, leaving 882 gas, below the up to 3,100 more a recovery can need (read from the transaction and receipt). The study's replay record holds no run of this transaction, so no replay check backs it and the card stays a candidate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a replay: the published replay record has no row for this transaction, so the failure rests on the gas figures and the code forwarding all gas.
- Ruled out: a notice on the signer: rewardsSigner is replaceable by setSigner, a PQ-17 matter this card does not cover; the reader may link the two cards.
- Ruled out: an idle state: a claim succeeded in block 26,436,208, 2,791 blocks before the pinned block, so the contract is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
