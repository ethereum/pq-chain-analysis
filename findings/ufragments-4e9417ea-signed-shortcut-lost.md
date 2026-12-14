---
id: ufragments-4e9417ea-signed-shortcut-lost
format: 2
title: UFragments holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The permit accepts only an ECDSA signature, and initialize is open, so the path opens without a holder
  migrating.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e9417eabbb17a5a4a0a97c040c02423eb5a0173'
  name: UFragments
  code: verified
  code_url: https://etherscan.io/address/0x4e9417eabbb17a5a4a0a97c040c02423eb5a0173#code
  copies: 3
  family: 4c5620af21f128158b5a3d718946c285
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x4e9417eabbb17a5a4a0a97c040c02423eb5a0173'
  file: contracts/UFragments.sol
  line: 387
  has: require(owner == ecrecover(digest, v, r, s));
  says: the permit signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x4e9417eabbb17a5a4a0a97c040c02423eb5a0173'
  file: contracts/UFragments.sol
  line: 387
  has: require(owner == ecrecover(digest, v, r, s));
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x4e9417eabbb17a5a4a0a97c040c02423eb5a0173'
  file: contracts/UFragments.sol
  line: 319
  has: function approve(address spender, uint256 value) external override returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - what
- id: open-path
  source: '0x4e9417eabbb17a5a4a0a97c040c02423eb5a0173'
  file: contracts/UFragments.sol
  line: 147
  has: function initialize(address owner_) public override initializer {
  says: anyone can set the token up at this address
  for:
  - evidence-2
  - justification
  - what
- id: no-owner
  call: '0x4e9417eabbb17a5a4a0a97c040c02423eb5a0173'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set here
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e9417ea, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UFragments requires owner == ecrecover(digest, v, r, s) in its permit and approve writes the
    caller''s allowance. PQ-19 migration notice, severity moved from the study''s LOW to INFORMATIONAL. The refuter
    agreed: the address is its own deployment, slot 0 is zero so initialize is open and sets the 50M supply to the
    initializer, and permit has no ERC-1271 path.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: UFragments requires owner == ecrecover(digest, v, r, s) at line 387, approve (line 319) grants the caller's allowance, and initialize (line 147) is open here."
  claims: "50f6765b41cdce1806b928819db2b4b493efd134acd0105d1cb70951fe854678"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner in the call. No supply exists and the owner is zero, but initialize is public, so anyone can set the token up and mint; a migrated holder then loses permit, while approve works.

## Evidence

- [UFragments.sol](https://etherscan.io/address/0x4e9417eabbb17a5a4a0a97c040c02423eb5a0173#code) requires the permit signature to recover to the owner named in the call.
- [UFragments.sol](https://etherscan.io/address/0x4e9417eabbb17a5a4a0a97c040c02423eb5a0173#code) leaves initialize public with its initializer guard unset here.

## Reviewer notes

### Mechanism

UFragments.permit (lines 368-395) builds the EIP-712 digest and requires owner == ecrecover(digest, v, r, s) at line 387. approve (line 319) writes _allowedFragments[msg.sender][spender] with no signature. At this address the owner is the zero address and totalSupply is 0 at the block, and initialize (line 147) is public with the initializer modifier, so anyone can set the token up and become its owner, who can mint (line 401).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the comparison is ecrecover against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve (line 319) grants the same allowance from the caller.
- Ruled out: a closed address: initialize (line 147) is public and the owner is unset here.
- Ruled out: a live path at the block: no supply exists here, so the card states the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
