---
id: variabledebttoken-36d4a100-signed-shortcut-lost
format: 2
title: 'COINon debt token: signed credit delegation stops for real-code accounts'
status: confirmed
severity: INFORMATIONAL
justification: Only a delegator that moves its account to real code loses the signed path; approveDelegation stays
  open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36d4a100a2ecb515be241af12f47daa66a86bdd1'
  name: VariableDebtToken
  code: verified
  code_url: https://etherscan.io/address/0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15#code
  proxy_of: '0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15'
  copies: 1
  upgradeable: 'yes'
  admin: '0x88ccebc862b747fc7cedf5c8be5617981074198b'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell delegators whose accounts take real code to call approveDelegation; an EIP-7702 delegation keeps the
  signed path.
evidence_level: source
checks:
- id: impl
  storage: '0x36d4a100a2ecb515be241af12f47daa66a86bdd1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000df7427cd2d104ec6c452aaeac7b13b1addb2d15'
  says: the proxy runs the VariableDebtToken code at 0x0df7427c
  for:
  - notes
- id: name
  call: '0x36d4a100a2ecb515be241af12f47daa66a86bdd1'
  fn: name()(string)
  is: Aave Ethereum Variable Debt COINon
  says: the token is a variable debt token for COINon
  for:
  - what
- id: reserve
  call: '0x79ce41b840667e42fa518cb5c39cab9587862315'
  data: '0x35ea6a75000000000000000000000000f042cfa86cf1d598a75bdb55c3507a1f39f9493b'
  is: '0x0000000000000000000000000000000026a00000013503e805122cec157c11940000000000000000000000000000000000000000033b54346fa394b2a7b3f58b0000000000000000000000000000000000000000000000053f621653104c68950000000000000000000000000000000000000000033c7bcc02761fe4f6ebeeb2000000000000000000000000000000000000000000001b63fec8d17aeafc9bb30000000000000000000000000000000000000000004a8da1c57cdd0584fc9bb3000000000000000000000000000000000000000000000000000000006add49eb0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000c1888b52c4123f08f98c9d89560a1f149c15ff760000000000000000000000000ad4c33918b51f5419b1826d8e71e71887b122f100000000000000000000000036d4a100a2ecb515be241af12f47daa66a86bdd100000000000000000000000043ddceb3301813c38b65318ba96b3b1dc3bec7f800000000000000000000000000000000000000000000000000000809ed7054af00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the pool's getReserveData for COINon names this address as the variable debt token (word 10)
  for:
  - what
- id: config
  call: '0x79ce41b840667e42fa518cb5c39cab9587862315'
  fn: getConfiguration(address)(uint256)
  args:
  - '0xf042cfa86cf1d598a75bdb55c3507a1f39f9493b'
  is: '51341431337565952116279945740118921620'
  says: 'COINon reserve config 0x26a0...1194: bits 56 (active) and 58 (borrowing) set; 57 (frozen) and 60 (paused)
    clear'
  for:
  - what
- id: config-bits
  source: '0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15'
  file: '@aave/core-v3/contracts/protocol/libraries/types/DataTypes.sol'
  lines:
  - 43
  - 47
  has: '//bit 58: borrowing is enabled'
  says: bit 56 marks the reserve active, 57 frozen, 58 borrowing enabled, 60 paused
  for:
  - what
- id: supply
  call: '0x36d4a100a2ecb515be241af12f47daa66a86bdd1'
  fn: totalSupply()(uint256)
  is: '77697381496901'
  says: COINon variable debt is outstanding at the block
  for:
  - what
- id: sig-recover
  source: '0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15'
  file: '@aave/core-v3/contracts/protocol/tokenization/base/DebtTokenBase.sol'
  line: 65
  has: require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: delegationWithSig requires the recovered address to equal the named delegator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-nonzero
  source: '0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15'
  file: '@aave/core-v3/contracts/protocol/tokenization/base/DebtTokenBase.sol'
  line: 52
  has: require(delegator != address(0), Errors.ZERO_ADDRESS_NOT_VALID);
  says: the delegator cannot be zero, so an empty recovery never matches
  for:
  - notes
- id: direct
  source: '0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15'
  file: '@aave/core-v3/contracts/protocol/tokenization/base/DebtTokenBase.sol'
  lines:
  - 38
  - 40
  has: _approveDelegation(_msgSender(), delegatee, amount);
  says: approveDelegation sets the caller's own borrow allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: mint-allowance
  source: '0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15'
  file: '@aave/core-v3/contracts/protocol/tokenization/VariableDebtToken.sol'
  lines:
  - 91
  - 101
  has: _decreaseBorrowAllowance(onBehalfOf, user, amount);
  says: debt minted on behalf of a user spends that user's delegated allowance
  for:
  - whose
