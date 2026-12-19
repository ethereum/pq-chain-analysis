---
id: nftmarketplace-c731d111-rotate-signer-before-migrating
format: 2
title: Trade signer role holders must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Trades rely on a role holder's ECDSA key; the admin role holder can grant the roles to another account
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  name: NFTMarketplace
  code: verified
  code_url: https://etherscan.io/address/0xc731d111023b11eb39606b672be35f20c6d88af1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant both roles to a new account, then revoke them from the current holder, before it moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 14
  has: contract NFTMarketplace is
  says: the contract declaration
  for:
  - name
- id: fn
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 658
  has: function _validateTrade(
  says: the signature check function header
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 685
  has: address signer = ecrecover(
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: roles
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 695
  has: hasRole(DEFAULT_ADMIN_ROLE, signer) ||
  says: the recovered account is tested for the admin role (and the operator role on the next line)
  for:
  - evidence-1
  - what
- id: grant
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole is guarded by the role's admin role
  for:
  - action
  - justification
- id: revoke
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole is guarded by the role's admin role
  for:
  - action
- id: gadmin
  logs: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 15140588
  to: 15140588
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  has: 42e1284fb1162adff8d6beae903347ccdaea209e
  says: the admin role was granted to this account in block 15140588
  for:
  - what
- id: gop
  logs: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 15140588
  to: 15140588
  topics:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  has: 42e1284fb1162adff8d6beae903347ccdaea209e
  says: the operator role was granted to this account in block 15140588
  for:
  - what
- id: admin
  call: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x42e1284fb1162adff8d6beae903347ccdaea209e'
  is: true
  says: the account holds the admin role at the block
  for:
  - action
  - justification
  - what
- id: op
  call: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x42e1284fb1162adff8d6beae903347ccdaea209e'
  is: true
  says: the account holds the operator role at the block
  for:
  - what
- id: adminrole
  call: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role's admin role is the admin role
  for:
  - action
  - justification
- id: oprole
  call: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role's admin role is the admin role
  for:
  - action
- id: code
  code: '0x42e1284fb1162adff8d6beae903347ccdaea209e'
  is: empty
  says: the account has no code
  for:
  - what
- id: nonce
  nonce: '0x42e1284fb1162adff8d6beae903347ccdaea209e'
  is: 26
  says: the account has sent 26 transactions
  for:
  - what
- id: paused
  call: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  fn: paused()(bool)
  args: []
  is: false
  says: paused reads false
  for:
  - what
- id: fcoins
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 287
  has: function tradeForCoins(
  says: the function header
  for:
  - what
- id: ccoins
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 299
  has: canPerformTrade(
  says: tradeForCoins calls canPerformTrade
  for:
  - what
- id: ftokens
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 379
  has: function tradeForTokens(
  says: the function header
  for:
  - what
- id: ctokens
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 392
  has: canPerformTrade(
  says: tradeForTokens calls canPerformTrade
  for:
  - what
- id: fcpt
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 474
  has: function canPerformTrade(
  says: the function header
  for:
  - what
- id: vcall
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 508
  has: _validateTrade(
  says: canPerformTrade requires the result of _validateTrade
  for:
  - what
- id: opdef
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 23
  has: bytes32 public constant OPERATOR_ROLE = keccak256("OPERATOR_ROLE");
  says: OPERATOR_ROLE is defined
  for:
  - evidence-1
  - justification
  - what
- id: oprecover
  source: '0xc731d111023b11eb39606b672be35f20c6d88af1'
  file: contracts/NFTMarketplace.sol
  line: 696
  has: hasRole(OPERATOR_ROLE, signer);
  says: the recovered account is tested for OPERATOR_ROLE
  for:
  - evidence-1
  - justification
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
- who: r-0xc731d111, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Trades rely on a role holder''s ECDSA key; the admin role holder can grant
    the roles to another account first.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing check: source lines for the ecrecover path and role tests, logs for the grants, calls for roles, admin roles and paused, code and nonce reads. Rule 6 is met: the card states the pause guard it read and the holder state, and no role grants after block 15140588 are claimed."
  claims: "bb3125a0a31ab3d2a1ae7ead15e1e91b327923fde050763f50cc166478c184d5"
related: []
---

## What happens

tradeForCoins and tradeForTokens call canPerformTrade, which needs an ECDSA signature recovering to an account holding the admin or operator role. A RoleGranted log in block 15140588 grants both roles to one account; it holds both now, has no code and has sent 26 transactions. Paused reads false.

## Evidence

- [_validateTrade](https://etherscan.io/address/0xc731d111023b11eb39606b672be35f20c6d88af1#code) recovers the signer with ecrecover and tests the two roles.

## Reviewer notes

### Mechanism

ecrecover and roles: checks ecrecover, roles. Entry: fcoins, ccoins, ftokens, ctokens, fcpt, vcall. Role holder: gadmin, gop, admin, op, code, nonce. Rotation: grant, revoke, adminrole, oprole.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Role grants in blocks after 15140588 were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
