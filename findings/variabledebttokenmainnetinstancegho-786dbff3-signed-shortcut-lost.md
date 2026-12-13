---
id: variabledebttokenmainnetinstancegho-786dbff3-signed-shortcut-lost
format: 2
title: 'Aave GHO debt token: signed credit delegation stops for real-code accounts'
status: confirmed
severity: INFORMATIONAL
justification: Only a delegator whose account takes real code loses the signed path; a direct approveDelegation
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b'
  name: VariableDebtTokenMainnetInstanceGHO
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0xc4bea6ff17879e27f266909397e5e0ad3d301946#code
  proxy_of: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  copies: 1
  upgradeable: 'yes'
  admin: '0x64b761d848206f447fe2dd461b0c635ec39ebb27'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell delegators to grant credit delegation with a direct approveDelegation call, not a signature, once their
  account has real code.
evidence_level: source
checks:
- id: sig
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 72
  has: require(delegator == ECDSA.recover(digest, v, r, s), Errors.InvalidSignature());
  says: delegationWithSig accepts only an ECDSA signature whose recovered address is the delegator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-helpers/lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile and treats a zero result as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  lines:
  - 40
  - 42
  has: _approveDelegation(_msgSender(), delegatee, amount);
  says: approveDelegation sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: allow
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 92
  has: _borrowAllowances[delegator][delegatee] = amount;
  says: both paths write the delegator's borrow allowance for the delegatee
  for:
  - evidence-2
  - whose
- id: borrow
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/VariableDebtToken.sol
  lines:
  - 113
  - 114
  has: onBehalfOf,
  says: minting debt on behalf of another user spends that user's borrow allowance
  for:
  - what
  - whose
- id: pool
  call: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  fn: getReserveVariableDebtToken(address)(address)
  args:
  - '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  is: '0x786dBff3f1292ae8F92ea68Cf93c30b34B1ed04B'
  says: the Aave V3 Pool lists this address as GHO's variable debt token
  for:
  - what
- id: team
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 14
  has: '@author Aave'
  says: the verified source names Aave as the author of the debt token
  for:
  - project
- id: admin-imm
  bytecode: '0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b'
  has: 7f00000000000000000000000064b761d848206f447fe2dd461b0c635ec39ebb27
  says: the proxy's code holds 0x64b7...bb27 as its immutable admin
  for:
  - admin
  - upgradeable
- id: configurator
  call: '0x2f39d218133afab8f2b819b1066c7e434ad94e9e'
  fn: getPoolConfigurator()(address)
  is: '0x64b761D848206f447Fe2dd461b0c635Ec39EbB27'
  says: the admin is Aave's PoolConfigurator, as the PoolAddressesProvider names it
  for:
  - admin
- id: upgrade-src
  source: '0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b'
  file: '@aave/core-v3/contracts/protocol/libraries/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol'
  lines:
  - 56
  - 58
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the implementation
  for:
  - upgradeable
- id: upgrade-sel
  selector: '0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b'
  fn: upgradeTo(address)
  says: the proxy's code has the upgradeTo selector
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-786dbff3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aave''s GHO variable debt token (verified, upgradeable by the PoolConfigurator): delegationWithSig
    accepts only an ECDSA signature, with no ERC-1271 selector; approveDelegation sets the same allowance directly.
    A PQ-19 migration notice, INFORMATIONAL (added at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegationWithSig requires delegator == ECDSA.recover (DebtTokenBase.sol:72, ecrecover at ECDSA.sol:148) while approveDelegation (lines 40-42) sets the same allowance directly"
  claims: "afff02deef9c3bb1a4b107f102d12ee2d595731d229cd2fb9a4d23914d381cef"
related: []
---

## What happens

Aave's GHO variable debt token lets a borrower allow another address to borrow GHO on its behalf, by a direct call or by an ECDSA signature. A delegator whose account moves to real code can no longer sign that allowance; an EIP-7702 delegation keeps working.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0xc4bea6ff17879e27f266909397e5e0ad3d301946#code) requires the delegator to equal the address recovered with ECDSA, and nothing else.
- [approveDelegation](https://etherscan.io/address/0xc4bea6ff17879e27f266909397e5e0ad3d301946#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy (EIP-1967 slot names 0xc4be...1946) runs VariableDebtTokenMainnetInstanceGHO; the Pool returns this address as GHO's variable debt token, and the token reports GHO as underlying and the Pool as POOL. delegationWithSig (DebtTokenBase.sol lines 50-75) builds an EIP-712 digest and requires delegator == ECDSA.recover(digest, v, r, s) (line 72); OpenZeppelin's recover calls ecrecover and reverts when it returns zero, so under EIP-8151 a delegator with real code fails the check. On success it bumps the nonce and calls _approveDelegation, which writes _borrowAllowances[delegator][delegatee] (line 92). approveDelegation (lines 40-42) writes the same allowance for msg.sender with no signature. The Pool's borrow with onBehalfOf spends that allowance through _decreaseBorrowAllowance in VariableDebtToken.mint (lines 84-118), so the debt lands on the delegator. The proxy's immutable admin is the PoolConfigurator 0x64b7...bb27, which can upgrade the implementation through upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a delegator with code: delegationWithSig has none (line 72), and no isValidSignature appears in the verified source.
- Ruled out: a signature that another party holds and the contract checks later: the signature is consumed at once and only sets an allowance, which the delegator can also set or zero directly, so this is a notice and not a rated finding.
- Ruled out: unused implementation: this address is the proxy in use; the Pool lists it as GHO's variable debt token and its total supply at the block is about 97.1 million GHO of debt.
- Ruled out: a gas limit fixed in code: the recovery uses Solidity's ecrecover, which forwards the gas it needs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
