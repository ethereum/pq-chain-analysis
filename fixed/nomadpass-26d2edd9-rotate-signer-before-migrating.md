---
id: nomadpass-26d2edd9-rotate-signer-before-migrating
format: 2
title: 'NomadPass: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both pass sale windows have ended at the block. If an operator reopens one, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  name: NomadPass
  code: verified
  code_url: https://etherscan.io/address/0x26d2edd9bce916b9fecab9f3196367033dfef036#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  file: contracts/NomadPass.sol
  line: 587
  has: return hasRole(SIGNER_ROLE, ECDSA.recover(digest, signature));
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x828b6e237ae15e84777364c183a2eccfc6f8a454'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  file: 'contracts/NomadPass.sol'
  line: 422
  has: 'require(block.timestamp <= pass.close, "INVALID_CLOSE_DATE");'
  says: 'mintPass reverts once the pass sale window has closed'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  file: 'contracts/NomadPass.sol'
  line: 414
  has: 'require(pass.maxItems > 0, "TOKEN_ID_NOT_EXIST");'
  says: 'mintPass reverts for a pass that was never set up'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  fn: 'getClose(uint256)(uint256)'
  args: [1]
  is: 1644440447
  says: 'pass 1 closed on 2022-02-09, before the block: mintPass is shut for it'
  for: [what, evidence-2, notes]
- id: shut-flag-2
  call: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  fn: 'getClose(uint256)(uint256)'
  args: [0]
  is: 1639630853
  says: 'pass 0 closed on 2021-12-16, before the block: mintPass is shut for it'
  for: [what, evidence-2, notes]
- id: shut-flag-3
  call: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  fn: 'getCounter()(uint256)'
  is: 2
  says: 'setup has created passes 0 and 1 only'
  for: [what, notes]
- id: shut-flag-4
  call: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  fn: 'getMaxItems(uint256)(uint256)'
  args: [2]
  reverts_with: 'TOKEN_ID_NOT_EXIST'
  says: 'no pass 2 exists at the block'
  for: [what, notes]
- id: shut-setter
  source: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  file: 'contracts/NomadPass.sol'
  lines: [270, 274]
  has: 'function setDates( uint256[] memory ids, uint256[] memory open, uint256[] memory close ) external onlyRole(OPERATOR_ROLE) {'
  says: 'an operator can set new sale dates with setDates'
  for: [what, evidence-2, notes]
- id: shut-setter-2
  source: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  file: 'contracts/NomadPass.sol'
  lines: [284, 285]
  has: 'pass.open = open[i]; pass.close = close[i];'
  says: 'setDates writes the window that mintPass reads'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929', '0x97ab5aafaf76554b8030d649953e1274dd7cd613']
  is: true
  says: 'this account holds the operator role at the block'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x97ab5aafaf76554b8030d649953e1274dd7cd613'
  is: empty
  says: 'the operator is an account without code'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0x97ab5aafaf76554b8030d649953e1274dd7cd613'
  min: 508
  says: 'the operator has sent transactions'
  for: [what, notes]
- id: shut-owner-call
  call: '0x26d2edd9bce916b9fecab9f3196367033dfef036'
  data: '0x448db696000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000070f2f087'
  from: '0x97ab5aafaf76554b8030d649953e1274dd7cd613'
  is: '0x'
  says: 'a simulated setDates from the operator reopening pass 1 succeeds at the block'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verify (contracts/NomadPass.sol:587) accepts only a SIGNER_ROLE holder via ECDSA.recover with no 1271; windows closed but setDates reopens (simulated call ok); grantRole present"
  claims: "eb9aec2449cf4c2a6d2bd3b287322748e0e6c4f5d6a8bdb71c68c578c334525a"
related: []
---

## What happens

NomadPass's mintPass checks a signing-role holder's ECDSA signature, and at the block mintPass is shut: both pass sale windows have ended. An operator can set new dates; then a signer that takes real code breaks mintPass. EIP-7702 delegations still work. grantRole adds another signer first.

## Evidence

- [_verify](https://etherscan.io/address/0x26d2edd9bce916b9fecab9f3196367033dfef036#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole and setDates](https://etherscan.io/address/0x26d2edd9bce916b9fecab9f3196367033dfef036#code) change who may sign and reopen mintPass, whose two pass sale windows have ended at the block.
- The address recovered in its latest signature check on record is [0x828b…a454](https://etherscan.io/address/0x828b6e237ae15e84777364c183a2eccfc6f8a454), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/NomadPass.sol, line 582) recovers a signer on line 587 and tests it on line 587 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getCounter() is 2 and passes 2 to 20 do not exist (line 414); getClose(0) is 1639630853 and getClose(1) is 1644440447, both before the block, so mintPass reverts (line 422). The operator 0x97ab…d613, an account without code that has sent transactions, can set new dates with setDates (line 270; a simulated call succeeds); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
