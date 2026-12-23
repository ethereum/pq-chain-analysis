---
id: variabledebttokenmainnetinstancegho-786dbff3-delegation-with-sig
format: 2
title: 'Aave GHO debt token: a forged delegation signature borrows on a user''s credit'
status: confirmed
severity: MEDIUM
justification: A forged delegation lets an attacker borrow GHO against a user's collateral; Aave governance can upgrade
  the token.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b"
  name: "VariableDebtTokenMainnetInstanceGHO"
  project: aave
  label:
  code: verified
  code_url: https://etherscan.io/address/0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b#code
  proxy_of: "0xc4bea6ff17879e27f266909397e5e0ad3d301946"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x64b761d848206f447fe2dd461b0c635ec39ebb27"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the debt token to check delegation signatures through ERC-1271 or a post-quantum scheme, or remove
  delegationWithSig.
evidence_level: source
checks:
- id: sig
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 72
  has: require(delegator == ECDSA.recover(digest, v, r, s), Errors.InvalidSignature());
  says: delegationWithSig accepts the signature when ECDSA recovers the delegator named in the call
  for:
  - what
  - evidence-1
  - justification
- id: recover
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-helpers/lib/aave-address-book/lib/aave-v3-origin/lib/solidity-utils/lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile
  for:
  - what
  - evidence-1
- id: no-1271
  bytecode: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  has: '1626ba7e'
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: refuses-1271
  call: '0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b'
  data: '0x0b52d55800000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000de0b6b3a7640000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf13bc8fef3c93f44cff4a6957aecc6cf4e7ce2a8554316337832bb629c6400ef771d5ffa1c77d8709712d21f4d6df520ee41e07ca215cee07b82b81e37e88296'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x8baa579f'
  says: a delegator with code that answers the ERC-1271 magic value is still refused with InvalidSignature
  for:
  - what
  - justification
- id: signed-ok
  call: '0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b'
  data: '0x0b52d5580000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000de0b6b3a7640000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b6991ce82eee382dee1b7501dadc6dbb25be4c18f92234efcebda31219773b54b77850a26970c8e97fef688a8bcb6b8a8f70cbc4ef7ecbf9a6173bca12e5ee478'
  is: '0x'
  says: a delegation signed by the delegator's ECDSA key is accepted at the block
  for:
  - what
  - notes
- id: allow
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 92
  has: _borrowAllowances[delegator][delegatee] = amount;
  says: the signed delegation writes the delegator's borrow allowance for the delegatee
  for:
  - what
  - evidence-2
- id: borrow
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/VariableDebtToken.sol
  lines:
  - 113
  - 115
  has: onBehalfOf,
  says: minting debt on behalf of another user spends that user's borrow allowance
  for:
  - what
  - evidence-2
- id: pool
  call: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  fn: getReserveVariableDebtToken(address)(address)
  args:
  - '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  is: '0x786dBff3f1292ae8F92ea68Cf93c30b34B1ed04B'
  says: the Aave V3 Pool lists this address as GHO's variable debt token
  for:
  - what
- id: config
  call: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  fn: getConfiguration(address)(uint256)
  args:
  - '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  is: '7237005577332262213973186563042994240829457245289483053721248296236459491328'
  says: GHO is active, not frozen or paused, borrowable, with a borrow cap of 105,000,000
  for:
  - evidence-3
  - notes
- id: debt
  call: '0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b'
  fn: totalSupply()(uint256)
  is: '79348578883299650503052239'
  says: GHO variable debt totals about 79.3 million GHO at the block
  for:
  - evidence-3
  - notes
- id: team
  source: '0xc4bea6ff17879e27f266909397e5e0ad3d301946'
  file: lib/aave-v3-origin/src/contracts/protocol/tokenization/base/DebtTokenBase.sol
  line: 14
  has: '@author Aave'
  says: the verified source names Aave as the author of the debt token
  for:
  - project
- id: book
  ref: https://github.com/bgd-labs/aave-address-book/blob/6edf97ef912ad58688518f9acf454c92bb89d25d/src/AaveV3Ethereum.sol#L597
  says: Aave's address book lists this address as GHO_V_TOKEN of Aave V3 Ethereum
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
  - action
- id: upgrade-src
  source: '0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b'
  file: '@aave/core-v3/contracts/protocol/libraries/aave-upgradeability/BaseImmutableAdminUpgradeabilityProxy.sol'
  line: 56
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the admin can replace the implementation
  for:
  - upgradeable
  - action
- id: upgrade-sel
  selector: '0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b'
  fn: upgradeTo(address)
  says: the proxy's code has the upgradeTo selector
  for:
  - upgradeable
