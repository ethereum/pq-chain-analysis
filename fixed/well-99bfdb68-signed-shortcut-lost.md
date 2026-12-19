---
id: well-99bfdb68-signed-shortcut-lost
format: 2
title: BEAN:PORK Well LP permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed permit; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99bfdb688d53891d6e9e716eace90fa233a83500'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x99bfdb688d53891d6e9e716eace90fa233a83500#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of a permit once your account takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0x99bfdb688d53891d6e9e716eace90fa233a83500'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls the Well implementation with all remaining gas
  for:
  - name
  - what
- id: lp-name
  call: '0x99bfdb688d53891d6e9e716eace90fa233a83500'
  fn: name()(string)
  is: BEAN:PORK Constant Product 2 Well
  says: the LP token's name at this address
  for:
  - what
- id: supply
  call: '0x99bfdb688d53891d6e9e716eace90fa233a83500'
  fn: totalSupply()(uint256)
  is: '95584002244795004821568'
  says: the clone has its own LP supply
  for:
  - notes
- id: well-contract
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well is ERC20PermitUpgradeable
  says: the implementation is Well, an ERC20 with permit
  for:
  - name
- id: permit-recover
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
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
  has: _approve(owner, spender, amount);
  says: approve sets the allowance for the caller without a signature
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
- who: r-99bfdb68, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:PORK Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 95584002244795004821568).
    The LP token''s permit accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a
    holder with real code loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found
    and the refuter agrees; the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader
    (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a passing check: the clone delegate-calls Well, whose OpenZeppelin permit requires the ECDSA signer to equal the owner and has no ERC-1271 path, while approve stays open. PQ-19 as an INFORMATIONAL migration notice with impact liveness fits the rules."
  claims: "fc77b0c0309cee2b2a2564428c339ea6457c1a520d4fb3fba550813d51b14b97"
related: []
---

## What happens

This Basin Well's LP token, BEAN:PORK Constant Product 2 Well, lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://sourcify.dev/server/repo-ui/1/0xba510e11eeb387fad877812108a3406ca3f43a4b) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The address delegate-calls the Well implementation 0xba510e11eeb387fad877812108a3406ca3f43a4b with its own state. Well inherits ERC20PermitUpgradeable. permit recovers the signer with ECDSA, requires signer == owner (lines 71-72) and approves. approve (ERC20Upgradeable lines 141-143) sets the allowance for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares the recovered address with owner only (lines 71-72).
- Ruled out: an unused address: the clone has its own LP supply of 95584002244795004821568 at the block.
- Ruled out: other clones of the same implementation are separate addresses and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
