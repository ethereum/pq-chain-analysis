---
id: stabledebttokeninstance-57a99422-signed-shortcut-lost
format: 2
title: 'EtherFi weETH stable debt: signed delegation lost for accounts with real code'
status: confirmed
severity: INFORMATIONAL
justification: A delegator whose account takes real code loses only the signed path; approveDelegation still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  name: StableDebtTokenInstance
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0xb53f0547722ae5fa5b433a7acc44571ad68cedaa#code
  proxy_of: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  copies: 1
  admin: '0x8438f4d29d895d75c86bdc25360c25ef0607e65d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell delegators whose accounts take real code to call approveDelegation; delegationWithSig stops for them,
  an EIP-7702 delegation keeps it.
evidence_level: source
checks:
- id: impl
  storage: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000b53f0547722ae5fa5b433a7acc44571ad68cedaa'
  says: the proxy runs the StableDebtTokenInstance code at 0xb53f0547
  for:
  - what
- id: name
  call: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  fn: name()(string)
  is: Aave Ethereum EtherFi Stable Debt weETH
  says: the token names itself Aave Ethereum EtherFi Stable Debt weETH
  for:
  - evidence-2
  - project
  - what
- id: underlying
  call: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  fn: UNDERLYING_ASSET_ADDRESS()(address)
  is: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  says: its underlying asset is weETH at 0xCd5fE23C
  for:
  - evidence-2
  - what
- id: pool
  call: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  fn: POOL()(address)
  is: '0x0aa97c284e98396202b6a04024f5e2c65026f3c0'
  says: its pool is 0x0AA97c284e98396202b6A04024F5E2c65026F3c0
  for:
  - evidence-2
  - what
- id: reserve
  call: '0x0aa97c284e98396202b6a04024f5e2c65026f3c0'
  fn: getReserveData(address)((uint256,uint128,uint128,uint128,uint128,uint128,uint40,uint16,address,address,address,address,uint128,uint128,uint128))
  args:
  - '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  is:
  - 7237005577332262213973186568751985011653296642585415770525784907367464574584
  - 1000002131081530318762840784
  - 0
  - 1000000000000000000000000000
  - 0
  - 0
  - 1781665451
  - 0
  - '0xbe1F842e7e0afd2c2322aae5d34bA899544b29db'
  - '0x57A994227592652D58BBF3D52e34261dF8b354D0'
  - '0x16264412CB72F0d16A446f7D928Dd0D822810048'
  - '0xC16666b7FF197427BD255E6961A5F99cfb3A6059'
  - 0
  - 0
  - 0
  says: the pool's reserve data for weETH lists this proxy as its stable debt token
  for:
  - evidence-2
  - what
- id: config
  call: '0x0aa97c284e98396202b6a04024f5e2c65026f3c0'
  fn: getConfiguration(address)(uint256)
  args:
  - '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  is: '7237005577332262213973186568751985011653296642585415770525784907367464574584'
  says: the weETH reserve is active, not frozen or paused, with borrowing (bit 58) and stable borrowing (bit 59)
    off
  for:
  - evidence-2
  - what
- id: config-bits
  source: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  file: src/core/contracts/protocol/libraries/types/DataTypes.sol
  lines:
  - 84
  - 88
  has: '//bit 56: reserve is active //bit 57: reserve is frozen //bit 58: borrowing is enabled //bit 59: stable
    rate borrowing enabled //bit 60: asset is paused'
  says: bit 56 marks a reserve active, 57 frozen, 58 borrowing, 59 stable borrowing and 60 paused
  for:
  - evidence-2
  - what