- id: acl-admin
  call: '0x2f39d218133afab8f2b819b1066c7e434ad94e9e'
  fn: getACLAdmin()(address)
  is: '0x5300A1a15135EA4dc7aD5a167152C01EFc9b192A'
  says: the ACL admin of Aave V3 Ethereum is the governance executor 0x5300...192a
  for:
  - action
  - justification
- id: pool-admin
  call: '0xc2aacf6553d20d1e9d78e365aaba8032af9c85b0'
  fn: isPoolAdmin(address)(bool)
  args:
  - '0x5300a1a15135ea4dc7ad5a167152c01efc9b192a'
  is: true
  says: the governance executor is a pool admin in the ACL manager
  for:
  - action
  - justification
- id: gho-to-lend
  call: '0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2'
  fn: getVirtualUnderlyingBalance(address)(uint128)
  args:
  - '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  is: '55988510495732001979455836'
  says: the Pool's GHO reserve has about 56.0 million GHO available to lend at the block
  for:
  - notes
- id: gho-in-agho
  call: '0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00907f9921424583e7ffbfedf84f92b7b2be4977'
  is: '55988510495732001979455836'
  says: aGHO holds the same 56.0 million GHO that a borrow is paid out of
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegationWithSig (DebtTokenBase.sol:72) requires delegator == ECDSA.recover with no ERC-1271 path; a signed delegation is accepted at the block and GHO borrowing is enabled under its cap"
  claims: "9e41eab83ac1d5abc693e41e3eb733b2f30cecc7bdb499f8995024e5d529a039"
related:
- variabledebttokenmainnetinstancegho-786dbff3-signed-shortcut-lost
---

## What happens

This token records GHO debt on Aave. Its signed delegation lets a borrower allow another address to borrow GHO on its behalf, checked with ECDSA alone. Someone who can compute a user's key signs an allowance to itself and borrows GHO against that user's collateral, leaving the debt on the user.

## Evidence

- [delegationWithSig](https://etherscan.io/address/0xc4bea6ff17879e27f266909397e5e0ad3d301946#code) requires the delegator to equal the address recovered with ECDSA.
- [The debt token](https://etherscan.io/address/0xc4bea6ff17879e27f266909397e5e0ad3d301946#code) spends the delegator's borrow allowance when GHO is borrowed on its behalf, so the debt lands on the delegator.
- [GHO variable debt](https://etherscan.io/address/0x786dbff3f1292ae8f92ea68cf93c30b34b1ed04b) totals about 79.3 million GHO, below a borrow cap of 105 million, with borrowing enabled.

## Reviewer notes

### Mechanism

The proxy runs VariableDebtTokenMainnetInstanceGHO at 0xc4be...1946; the Aave V3 Pool lists it as GHO's variable debt token. delegationWithSig (DebtTokenBase.sol lines 50-75) builds an EIP-712 digest over delegatee, value, nonce and deadline and requires delegator == ECDSA.recover(digest, v, r, s) (line 72). OpenZeppelin's recover calls ecrecover (ECDSA.sol line 148); there is no ERC-1271 path. On success it bumps the nonce and writes _borrowAllowances[delegator][delegatee] (line 92). When the delegatee borrows GHO from the Pool with onBehalfOf set to the delegator, VariableDebtToken.mint spends that allowance (lines 113-119) and mints the debt to the delegator, while the delegatee receives the GHO. Someone who recovers a user's secp256k1 key from its public key signs an allowance to itself and borrows GHO up to what that user's collateral supports, leaving the user with the debt. Any account with collateral in the Pool is exposed, whether or not it ever delegated; what is lost is each user's own, nothing pooled.

### Checks

- Header facts at block 26,640,000. Admin and upgradeability: the proxy's immutable admin is the PoolConfigurator (0x64b7...bb27), which can call upgradeTo; the ACL admin 0x5300...192a, the governance executor, is a pool admin, so an upgrade is a governance action.
- Live at the block: a delegation signed with a test key is accepted in a read-only call, and GHO is active, not frozen or paused, with borrowing enabled; debt of about 79.3 million GHO leaves room under the 105 million borrow cap, and the reserve has about 56.0 million GHO to lend, held by aGHO. The other guards are the signer's deadline and nonce, and the delegator's collateral and health factor at borrow time.
- Ruled out: an ERC-1271 path: no isValidSignature selector in the implementation, and a delegator with code that answers the ERC-1271 magic value is refused with InvalidSignature.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: confirm review for #3240: the GHO the reserve can lend is read (borrow path live); exposure is any user with collateral; the question and the value.usd clause are dropped. MEDIUM kept.
