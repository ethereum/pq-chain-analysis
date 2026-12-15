---
id: sportsmining-3ee59d6b-rotate-signer-before-migrating
format: 2
title: Reward claims need the bouncer key rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims check a stored bouncer address that the owner can replace, so the key can be rotated first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697'
  name: SportsMining
  code: verified
  code_url: https://etherscan.io/address/0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9821f6f7a268acee08e61e8c49200357cfcdccf8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the bouncer with setBouncer before moving the bouncer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697'
  file: SportsMining.sol
  line: 680
  has: contract SportsMining is Ownable {
  says: the contract's declaration
  for:
  - name
- id: claimfn
  source: '0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697'
  file: SportsMining.sol
  line: 795
  has: function claimRewards(
  says: the claim function
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697'
  file: SportsMining.sol
  lines:
  - 822
  - 824
  has: bouncer ==
  says: the stored bouncer is compared with the ecrecover result
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697'
  file: SportsMining.sol
  line: 712
  has: function setBouncer(address _bouncer) external onlyOwner {
  says: setBouncer replaces the bouncer and carries onlyOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697'
  fn: owner()(address)
  is: '0x9821f6f7a268acee08e61e8c49200357cfcdccf8'
  says: the owner reads this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot1
  storage: '0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697'
  slot: '0x1'
  is: '0x00000000000000000000000171591d6d64273c6ad3af1c8b909d372afc7b3663'
  says: slot 1 holds the active flag 01 and the bouncer address
  for:
  - what
- id: bcode
  code: '0x71591d6d64273c6ad3af1c8b909d372afc7b3663'
  is: empty
  says: the bouncer account has no code
  for:
  - what
- id: bnonce
  nonce: '0x71591d6d64273c6ad3af1c8b909d372afc7b3663'
  is: 0
  says: the bouncer account has sent no transaction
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
- who: r-0x3ee59d6b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Claims check a stored bouncer address that the owner can replace, so the
    key can be rotated first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimRewards (SportsMining.sol:795-824) requires active and bouncer == ecrecover; setBouncer (712) onlyOwner replaces it; bouncer has no code, nonce 0; slot1 active flag 01."
  claims: "d5969d44297cd675396e549de98a1a80e52a7ab2cbed41932d2658fbebf7acd5"
related: []
---

## What happens

claimRewards pays out when ecrecover returns the stored bouncer address. The bouncer slot reads an address with empty code and no sent transactions; active reads true. If that account takes real code, ecrecover stops returning it; setBouncer is restricted to the owner.

## Evidence

- [claimRewards](https://etherscan.io/address/0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697#code) compares the stored bouncer with the ecrecover result.
- [setBouncer](https://etherscan.io/address/0x3ee59d6b0d27c17e74b5ca0f603f559f48ee0697#code) replaces it and carries the onlyOwner modifier.

## Reviewer notes

### Mechanism

Checks claimfn and recover show claimRewards compares the stored bouncer with the ecrecover result. Check slot1 reads the slot holding the bouncer and the active flag; bcode and bnonce read that address. Checks setter and owner show the replacement function and the owner it names.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
