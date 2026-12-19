---
id: well-38a8a6fd-signed-shortcut-lost
format: 2
title: BEAN:ONDO Well LP holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit trusts only an ECDSA signature by the owner; holders whose accounts take real code can still
  approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38a8a6fd278a2647c5afc440bcaa28f60c7e450f'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x38a8a6fd278a2647c5afc440bcaa28f60c7e450f#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders to approve directly instead of signing permits once their accounts take real code.
evidence_level: source
checks:
- id: delegate
  bytecode: '0x38a8a6fd278a2647c5afc440bcaa28f60c7e450f'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the clone delegate-calls Well implementation 0xba510e11
  for:
  - evidence-2
  - name
  - what
- id: name
  call: '0x38a8a6fd278a2647c5afc440bcaa28f60c7e450f'
  fn: name()(string)
  args: []
  is: BEAN:ONDO Constant Product 2 Well
  says: this Well's own name
  for:
  - what
- id: supply
  call: '0x38a8a6fd278a2647c5afc440bcaa28f60c7e450f'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: this Well's LP supply is zero at the block
  for:
  - evidence-2
  - what
- id: well
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: src/Well.sol
  line: 35
  has: ERC20PermitUpgradeable
  says: Well inherits the permit extension
  for:
  - what
- id: permit-recover
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: ECDSAUpgradeable.recover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: signer == owner
  says: permit requires the recovered signer to be the owner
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
  says: a holder sets an allowance by a direct call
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
- who: r-38a8a6fd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:ONDO Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state (LP supply at the block: 0). The LP token''s permit
    accepts only the holder''s ECDSA signature, no ERC-1271; approve works directly, so a holder with real code
    loses only the shortcut. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees;
    the family''s first card is on clone 0xbea0e112. The shortcut recipe left it to a reader (an idle copy).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The clone delegate-calls the verified Well implementation, whose OpenZeppelin permit accepts only an ECDSA signature by the owner while approve stays open by direct call; every claim is backed by a check that passed again on the node. PQ-19, migration-notice, INFORMATIONAL and liveness follow the rules."
  claims: "c5554e8276fd3c02d06844b302193937e792027ff366753379024d51ca74bde9"
related: []
---

## What happens

This Basin Well (BEAN:ONDO) runs the shared Well code by delegate call, with its own LP token. Its permit accepts only the holder's ECDSA signature; a holder whose account takes real code must call approve itself. An EIP-7702 delegation keeps working. Its LP supply is zero at this block.

## Evidence

- [permit](https://etherscan.io/address/0xba510e11eeb387fad877812108a3406ca3f43a4b#code) recovers the signer with ECDSA and requires it to be the owner, with no ERC-1271 path.
- [This Well](https://etherscan.io/address/0x38a8a6fd278a2647c5afc440bcaa28f60c7e450f#code) delegate-calls that code and reports an LP supply of zero.

## Reviewer notes

### Mechanism

The address is a 352-byte clone whose code delegate-calls Well implementation 0xba510e11 with its own storage. Well inherits ERC20PermitUpgradeable: permit hashes the EIP-712 message, recovers the signer with ECDSA.recover and reverts unless it equals owner (lines 71-72). Under EIP-8151 a holder whose account has real code recovers nothing, so permit fails for it; approve (ERC20Upgradeable lines 141-143) lets the holder set the allowance by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: lines 71-72 compare the recovered address with owner only.
- Ruled out: the other 32 Well clones of the Aquifer are separate rows with their own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
