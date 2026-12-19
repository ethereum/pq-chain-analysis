---
id: well-4d85060a-signed-shortcut-lost
format: 2
title: BEAN:NEAR Well LP permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses the signed permit; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d85060a13b2a54352aa48a0e1b9e2781fe17f00'
  name: Well
  code: bytecode
  code_url: https://etherscan.io/address/0x4d85060a13b2a54352aa48a0e1b9e2781fe17f00#code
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
  bytecode: '0x4d85060a13b2a54352aa48a0e1b9e2781fe17f00'
  has: 73ba510e11eeb387fad877812108a3406ca3f43a4b5af4
  says: the address delegate-calls the Well implementation with all remaining gas
  for:
  - name
  - what
- id: lp-name
  call: '0x4d85060a13b2a54352aa48a0e1b9e2781fe17f00'
  fn: name()(string)
  is: BEAN:NEAR Constant Product 2 Well
  says: the LP token's name at this address
  for:
  - what
- id: supply
  call: '0x4d85060a13b2a54352aa48a0e1b9e2781fe17f00'
  fn: totalSupply()(uint256)
  is: '0'
  says: the clone's own LP supply is zero at the block
  for:
  - what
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
- id: no-1271
  bytecode: '0xba510e11eeb387fad877812108a3406ca3f43a4b'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation code
  for:
  - notes
- id: reserves-zero
  call: '0x4d85060a13b2a54352aa48a0e1b9e2781fe17f00'
  fn: getReserves()(uint256[])
  is:
  - '0'
  - '0'
  says: both reserves are empty
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4d85060a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: The Well is empty at the block (LP totalSupply 0, both reserves 0): no holder exists; the card
    should state this dormancy instead of describing holders as if any held LP. (the card was edited after this
    answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Basin Well clone (BEAN:NEAR Constant Product 2 Well) made by Aquifer 0xba51aaaa; it delegate-calls
    verified Well implementation 0xba510e11 with its own state. The LP token''s permit accepts only the holder''s
    ECDSA signature, no ERC-1271; approve works directly. Re-rated from LOW to INFORMATIONAL PQ-19, as the author
    found. The refuter''s objection is taken: the card now says the Well is empty at the block (no LP tokens, no
    reserves); it stays filed, as every address found is (the owner, 2026-12-07).'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that passed on the node: the clone delegate-calls Well, permit recovers with ECDSA and has no ERC-1271 path, direct approve exists, and supply and reserves are zero. PQ-19 migration notice at INFORMATIONAL with liveness impact and a direct-approve action follows the rules."
  claims: "25cd9f5bb6305ce5c824c91ea2b25b7f295c7ace6733f674ee895dd4d83a5ec6"
related: []
---

## What happens

This Basin Well's LP token, BEAN:NEAR Constant Product 2 Well, takes an ECDSA-signed permit from a holder. A holder with real code loses permit; an EIP-7702 delegation keeps working, and a direct approve still works. The Well is empty at the block: no LP tokens and no reserves.

## Evidence

- [permit](https://sourcify.dev/server/repo-ui/1/0xba510e11eeb387fad877812108a3406ca3f43a4b) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.

## Reviewer notes

### Mechanism

The address is a 352-byte clone that delegate-calls the Well implementation 0xba510e11eeb387fad877812108a3406ca3f43a4b with its own state (LP supply 0 at the block). Well inherits ERC20PermitUpgradeable. permit (lines 56-74) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover, which calls the ecrecover builtin with all gas, requires signer == owner and approves. approve (ERC20Upgradeable lines 141-143) does the same for the caller with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit compares the recovered address with owner only (lines 71-72).
- Ruled out: a fixed gas amount: ECDSAUpgradeable uses the ecrecover builtin, which forwards all gas.
- Ruled out: other clones of the same implementation are separate addresses and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
