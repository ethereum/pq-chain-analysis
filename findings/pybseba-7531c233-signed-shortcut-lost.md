---
id: pybseba-7531c233-signed-shortcut-lost
format: 2
title: pybSeba share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only signed approvals; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  name: PYBSeba
  code: verified
  code_url: https://etherscan.io/address/0x7531c233b18629437835eb57fceb2cbb5826536c#code
  copies: 3
  family: 1092c498cf48ceb4471102f45805074d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit requires the address ecrecover returns to be non-zero and to be the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: permit's other guard is the deadline the caller passes
  for:
  - notes
- id: zero-recovery
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNER
  says: a permit whose signature recovers zero reverts with INVALID_SIGNER
  for:
  - justification
  - what
- id: approve
  source: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  file: node_modules/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 74
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a direct approve succeeds
  for:
  - justification
  - what
- id: name
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  fn: name()(string)
  is: Perpetual Yield Bearing Seba
  says: the share token's name is Perpetual Yield Bearing Seba
  for:
  - what
- id: symbol
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  fn: symbol()(string)
  is: pybSeba
  says: the share token's symbol is pybSeba
  for:
  - what
- id: supply
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: cap
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  fn: supplyCap()(uint256)
  is: '0'
  says: the vault's share supply cap is zero at the block
  for:
  - what
- id: cap-guard
  source: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  file: src/PYBSeba.sol
  line: 78
  has: if (shares + totalSupply > supplyCap) revert SupplyCapExceeded();
  says: a deposit cannot take the share supply above the cap
  for:
  - what
- id: distribute-src
  source: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  file: src/PYBSeba.sol
  lines:
  - 61
  - 63
  has: supplyCap += _shares;
  says: distributeShares, callable only by the stored pool, mints shares and raises the cap by the same amount
  for:
  - what
- id: sebapool
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  fn: sebaPool()(address)
  is: '0x91E8b60729305CC6D21cBEDD83e842b1801E67d3'
  says: the vault's pool is 0x91e8…67d3
  for:
  - what
- id: pool-vault
  call: '0x91e8b60729305cc6d21cbedd83e842b1801e67d3'
  fn: sebaVault()(address)
  is: '0x7531C233B18629437835EB57FCeb2cbb5826536C'
  says: that pool's vault is this address
  for:
  - what
- id: distribute-call
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  data: '0xdebcf0e5000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x91e8b60729305cc6d21cbedd83e842b1801e67d3'
  is: 0x
  says: distributeShares called by the pool succeeds at the block
  for:
  - what
- id: automator-role
  call: '0x91e8b60729305cc6d21cbedd83e842b1801e67d3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x61e61406bf21d7b87d4add4290d44cb24547d0d059db9e4a1b66dcce07fc3c83'
  - '0x00008a88a21a1d34cddaa7fc15a0e84ed7e42d8f'
  is: 'true'
  says: 0x0000…2d8f holds the pool's AUTOMATOR_ROLE
  for:
  - what
- id: graduate-call
  call: '0x91e8b60729305cc6d21cbedd83e842b1801e67d3'
  data: '0x600860c90000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x00008a88a21a1d34cddaa7fc15a0e84ed7e42d8f'
  is: 0x
  says: graduateValidator for validator 1, called by the automator, succeeds at the block
  for:
  - what
- id: validator-1
  call: '0x91e8b60729305cc6d21cbedd83e842b1801e67d3'
  fn: validatorRegistrationBlock(uint256)(uint256)
  args:
  - '1'
  is: '23338846'
  says: validator 1 subscribed to the pool at block 23,338,846
  for:
  - notes
- id: validator-1-open
  call: '0x91e8b60729305cc6d21cbedd83e842b1801e67d3'
  fn: validatorIsGraduated(uint256)(bool)
  args:
  - '1'
  is: 'false'
  says: validator 1 has not graduated
  for:
  - notes
- id: vault-admin
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x00008a88a21a1d34cddaa7fc15a0e84ed7e42d8f'
  is: 'true'
  says: 0x0000…2d8f holds the vault's ADMIN_ROLE
  for:
  - notes
- id: key-code
  code: '0x00008a88a21a1d34cddaa7fc15a0e84ed7e42d8f'
  is: empty
  says: 0x0000…2d8f is an account without code
  for:
  - what
- id: key-nonce
  nonce: '0x00008a88a21a1d34cddaa7fc15a0e84ed7e42d8f'
  is: '285'
  says: 0x0000…2d8f has sent 285 transactions
  for:
  - what
- id: set-pool
  source: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  file: src/PYBSeba.sol
  lines:
  - 160
  - 163
  has: sebaPool = _sebaPool;
  says: an ADMIN_ROLE holder can replace the pool
  for:
  - notes
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7531c233b18629437835eb57fceb2cbb5826536c'
  is: '0'
  says: the vault holds 0 ETH
  for:
  - notes
