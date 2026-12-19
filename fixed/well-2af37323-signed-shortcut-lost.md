---
id: well-2af37323-signed-shortcut-lost
format: 2
title: BEAN:WLD Well LP holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for holders whose accounts take real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2af373237521f3f7f29e1b458c4a4ad192205b93'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x2af373237521f3f7f29e1b458c4a4ad192205b93#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of a signed permit once your account takes real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x2af373237521f3f7f29e1b458c4a4ad192205b93'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the clone delegate-calls Well implementation 0xba510e11
  for:
  - evidence-1
  - name
  - what
- id: name
  call: '0x2af373237521f3f7f29e1b458c4a4ad192205b93'
  fn: name()(string)
  is: BEAN:WLD Constant Product 2 Well
  says: this Well's own LP token name
  for:
  - notes
- id: supply
  call: '0x2af373237521f3f7f29e1b458c4a4ad192205b93'
  fn: totalSupply()(uint256)
  is: '0'
  says: this Well's LP supply is zero at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits the permit token
  for:
  - name
  - what
- id: permit
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: require(signer == owner
  says: permit recovers with ECDSA and requires the signer to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 141
  - 143
  has: function approve(
  says: approve sets an allowance by a direct call from the owner
  for:
  - action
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
- who: r-2af37323, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:WLD Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran on the node: the clone delegate-calls the Well implementation, whose permit requires the ECDSA-recovered signer to equal the owner, while approve still works by a direct call. PQ-19, migration-notice, INFORMATIONAL and liveness follow the rules."
  claims: "affc7f183f0046391a316e81717b9989a42487aa20719e9df8cdf7fd07e9e348"
related: []
---

## What happens

This Basin Well's LP token lets a holder approve a spender by an ECDSA permit signature, which must recover to the holder. A holder whose account takes real code can no longer use permit; a direct approve call still works. Its LP supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to equal the owner; this Well delegate-calls that code.

## Reviewer notes

### Mechanism

This address is a 352-byte clone that delegate-calls Well implementation 0xba510e11 with its own state (name BEAN:WLD Constant Product 2 Well). Well inherits ERC20PermitUpgradeable: permit hashes the message, recovers the signer with ECDSA and requires signer == owner (lines 71-72), then approves. approve (ERC20Upgradeable lines 141-143) lets the owner do the same by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none, the recovered signer is compared with owner (lines 71-72).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA through a plain ecrecover call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
