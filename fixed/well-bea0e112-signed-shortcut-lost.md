---
id: well-bea0e112-signed-shortcut-lost
format: 2
title: BEAN:WETH Well LP permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed permit; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbea0e11282e2bb5893bece110cf199501e872bad'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0xbea0e11282e2bb5893bece110cf199501e872bad#code
  copies: 1
value:
  usd: 3153
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call instead of a permit once your account takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xbea0e11282e2bb5893bece110cf199501e872bad'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls the Well implementation with all remaining gas
  for:
  - name
  - what
- id: lp-name
  call: '0xbea0e11282e2bb5893bece110cf199501e872bad'
  fn: name()(string)
  is: BEAN:WETH Constant Product 2 Well
  says: the LP token's name at this address
  for:
  - what
- id: supply
  call: '0xbea0e11282e2bb5893bece110cf199501e872bad'
  fn: totalSupply()(uint256)
  is: '170403826728178394648'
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
- who: r-bea0e112, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:WETH Constant Product 2 Well) of verified Well implementation 0xba510e11,
    run by delegate call with its own state and LP supply: the LP token''s permit accepts only the holder''s ECDSA
    signature, no ERC-1271; approve works directly, so a holder with real code loses only the shortcut. Re-rated
    from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees. The richest clone of its family
    by priced tokens; the other clones are rows of their own.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back the clone of the verified Well implementation, its ECDSA-only permit (signer == owner, no ERC-1271) and the signature-free approve; PQ-19, migration-notice, INFORMATIONAL and the action follow the rules, and the EIP-7702 remark matches the category rule."
  claims: "80152f1c22feeea752c7d44a043b14074bf1f9c2a5f93558c3c7bc388144dc98"
related: []
---

## What happens

This Basin Well's LP token, BEAN:WETH Constant Product 2 Well, lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and a direct approve call still works.

## Evidence

- [permit](https://sourcify.dev/server/repo-ui/1/0xba510e11eeb387fad877812108a3406ca3f43a4b) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The address is a 352-byte clone that delegate-calls the Well implementation 0xba510e11eeb387fad877812108a3406ca3f43a4b with its own state. Well inherits ERC20PermitUpgradeable. permit (lines 56-74) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover, which calls the ecrecover builtin with all gas, requires signer == owner and approves. approve (ERC20Upgradeable lines 141-143) does the same for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares the recovered address with owner only (lines 71-72).
- Ruled out: a fixed gas amount: ECDSAUpgradeable uses the ecrecover builtin (line 139), which forwards all gas.
- Ruled out: an unused address: the clone has its own LP supply of 170403826728178394648 at the block.
- Ruled out: other clones of the same implementation are separate addresses and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
