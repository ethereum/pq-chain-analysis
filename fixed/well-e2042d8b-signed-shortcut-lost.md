---
id: well-e2042d8b-signed-shortcut-lost
format: 2
title: Well LP holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit stops for holders whose accounts take real code; they can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2042d8b81b5a4c52246e67534ee9b161f77ecd7'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0xe2042d8b81b5a4c52246e67534ee9b161f77ecd7#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0xe2042d8b81b5a4c52246e67534ee9b161f77ecd7'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the clone delegate-calls Well implementation 0xba510e11
  for:
  - evidence-2
  - name
  - what
- id: name
  call: '0xe2042d8b81b5a4c52246e67534ee9b161f77ecd7'
  fn: name()(string)
  args: []
  is: BEAN:INJ Constant Product 2 Well
  says: this address answers with its own Well name
  for:
  - evidence-2
  - what
- id: supply
  call: '0xe2042d8b81b5a4c52246e67534ee9b161f77ecd7'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the LP token has no supply at the block
  for:
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits the permit extension
  for:
  - what
- id: recover
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and compares it with owner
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
  says: approve sets an allowance for the caller directly
  for:
  - action
  - justification
  - what
- id: well-contract
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: contract Well is ERC20PermitUpgradeable
  says: the implementation is Well, an ERC20 with permit
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e2042d8b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:INJ Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run on the node show the clone delegate-calls Well, whose permit requires the ECDSA-recovered signer to equal owner while approve stays a direct call, so the card fits PQ-19, a migration notice rated INFORMATIONAL; holding nothing does not stop an address from being filed."
  claims: "a2fab1ee878d64b81484d8f67edc12246c32ae338bbb556397533b47ab8fc8f3"
related: []
---

## What happens

This BEAN:INJ Well runs the Basin Well code by delegate call; its LP token has no supply at the block. Its permit accepts only an ECDSA signature by the holder, so holders whose accounts take real code lose it; an EIP-7702 delegation keeps working, and approve stays direct.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- The [Well](https://etherscan.io/address/0xe2042d8b81b5a4c52246e67534ee9b161f77ecd7#code) delegate-calls implementation 0xba510e11 and holds its own state.

## Reviewer notes

### Mechanism

The address is a 352-byte clone whose code delegate-calls Well implementation 0xba510e11 (src/Well.sol line 35, which inherits ERC20PermitUpgradeable). permit (ERC20PermitUpgradeable lines 71-72) recovers the signer with ECDSA and requires it to equal owner; approve (ERC20Upgradeable lines 141-143) sets the allowance for msg.sender directly. name() through this address returns its own BEAN:INJ name and totalSupply() is 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: lines 71-72 compare the recovered address with owner only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