- id: asset
  call: '0x7531c233b18629437835eb57fceb2cbb5826536c'
  fn: asset()(address)
  is: '0x50Bd66D59911F5e086Ec87aE43C811e0D059DD11'
  says: the vault's asset is 0x50bd…dd11
  for:
  - notes
- id: asset-symbol
  call: '0x50bd66d59911f5e086ec87ae43c811e0d059dd11'
  fn: symbol()(string)
  is: sBOLD
  says: the asset is sBOLD
  for:
  - notes
- id: sbold-held
  call: '0x50bd66d59911f5e086ec87ae43c811e0d059dd11'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7531c233b18629437835eb57fceb2cbb5826536c'
  is: '0'
  says: the vault holds 0 sBOLD
  for:
  - notes
- id: twin-vault
  call: '0xe07ef8aed1870cf743a178255472ee776d937902'
  fn: sebaVault()(address)
  is: '0x7A5d4d55c394ed7B5d7a7c7c33e72Cd87cf98327'
  says: another pool, 0xe07e…7902, uses vault 0x7a5d…8327
  for:
  - notes
- id: twin-supply
  call: '0x7a5d4d55c394ed7b5d7a7c7c33e72cd87cf98327'
  fn: totalSupply()(uint256)
  is: '236967094'
  says: vault 0x7a5d…8327 has 236,967,094 share units at the block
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
- who: r-7531c233, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PYBSeba (pybSeba vault, 0x7531c233) share token is solmate ERC20: permit requires ecrecover to
    return the named owner (line 154), approve needs no signature (lines 68-74); no ERC-1271 path. Under EIP-8151
    a holder whose account takes real code loses permit only; EIP-7702 delegation still recovers. Not upgradeable.
    At block 26438999 totalSupply and supplyCap are 0; only distributeShares from pool 0x91e8...67d3 (whose sebaVault
    is this vault) mints and raises the cap. Pool AUTOMATOR_ROLE and vault ADMIN_ROLE are held by 0x0000...2d8f
    (no code, nonce 285); simulated graduateValidator(1) from it succeeds (validator 1 subscribed at 23338846, not
    graduated). Dormant, startable. Holds 0 ETH and 0 sBOLD. INFORMATIONAL PQ-19 signed-shortcut-lost notice; whose
    null. Separate copy: pool 0xe07e...7902 uses vault 0x7a5d...8327 (236967094 share units). The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit recovery and direct approve establish PQ-19; pinned checks confirm zero supply and cap, a live minting route, and stated balances; no duplicate is filed."
  claims: "caa9e1f5d2efd641b117c2b91ee2cebe459b3a8cef16706b105c7026ec2ccb10"
related: []
---

## What happens

pybSeba vault shares can be approved by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. No shares exist and the supply cap is zero at the block; its pool's live automator key can mint them.

## Evidence

- [permit](https://etherscan.io/address/0x7531c233b18629437835eb57fceb2cbb5826536c#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The share token is solmate ERC20 under solmate ERC4626; PYBSeba overrides neither permit nor approve. permit (lines 116-160) checks the caller's deadline (line 125), builds the EIP-712 digest with the owner's nonce, recovers it with ecrecover and requires the recovered address to be non-zero and equal to owner (line 154) before it sets the allowance. Under EIP-8151 ecrecover returns zero for an owner whose account has real code, so permit reverts with INVALID_SIGNER, the revert a zero signature gets at the block. approve (lines 68-74) sets the caller's allowance with no signature; a direct call returns true at the block. State at block 26,438,999: totalSupply and supplyCap are 0. deposit and mint cannot exceed the cap (lines 78, 97); only distributeShares (lines 61-63), callable by the stored pool 0x91e8…67d3, mints shares and raises the cap. That pool's sebaVault is this vault; a simulated distributeShares from the pool succeeds. The pool's AUTOMATOR_ROLE is held by 0x0000…2d8f, an account without code (nonce 285), and a simulated graduateValidator for validator 1 (subscribed at block 23,338,846, not graduated) from it succeeds. The same key holds the vault's ADMIN_ROLE, which can replace the pool (lines 160-163). The vault holds 0 ETH and 0 sBOLD, its asset.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 116-160).
- Ruled out: a closed path: permit and approve have no role, flag or pause; their only guards are the deadline and the signature (lines 125, 154). No shares exist, but the pool's live automator can mint them.
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas, and no party holds a signature the vault checks later; nothing breaks with nobody migrating.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL.
- Ruled out: another copy: pool 0xe07e…7902 uses vault 0x7a5d…8327, which has 236,967,094 share units at the block; it is a separate address, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
