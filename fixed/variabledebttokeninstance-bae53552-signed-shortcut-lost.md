---
id: variabledebttokeninstance-bae53552-signed-shortcut-lost
format: 2
title: 'Aave AAVE debt token: signed credit delegation stops for real-code accounts'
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
  address: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  name: VariableDebtTokenInstance
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0xb27c52c7f84819e3157993489741cb60786ae330#code
  proxy_of: '0xb27c52c7f84819e3157993489741cb60786ae330'
  copies: 35
  family: a630078ea4e1cbe9b977fb1a8262cd0b
  upgradeable: 'yes'
  admin: '0x64b761d848206f447fe2dd461b0c635ec39ebb27'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4356
impact: liveness
action: Tell delegators whose accounts take real code to call approveDelegation; delegationWithSig stops for them,
  an EIP-7702 delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b27c52c7f84819e3157993489741cb60786ae330'
  says: the proxy runs the VariableDebtTokenInstance code at 0xb27c52c7
  for:
  - what
- id: name
  call: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  fn: name()(string)
  is: Aave Ethereum Variable Debt AAVE
  says: the token is Aave's Ethereum variable debt token for AAVE
  for:
  - what
- id: underlying
  call: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  says: its underlying asset is the AAVE token
  for:
  - what
- id: pool
  call: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  fn: POOL()(address)
  is: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  says: its pool is Aave V3's Ethereum pool 0x87870bca
  for:
  - notes
- id: reserve-vdt
  call: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  fn: getReserveVariableDebtToken(address)(address)
  args:
  - '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  is: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  says: the pool names this proxy the AAVE reserve's variable debt token
  for:
  - what
- id: config
  call: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  is: '7237005577332262213973186568751985094729963302392921186752097983862108330740'
  says: 'AAVE reserve config 0x1000...011229fe1db01af4: bit 56 (active) set; bits 57, 58, 60 (frozen, borrowing,
    paused) clear'
  for:
  - what
- id: config-bits
  source: '0xb27c52c7f84819e3157993489741cb60786ae330'
  file: lib/aave-v3-origin/src/contracts/protocol/libraries/types/DataTypes.sol
  lines:
  - 86
  - 90
  has: '//bit 58: borrowing is enabled'
  says: bit 56 marks the reserve active, 57 frozen, 58 borrowing enabled, 60 paused
  for:
  - what
- id: supply
  call: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  fn: totalSupply()(uint256)
  is: '0'
  says: no AAVE variable debt is outstanding at the block
  for:
  - what
- id: sig-recover
  source: '0xb27c52c7f84819e3157993489741cb60786ae330'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 72
  has: require(delegator == ECDSA.recover(digest, v, r, s), Errors.InvalidSignature());
  says: delegationWithSig requires the ECDSA-recovered address to equal the named delegator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-nonzero
  source: '0xb27c52c7f84819e3157993489741cb60786ae330'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 59
  has: require(delegator != address(0), Errors.ZeroAddressNotValid());
  says: the delegator cannot be the zero address
  for:
  - notes
- id: sig-approve
  source: '0xb27c52c7f84819e3157993489741cb60786ae330'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 73
  - 74
  has: _approveDelegation(delegator, delegatee, value);
  says: a valid signature sets the delegator's borrow allowance for the delegatee
  for:
  - evidence-1
  - what
- id: direct
  source: '0xb27c52c7f84819e3157993489741cb60786ae330'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 40
  - 41
  has: _approveDelegation(_msgSender(), delegatee, amount);
  says: approveDelegation sets the caller's own borrow allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xb27c52c7f84819e3157993489741cb60786ae330'
  file: lib/aave-helpers/lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: an empty recovery is an invalid signature, and recover then reverts
  for:
  - action
  - justification
  - what
