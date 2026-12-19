---
id: well-061dfa01-signed-shortcut-lost
format: 2
title: Well LP holders whose accounts take real code lose signed permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x061dfa014d75a2f9c3c80fd9be0507adfed2adaf'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x061dfa014d75a2f9c3c80fd9be0507adfed2adaf#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x061dfa014d75a2f9c3c80fd9be0507adfed2adaf'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the clone delegate-calls Well implementation 0xba510e11
  for:
  - name
  - what
- id: name
  call: '0x061dfa014d75a2f9c3c80fd9be0507adfed2adaf'
  fn: name()(string)
  is: BEAN:TRUMP Constant Product 2 Well
  says: the clone answers as a Basin Well LP token with its own name
  for:
  - what
- id: supply
  call: '0x061dfa014d75a2f9c3c80fd9be0507adfed2adaf'
  fn: totalSupply()(uint256)
  is: '0'
  says: the clone's LP supply is zero at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well
  says: the implementation is Basin's Well
  for:
  - name
  - what
- id: permit
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: ECDSA
  says: permit recovers the signer with ECDSA and requires it to equal the owner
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
  says: approve sets the allowance by a direct call from the holder
  for:
  - action
  - evidence-2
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
- who: r-061dfa01, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:TRUMP Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check that passed: the clone delegates to Basin's Well, whose OZ permit requires the ECDSA-recovered signer to be the owner with no ERC-1271 path, while approve gives the same allowance directly. PQ-19, migration-notice, INFORMATIONAL and liveness impact follow the rules."
  claims: "a2af5ee7cfe0c82b90c862a604b52b1ea8075a3e3c7801462b3963ab46b4ccdc"
related: []
---

## What happens

This Basin Well runs the shared Well code with its own LP token state. Its permit takes only the holder's ECDSA signature, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Approve still works directly. LP supply is zero at the block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) lets the holder grant the same allowance by a direct call.

## Reviewer notes

### Mechanism

The 352-byte clone delegate-calls Well implementation 0xba510e11 (constant in its bytecode). Well inherits ERC20PermitUpgradeable: permit hashes the EIP-2612 struct, recovers with ECDSA.recover and requires signer == owner (lines 71-72), then approves. No ERC-1271 call. ERC20Upgradeable.approve (lines 141-143) gives the same allowance by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for holders with code: permit has none (lines 71-72).
- Ruled out: Fixed gas: the recovery goes through OpenZeppelin ECDSA with all gas.
- Ruled out: Other Basin Well clones run the same code with their own state; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
