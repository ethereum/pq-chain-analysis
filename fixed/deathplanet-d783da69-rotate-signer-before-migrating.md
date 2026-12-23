---
id: deathplanet-d783da69-rotate-signer-before-migrating
format: 2
title: Stake yield signatures stop if a signer role holder takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signer role holders are recovered with ECDSA alone; the holder read has no code yet, so nothing breaks
  before it moves.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd783da699790969988889b05cdcb4ee76d0f1250'
  name: DeathPlanet
  code: verified
  code_url: https://etherscan.io/address/0xd783da699790969988889b05cdcb4ee76d0f1250#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xd783da699790969988889b05cdcb4ee76d0f1250'
  file: contracts/DeathPlanet.sol
  line: 55
  has: contract DeathPlanet is AccessControl {
  says: the contract is named DeathPlanet
  for:
  - notes
- id: stakehdr
  source: '0xd783da699790969988889b05cdcb4ee76d0f1250'
  file: contracts/DeathPlanet.sol
  lines:
  - 125
  - 130
  has: function stake(
  says: stake is an external function taking a signature
  for:
  - what
- id: use
  source: '0xd783da699790969988889b05cdcb4ee76d0f1250'
  file: contracts/DeathPlanet.sol
  lines:
  - 136
  - 138
  has: if (!_validateSignature(signature, contractAddress, tokenIds, tokenYields)) revert StakingInvalidSignature();
  says: stake validates the signature when tokenYields is not empty
  for:
  - what
- id: validate
  source: '0xd783da699790969988889b05cdcb4ee76d0f1250'
  file: contracts/DeathPlanet.sol
  lines:
  - 235
  - 246
  has: "address signer = ECDSA.recover(message, signature);\n    return hasRole(SIGNER_ROLE, signer);"
  says: the whole function recovers with ECDSA and returns whether the recovered account holds the signer role
  for:
  - evidence-1
  - justification
  - what
- id: active
  call: '0xd783da699790969988889b05cdcb4ee76d0f1250'
  fn: stakingActive()(bool)
  is: true
  says: the staking flag reads true
  for:
  - what
- id: grant
  logs: '0xd783da699790969988889b05cdcb4ee76d0f1250'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 14681590
  to: 14681590
  has: 00000000000000000000000098cb0466d9fa05e13ee052cc101ef63ae7aa90b0
  says: the signer role was granted in this block; a RoleGranted log in this block names this account as the one
    granted
  for:
  - what
- id: hasrole
  call: '0xd783da699790969988889b05cdcb4ee76d0f1250'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x98cb0466d9fa05e13ee052cc101ef63ae7aa90b0'
  is: true
  says: the account named in the grant log holds the signer role at the block
  for:
  - what
- id: holdercode
  code: '0x98cb0466d9fa05e13ee052cc101ef63ae7aa90b0'
  is: empty
  says: that role holder has no code
  for:
  - justification
  - what
- id: holdernonce
  nonce: '0x98cb0466d9fa05e13ee052cc101ef63ae7aa90b0'
  is: 0
  says: that role holder has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0xd783da69, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signer role holders are recovered with ECDSA alone; the holder read has
    no code yet, so nothing breaks before it moves.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: validate/use/stakehdr show the ECDSA recover plus hasRole(SIGNER_ROLE) path with no ERC-1271; active reads stakingActive true; grant/hasrole/holdercode/holdernonce read one holder (no code, nonce 0). The card states only what it read about that holder; the path is live-gated by the true flag."
  claims: "527ce4f266f84cf06aa5ac26ebb7cda24258ac9831509c1cd1abc05cc01029dc"
related: []
---

## What happens

The stake function accepts a yield signature when ECDSA recovers an account that holds the signer role. The staking flag reads true. One role holder read from the grant log has no code and has sent no transactions. An account that takes real code stops being recovered.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xd783da699790969988889b05cdcb4ee76d0f1250#code) recovers the signer with ECDSA and checks it holds the signer role.

## Reviewer notes

### Mechanism

validate shows the whole recovery: ECDSA.recover then hasRole of the signer role. use shows stake calls it when tokenYields is not empty. grant and hasrole read one holder; holdercode and holdernonce read its account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the whole of _validateSignature (validate) has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
