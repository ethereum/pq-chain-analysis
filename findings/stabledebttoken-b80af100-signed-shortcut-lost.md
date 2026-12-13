---
id: stabledebttoken-b80af100-signed-shortcut-lost
format: 2
title: 'Sixpence USDC stable debt token: signed credit delegation lost for real code'
status: confirmed
severity: INFORMATIONAL
justification: A delegator whose account takes real code loses only the signed path; approveDelegation still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb80af10082c304ea2f0591647a532fb94f6d8842'
  name: StableDebtToken
  project: sixpence
  code: verified
  code_url: https://etherscan.io/address/0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea#code
  proxy_of: '0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea'
  copies: 256
  family: 388deafd397575f4575a24bbd21f55ae
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell delegators who move their accounts to real code to set borrow allowances by calling approveDelegation.
evidence_level: source
checks:
- id: ecrecover
  source: '0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea'
  file: '@aave/core-v3/contracts/protocol/tokenization/base/DebtTokenBase.sol'
  line: 65
  has: require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: delegationWithSig accepts only a signature whose ECDSA recovery equals the delegator
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea'
  file: '@aave/core-v3/contracts/protocol/tokenization/base/DebtTokenBase.sol'
  lines:
  - 38
  - 40
  has: _approveDelegation(_msgSender(), delegatee, amount);
  says: approveDelegation sets the same borrow allowance for the caller without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: spend
  source: '0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea'
  file: '@aave/core-v3/contracts/protocol/tokenization/StableDebtToken.sol'
  lines:
  - 132
  - 134
  has: _decreaseBorrowAllowance(onBehalfOf, user, amount);
  says: a stable-rate borrow on behalf of another user spends that user's borrow allowance
  for:
  - what
- id: name
  call: '0xb80af10082c304ea2f0591647a532fb94f6d8842'
  fn: name()(string)
  is: Sixpence Sixpence Stable Debt USDC
  says: the token names itself as Sixpence's stable debt USDC
  for:
  - project
  - what
- id: pool
  call: '0xb80af10082c304ea2f0591647a532fb94f6d8842'
  fn: POOL()(address)
  is: '0xCE476872AEAd3b5F4A9e712065F3f1deDfDbB306'
  says: the token belongs to pool 0xCE47...B306
  for:
  - what
- id: reserve
  call: '0xce476872aead3b5f4a9e712065f3f1dedfdbb306'
  fn: getConfiguration(address)(uint256)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: '379853410758302483952366733275734316373503116582720'
  says: the USDC reserve is active, not paused, with borrowing and stable borrowing enabled (bits 56, 58, 59 set;
    60 clear)
  for:
  - what
- id: supply
  call: '0xb80af10082c304ea2f0591647a532fb94f6d8842'
  fn: totalSupply()(uint256)
  is: '0'
  says: no stable debt is outstanding at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b80af100, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This proxy is Sixpence''s USDC stable debt token,
    a fork of Aave v3 named on chain; delegationWithSig recovers the delegator with ECDSA and has no ERC-1271 path,
    while approveDelegation sets the same allowance directly. It breaks only if a delegator moves its own account
    to code, so the old LOW becomes an INFORMATIONAL migration notice. The path is dormant (debt supply 0, reserve
    never updated) but not closed. The refuter agreed; it noted the proxy is upgradeable by the pool configurator,
    which the card leaves as the scaffold read it.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: delegationWithSig requires ecrecover==delegator (DebtTokenBase.sol:65, no ERC-1271) beside direct approveDelegation (38-40); node checks (name, pool, reserve bits 56/58/59, supply 0) all ok"
  claims: "1cf248fd3bd1037404df22834c870d744ef37d937e050325cf42dc50356120e8"
related: []
---

## What happens

This token records stable-rate USDC debt in the Sixpence pool and lets a user allow another address to borrow for it. delegationWithSig needs the user's ECDSA signature, which fails once the account takes real code; approveDelegation still works. It holds no debt at the block.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0xa9034ef591acfab9b92aa7ac8ed3286eddf489ea#code) requires the recovered address to equal the delegator; approveDelegation sets the same allowance for the caller.

## Reviewer notes

### Mechanism

The address is an Aave v3 style proxy whose implementation is StableDebtToken revision 1. delegationWithSig (DebtTokenBase, lines 43-68) builds an EIP-712 digest over delegatee, value, nonce and deadline and requires ecrecover(digest, v, r, s) == delegator (line 65), then calls _approveDelegation. approveDelegation (lines 38-40) calls the same _approveDelegation for msg.sender with no signature. The pool spends the allowance in mint (StableDebtToken lines 132-134) when a stable-rate borrow is made on behalf of another user. The pool 0xCE47...B306 lists this token as the stable debt token of USDC, and that reserve's configuration has stable borrowing enabled (bit 59), active and not paused; the pool reports revision 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 256 addresses run this code.
- Ruled out: an ERC-1271 path for a delegator with code: DebtTokenBase has none; line 65 compares the ecrecover result directly.
- Ruled out: a failure with nobody migrating: the recovery uses Solidity's ecrecover, which forwards all gas, and the study lists no replay for this code.
- Ruled out: unused implementation: this proxy is initialized (name and pool read back) and the pool lists it as USDC's stable debt token; its totalSupply is 0 and the USDC reserve's lastUpdateTimestamp is 0, so the path is dormant, not closed.
- Ruled out: other copies of this code (256 addresses) are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