- id: no-1271
  bytecode: '0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15'
  has: 20c13b0b
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - notes
- id: admin-call
  call: '0x36d4a100a2ecb515be241af12f47daa66a86bdd1'
  fn: admin()(address)
  from: '0x88ccebc862b747fc7cedf5c8be5617981074198b'
  is: '0x88ccebc862b747fc7cedf5c8be5617981074198b'
  says: called by 0x88ccebc8, the proxy answers as its admin
  for:
  - admin
  - upgradeable
- id: upgrade-src
  source: '0x36d4a100a2ecb515be241af12f47daa66a86bdd1'
  file: '@aave/core-v3/contracts/protocol/libraries/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol'
  line: 56
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the proxy's code
  for:
  - upgradeable
- id: configurator
  call: '0x8dc35734add740d36fefb41c057975dd3facff3a'
  fn: getPoolConfigurator()(address)
  is: '0x88ccebc862b747fc7cedf5c8be5617981074198b'
  says: the admin is the pool configurator named by the pool's addresses provider
  for:
  - admin
- id: provider
  call: '0x79ce41b840667e42fa518cb5c39cab9587862315'
  fn: ADDRESSES_PROVIDER()(address)
  is: '0x8dc35734add740d36fefb41c057975dd3facff3a'
  says: the pool's addresses provider is 0x8dc35734
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-36d4a100, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This proxy is the live COINon variable debt token
    of pool 0x79ce41b8, running Aave core-v3 VariableDebtToken 0x0df7427c: delegationWithSig accepts a signature
    only when ecrecover returns the delegator (DebtTokenBase.sol line 65), with no ERC-1271 path, while approveDelegation
    sets the caller''s allowance directly. The reserve is active with borrowing on and debt outstanding. It breaks
    only if a delegator moves its own account to code, so the old LOW becomes an INFORMATIONAL migration notice.
    The author set upgradeable yes and admin to the pool configurator 0x88ccebc8, backed by checks; project stays
    empty since the label and token name disagree. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: delegationWithSig requires ecrecover to equal the named delegator (DebtTokenBase.sol:65) beside direct approveDelegation (lines 38-40); all brief.md checks return ok, fitting PQ-19"
  claims: "d19244ac6f1476a833e9dc408c604fad4392fdcb067d234e5f0319f2ad278693"
related: []
---

## What happens

This is the COINon variable debt token of an Aave V3 pool; it grants borrowing power by signed delegationWithSig or by approveDelegation. A delegator with real code loses the signed path; approveDelegation still works. COINon borrowing is on and debt is outstanding.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0x0df7427cd2d104ec6c452aaeac7b13b1addb2d15#code) requires the ecrecover result to be the named delegator; approveDelegation sets the caller's own allowance.

## Reviewer notes

### Mechanism

The proxy runs VariableDebtToken at 0x0df7427c (EIP-1967 slot). Pool 0x79ce41b8 (market 'Ethereum Edel Market' per its addresses provider) lists this address as the COINon reserve's variable debt token (getReserveData word 10). delegationWithSig (DebtTokenBase.sol lines 43-68) requires a non-zero delegator and an unexpired deadline, hashes the EIP-712 struct with the delegator's nonce, and requires raw ecrecover to equal the delegator (line 65). Under EIP-8151 ecrecover returns zero for an account with real code, so the require fails; an EIP-7702 delegation still recovers. approveDelegation (lines 38-40) sets the caller's own allowance with no signature. The allowance is spent when the pool mints debt on behalf of the delegator (VariableDebtToken.sol lines 91-101). At the block the reserve is active, not frozen or paused, borrowing (bit 58) is on, and the token's total supply is 77,697,381,496,901 (18 decimals). The proxy's immutable admin is the pool configurator 0x88ccebc8, which can upgrade it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a delegator with code: delegationWithSig calls only ecrecover (line 65), and neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards the available gas.
- Ruled out: a path closed for good: the reserve is active with borrowing on at the block.
- Ruled out: the unused copy 0xb7a86117 was removed earlier; this is the live debt token of the reserve.
- Ruled out: a team name: the explorer label and the token name disagree (Spark vs Aave), and the addresses provider names the market 'Ethereum Edel Market'; no check settles which team runs it, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