- id: sig-fn
  source: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  file: src/core/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 43
  has: function delegationWithSig(
  says: delegationWithSig is the signed credit delegation entry point
  for:
  - what
- id: ecrecover
  source: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  file: src/core/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 65
  has: require(delegator == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: delegationWithSig accepts only a signature whose ecrecover result equals the delegator
  for:
  - evidence-1
  - justification
  - what
- id: sig-set
  source: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  file: src/core/contracts/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 66
  - 67
  has: _nonces[delegator] = currentValidNonce + 1; _approveDelegation(delegator, delegatee, value);
  says: a valid signature bumps the delegator's nonce and sets the borrow allowance
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  file: src/core/contracts/protocol/tokenization/base/DebtTokenBase.sol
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
- id: valid
  call: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xd0a7bd36ed81f6ac698e916bb037a84b9cb69860'
  - '0x000000000000000000000000000000000000dead'
  - '1000000000000000000'
  - '4102444800'
  - '27'
  - '0xa8ed203df0713251435181c079181e97ba5deab2d169623b2474dc89c9c9eaf8'
  - '0x20741274100bbc339e869ed23b24112f7d3ffcb86951d5b060a0681059bd061b'
  is: ''
  says: a valid signature of an account with no code is accepted at the block
  for:
  - notes
- id: bad
  call: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  fn: delegationWithSig(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0xd0a7bd36ed81f6ac698e916bb037a84b9cb69860'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  - '4102444800'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  says: a bad signature is refused with the invalid-signature error
  for:
  - notes
- id: approve
  call: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  fn: approveDelegation(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0xd0a7bd36ed81f6ac698e916bb037a84b9cb69860'
  is: ''
  says: the delegator's direct approveDelegation call succeeds with no signature
  for:
  - action
  - justification
  - what
- id: mint-reverts
  source: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  file: src/core/contracts/protocol/tokenization/StableDebtToken.sol
  lines:
  - 65
  - 71
  has: revert(Errors.OPERATION_NOT_SUPPORTED);
  says: the implementation's mint reverts with operation not supported
  for:
  - evidence-2
  - what
- id: burn-reverts
  source: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  file: src/core/contracts/protocol/tokenization/StableDebtToken.sol
  lines:
  - 75
  - 76
  has: revert(Errors.OPERATION_NOT_SUPPORTED);
  says: the implementation's burn also reverts with operation not supported
  for:
  - notes
- id: supply
  call: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0 at the block
  for:
  - notes
- id: admin-bytes
  bytecode: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  has: 8438f4d29d895d75c86bdc25360c25ef0607e65d
  says: the proxy's immutable admin address is in its runtime code
  for:
  - admin
- id: admin-call
  call: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  fn: admin()(address)
  from: '0x8438f4d29d895d75c86bdc25360c25ef0607e65d'
  is: '0x8438f4d29d895d75c86bdc25360c25ef0607e65d'
  says: called by the admin, the proxy answers with the admin address
  for:
  - admin
- id: configurator
  call: '0xeba440b438ad808101d1c451c1c5322c90befcda'
  fn: getPoolConfigurator()(address)
  is: '0x8438f4d29d895d75c86bdc25360c25ef0607e65d'
  says: the addresses provider names this address its pool configurator
  for:
  - admin
- id: provider
  call: '0x0aa97c284e98396202b6a04024f5e2c65026f3c0'
  fn: ADDRESSES_PROVIDER()(address)
  is: '0xeba440b438ad808101d1c451c1c5322c90befcda'
  says: the pool's addresses provider is 0xeBa440B438Ad808101d1c451C1C5322c90BEFCdA
  for:
  - notes
- id: upgrade-src
  source: '0x57a994227592652d58bbf3d52e34261df8b354d0'
  file: src/core/contracts/protocol/libraries/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol
  line: 56
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the proxy's implementation
  for:
  - notes
- id: team
  source: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  file: src/core/contracts/protocol/tokenization/StableDebtToken.sol
  line: 17
  has: '@author Aave'
  says: the verified source names Aave as the author
  for:
  - project
- id: no-1271
  bytecode: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb53f0547722ae5fa5b433a7acc44571ad68cedaa'
  has: 20c13b0b
  absent: true
  says: the implementation's code has no legacy ERC-1271 selector
  for:
  - notes
- id: delegation-ref
  ref: https://github.com/ethereum/pq-chain-analysis/blob/f999cabf3d720fcdb0a7214ca070b458d113e423/studies/eip-8151-impact/README.md#L26-L28
  says: the change still recovers an account that holds an EIP-7702 delegation
  for:
  - action
  - justification
  - what
- id: cfg-impl
  storage: '0x8438f4d29d895d75c86bdc25360c25ef0607e65d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ff42ce30054dce7dc7c1282a9a497aa58eabce99'
  says: the pool configurator proxy runs implementation 0xff42ce30
  for:
  - notes
- id: cfg-no-stable
  selector: '0xff42ce30054dce7dc7c1282a9a497aa58eabce99'
  fn: updateStableDebtToken(address,address)
  absent: true
  says: the pool configurator implementation has no updateStableDebtToken selector
  for:
  - notes
- id: cfg-variable
  selector: '0xff42ce30054dce7dc7c1282a9a497aa58eabce99'
  fn: updateVariableDebtToken((address,string,string,address,bytes))
  says: the pool configurator implementation has an updateVariableDebtToken selector
  for:
  - notes
- id: cfg-atoken
  selector: '0xff42ce30054dce7dc7c1282a9a497aa58eabce99'
  fn: updateAToken((address,string,string,address,bytes))
  says: the pool configurator implementation has an updateAToken selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-57a99422, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Aave Ethereum EtherFi Stable Debt weETH proxy 0x57a99422 (implementation 0xb53f0547 in its EIP-1967
    slot, verified StableDebtTokenInstance; initialized for weETH; admin 0x8438f4d2 the pool configurator): delegationWithSig
    builds the EIP-712 digest and requires ecrecover to equal the delegator before setting the borrow allowance,
    while approveDelegation sets the caller''s allowance directly; under EIP-8151 the signed path stops for delegators
    whose accounts take real code (an EIP-7702 delegation keeps working). Migration notice, PQ-19, INFORMATIONAL:
    nothing is locked, the token holds $0, totalSupply is 0, borrowing is off on the weETH reserve and mint reverts;
    a valid delegationWithSig still succeeds. Project aave backed by the name/team checks. Refuter agreed; no correction
    made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The stable debt token proxy's delegationWithSig requires ecrecover to equal the delegator, while approveDelegation sets the caller's allowance directly; mint reverts and borrowing is off."
  claims: "b91c01fdeac7b1d7ef3a23d99f61b01eaf93dda54d1e3fb4173b500a09a85a5a"
related: []
---

## What happens

The pool's stable debt token for weETH lets a delegator grant a borrow allowance by signed delegationWithSig or approveDelegation. An account with real code loses the signed path; approveDelegation works, an EIP-7702 delegation keeps it. Borrowing is off and mint reverts; no debt can be minted.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0xb53f0547722ae5fa5b433a7acc44571ad68cedaa#code) requires ecrecover to return the delegator; approveDelegation sets the caller's allowance directly.
- [The proxy](https://etherscan.io/address/0x57a994227592652d58bbf3d52e34261df8b354d0#code) is the pool's stable debt token for weETH; borrowing is off and its mint reverts, so no debt can be minted.

## Reviewer notes

### Mechanism

The proxy at 0x57a99422 runs the StableDebtTokenInstance code at 0xb53f0547 through the EIP-1967 slot. It is initialized as the pool's stable debt token for weETH (pool 0x0AA97c28, name Aave Ethereum EtherFi Stable Debt weETH). delegationWithSig (DebtTokenBase.sol lines 43-68) builds an EIP-712 digest over delegatee, value, nonce and deadline, requires ecrecover(digest, v, r, s) == delegator (line 65), bumps the nonce and sets the borrow allowance (lines 66-67). approveDelegation (lines 38-40) sets the same allowance for msg.sender with no signature. Under EIP-8151 the recovery returns nothing for a delegator whose account has real code, so delegationWithSig reverts (INVALID_SIGNATURE, '79'); an EIP-7702 delegation still recovers. At the block the pool's reserve data names this proxy the weETH reserve's stable debt token; the reserve is active, not frozen or paused, with borrowing (bit 58) and stable borrowing (bit 59) off. The implementation is a stub: mint and burn revert OPERATION_NOT_SUPPORTED (StableDebtToken.sol lines 71, 76), totalSupply returns 0, and no function here spends the borrow allowance (_decreaseBorrowAllowance is never called). The proxy's immutable admin is the pool configurator 0x8438f4d2; upgradeTo is callable only by that admin (BaseImmutableAdminUpgradeabilityProxy.sol line 56), and the configurator's implementation 0xff42ce30 has updateAToken and updateVariableDebtToken selectors but no updateStableDebtToken selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a delegator with real code: delegationWithSig compares ecrecover directly (DebtTokenBase.sol line 65), and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: the code uses Solidity's ecrecover, which forwards the remaining gas; no gas limit is set on the call.
- Ruled out: a path closed for good: borrowing and stable borrowing are off on the reserve and the stub's mint reverts, but a valid signature is accepted at the block (check valid), so delegationWithSig is still callable.
- Ruled out: an open upgrade path to replace the stub: the proxy's immutable admin is the pool configurator 0x8438f4d2, and the configurator's implementation 0xff42ce30 has no updateStableDebtToken selector (it has updateAToken and updateVariableDebtToken).
- Ruled out: the implementation address as the subject: 0xb53f0547 is not a proxy and holds no state of its own; this row's address 0x57a99422 is the initialized proxy with its own name, pool, underlying asset and domain separator.
- Ruled out: other copies of this code are not part of this card.
- Ruled out: the study's tables list no scan, use or replay for this row; no transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