- id: mint-allowance
  source: '0xb27c52c7f84819e3157993489741cb60786ae330'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/VariableDebtToken.sol
  lines:
  - 83
  - 113
  has: _decreaseBorrowAllowance(
  says: when the pool mints debt on behalf of another account, the borrow allowance is spent
  for:
  - what
- id: no-1271
  bytecode: '0xb27c52c7f84819e3157993489741cb60786ae330'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb27c52c7f84819e3157993489741cb60786ae330'
  has: 20c13b0b
  absent: true
  says: the implementation's code has no legacy ERC-1271 selector
  for:
  - what
- id: admin-bytes
  bytecode: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  has: 64b761d848206f447fe2dd461b0c635ec39ebb27
  says: the proxy's immutable admin is in its runtime code
  for:
  - admin
  - upgradeable
- id: admin-call
  call: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  fn: admin()(address)
  from: '0x64b761d848206f447fe2dd461b0c635ec39ebb27'
  is: '0x64b761d848206f447fe2dd461b0c635ec39ebb27'
  says: called by 0x64b761d8, the proxy answers as its admin
  for:
  - admin
  - upgradeable
- id: upgrade-src
  source: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  file: '@aave/core-v3/contracts/protocol/libraries/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol'
  line: 56
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the proxy's code
  for:
  - upgradeable
- id: configurator
  call: '0x2f39d218133afab8f2b819b1066c7e434ad94e9e'
  fn: getPoolConfigurator()(address)
  is: '0x64b761d848206f447fe2dd461b0c635ec39ebb27'
  says: the admin is Aave V3's pool configurator, as the addresses provider names it
  for:
  - admin
- id: provider-pool
  call: '0x2f39d218133afab8f2b819b1066c7e434ad94e9e'
  fn: getPool()(address)
  is: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  says: this addresses provider's pool is 0x87870bca
  for:
  - notes
- id: borrow-index
  call: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  fn: getReserveNormalizedVariableDebt(address)(uint256)
  args:
  - '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  is: '1000000000000000000000000000'
  says: 'the AAVE variable borrow index is exactly 1.0 (RAY): AAVE has never been borrowed on this reserve'
  for:
  - what
- id: no-logs-recent
  logs: '0xbae535520abd9f8c85e58929e0006a2c8b372f74'
  topic: '0xda919360433220e13b51e8c211e490d148e61a3bd53de8c097194e458b97f3e1'
  from: 26437000
  to: 26438999
  count: 0
  says: no BorrowAllowanceDelegated in the last 2,000 blocks to the block (the refuter's 2,000-block reads over
    25,791,000-26,438,999 found no ...
  for:
  - what
- id: withdraw-tx
  tx: '0xa725cb78f9b6ed5d161e8497cce2b9c7cf0f8876bb7caa33fa78844ef8f65d21'
  to: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  ok: true
  says: the token's last touch in the window (block 26,438,664) is an AAVE withdrawal sent to the pool, which reads
    the debt token
  for:
  - what
- id: cfg-impl
  storage: '0x64b761d848206f447fe2dd461b0c635ec39ebb27'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ff42ce30054dce7dc7c1282a9a497aa58eabce99'
  says: the pool configurator runs implementation 0xff42ce30
  for:
  - what
- id: cfg-borrowing
  selector: '0xff42ce30054dce7dc7c1282a9a497aa58eabce99'
  fn: setReserveBorrowing(address,bool)
  says: the pool configurator can turn a reserve's borrowing on
  for:
  - what
- id: team
  source: '0xb27c52c7f84819e3157993489741cb60786ae330'
  file: lib/aave-v3-origin/src/contracts/instances/VariableDebtTokenInstance.sol
  line: 8
  has: '@title Aave ERC20 VariableDebtToken Instance'
  says: the implementation is Aave's variable debt token
  for:
  - notes
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bae53552, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: state the dormancy and who can restart it. Replace with: ''AAVE borrowing is off at the
    block and AAVE has never been borrowed here (its variable borrow index is still exactly 1.0); the token emitted
    no event, so no delegation, in the 90 days to the block, and its 4,356 transactions are the pool reading it
    during AAVE supplies and withdrawals. Aave''s pool configurator can turn borrowing on (setReserveBorrowing),
    and delegations would matter again.'' (checks: getReserveNormalizedVariableDeb (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aave V3 variableDebtEthAAVE proxy: delegationWithSig ECDSA only beside approveDelegation; AAVE
    borrowing off and never used (index 1.0), no delegation in the window, the pool reads it on supplies; the configurator
    can enable borrowing, so dormant. LOW -> INFORMATIONAL PQ-19, liveness. Refuter''s dormancy rewrite applied
    by the reader with its checks; resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: line 8 of VariableDebtTokenInstance.sol in the verified source reads \"@title Aave ERC20 VariableDebtToken Inst"
  claims: "5d412a1d77b3b3b9679bf28348edcbc454f951a6d13f5fbc0ce81fac499bed9d"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: aave: VariableDebtTokenInstance.sol:8 reads \"@title Aave ERC20 VariableDebtToken Instance\"; all 27 checks and the header facts hold on the node"
  claims: "ebcc2460c1ddb8380f692f130e1289897dd966b40878dcf167b37a5e7f5a9e44"
related: []
---

## What happens

The AAVE variable debt token gives borrowing power by signed delegationWithSig or by approveDelegation. A delegator with real code loses the signed path; approveDelegation still works. AAVE borrowing is off and was never used here; no delegation in the 90 days; the configurator can turn it on.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0xb27c52c7f84819e3157993489741cb60786ae330#code) requires the ECDSA-recovered address to be the named delegator; approveDelegation sets the caller's own allowance.

## Reviewer notes

### Mechanism

The proxy runs VariableDebtTokenInstance at 0xb27c52c7 (EIP-1967 slot), and Aave V3's Ethereum pool 0x87870bca names it the AAVE reserve's variable debt token. delegationWithSig (DebtTokenBase.sol lines 50-75) requires a non-zero delegator and an unexpired deadline, hashes the EIP-712 DelegationWithSig struct with the delegator's nonce, requires OpenZeppelin ECDSA.recover to return the delegator named in the call, bumps the nonce and sets the borrow allowance. ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol lines 148-150, 169-173), so under EIP-8151 the call reverts for a delegator whose account has real code; an EIP-7702 delegation still recovers. approveDelegation (lines 40-42) sets the caller's own allowance with no signature, so the same act stays open. The allowance is spent only when the pool mints debt on behalf of the delegator (VariableDebtToken.sol lines 77-118). At the block the AAVE reserve is active, not frozen or paused, but borrowing (bit 58) is off and the token's total supply is 0, so no delegated borrow can happen until Aave governance turns AAVE borrowing on. The proxy's immutable admin is the pool configurator 0x64b761d8, which can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999; 35 addresses run this code.
- Ruled out: an ERC-1271 path for a delegator with code: delegationWithSig calls only ECDSA.recover (line 72), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: OpenZeppelin ECDSA uses Solidity's ecrecover, which forwards all but 1/64 of the remaining gas, no fixed gas amount.
- Ruled out: a path closed for good: AAVE borrowing is off, but the pool configurator (governance) can turn it on and delegationWithSig still sets allowances today, so the card states the state instead.
- Ruled out: the study's replay 0xa116c472c421c05b27c1ce82e2f9456480759a0431a2ed2b1a53519fb7a4f24f: it was sent to 0xbee162fa5ae892be74f3f3e01c23da89adbccccc, not to this address, and its run with an EIP-7702 delegation at the signer also fails, so it shows nothing about this check; not cited.
- Ruled out: copies: 35 debt-token proxies run this code, among them reserves where borrowing is on; they are this family's copies and are left to the copy rows.
- Team: line 8 of VariableDebtTokenInstance.sol in the verified source reads "@title Aave ERC20 VariableDebtToken Instance", and Aave V3's Ethereum pool names this address (Mechanism).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
