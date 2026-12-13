---
id: cvxcompounder-b0903ab7-signed-shortcut-lost
format: 2
title: Aladdin CVX holders lose signed permit approvals once accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0903ab70a7467ee5756074b31ac88aebb8fb777'
  name: CvxCompounder
  code: verified
  code_url: https://etherscan.io/address/0x6eeac56be9e17b9742100ab696b7158cba035106#code
  proxy_of: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  copies: 1
  upgradeable: 'yes'
  admin: '0x12b1326459d72f2ab081116bf27ca46cd97762a0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xb0903ab70a7467ee5756074b31ac88aebb8fb777'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006eeac56be9e17b9742100ab696b7158cba035106'
  says: the proxy's EIP-1967 implementation slot holds the CvxCompounder code
  for:
  - what
- id: name
  call: '0xb0903ab70a7467ee5756074b31ac88aebb8fb777'
  fn: name()(string)
  is: Aladdin CVX
  says: the share token at this address is named Aladdin CVX on chain
  for:
  - what
- id: supply
  call: '0xb0903ab70a7467ee5756074b31ac88aebb8fb777'
  fn: totalSupply()(uint256)
  is: '362916367812012731742114'
  says: the proxy has vault shares in circulation at the block
  for:
  - what
  - whose
- id: admin-slot
  storage: '0xb0903ab70a7467ee5756074b31ac88aebb8fb777'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000012b1326459d72f2ab081116bf27ca46cd97762a0'
  says: the proxy's EIP-1967 admin slot holds the address that can upgrade it
  for:
  - notes
- id: admin-owner
  call: '0x12b1326459d72f2ab081116bf27ca46cd97762a0'
  fn: owner()(address)
  is: '0xa0fb1b11cca5871fb0225b64308e249b97804e99'
  says: the proxy admin is a contract whose owner() decides upgrades
  for:
  - notes
- id: no-1271
  bytecode: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-shifted
  bytecode: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  has: 0b135d3f
  absent: true
  says: the implementation's code holds no shifted ERC-1271 selector either
  for:
  - evidence-1
  - justification
  - what
- id: permit-recover
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 75
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's guards are the deadline, the owner's nonce and the signer match; no pause, role or cap
  for:
  - what
- id: permit-approve
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a matching permit sets the owner's allowance in the same call
  for:
  - notes
- id: ecrecover
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: '@openzeppelin/contracts-upgradeable-v4/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, with no gas amount set in the code
  for:
  - notes
- id: oz-version
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 2
  has: OpenZeppelin Contracts (last updated v4.9.0) (token/ERC20/extensions/ERC20Permit.sol)
  says: the permit code is OpenZeppelin's ERC20Permit as of version 4.9.0
  for:
  - notes
- id: approve-fn
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: '@openzeppelin/contracts-upgradeable-v4/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: asset-cvx
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: contracts/concentrator/cvx/CvxCompounder.sol
  lines:
  - 11
  - 12
  has: address private constant CVX = 0x4e3FBD56CD56c3e72c1403e103b45Db9da5B9D2B;
  says: the source names the vault's asset the CVX token
  for:
  - what
- id: asset-fn
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: contracts/concentrator/cvx/CvxCompounder.sol
  lines:
  - 49
  - 51
  has: return CVX;
  says: the vault's asset function returns the CVX constant
  for:
  - what
- id: deposit-pull
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: contracts/concentrator/ConcentratorCompounderBase.sol
  line: 410
  has: IERC20Upgradeable(_getAsset()).safeTransferFrom(_owner, _strategy, _assets);
  says: a deposit moves the depositor's asset tokens to the vault's strategy
  for:
  - what
- id: deposit-mint
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: contracts/concentrator/ConcentratorCompounderBase.sol
  line: 415
  has: _shares = _mintShare(_receiver, _assets);
  says: a deposit mints vault shares to the receiver the depositor names
  for:
  - what
  - whose
- id: redeem-allowance
  source: '0x6eeac56be9e17b9742100ab696b7158cba035106'
  file: contracts/concentrator/ConcentratorCompounderBase.sol
  lines:
  - 223
  - 226
  has: _spendAllowance(_owner, _caller, _shares);
  says: a spender with an allowance can redeem the holder's shares
  for:
  - notes
- id: proxy-delegate
  source: '0xb0903ab70a7467ee5756074b31ac88aebb8fb777'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy runs its implementation's code on its own storage
  for:
  - notes
- id: proxy-upgrade
  source: '0xb0903ab70a7467ee5756074b31ac88aebb8fb777'
  file: '@openzeppelin/contracts/proxy/TransparentUpgradeableProxy.sol'
  lines:
  - 105
  - 107
  has: function upgradeTo(address newImplementation) external virtual ifAdmin {
  says: upgradeTo changes the implementation when the proxy's admin calls it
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
- who: r-b0903ab7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aladdin CVX proxy running CvxCompounder: the vault share token''s permit (OpenZeppelin upgradeable
    4.9.0) is ECDSA only and must recover to the holder; approve by a direct call stays; the vault code has no pause
    and shares are outstanding, so permit is live at the block. PQ-19 INFORMATIONAL: a holder loses permit only
    by moving its own account to real code. Fix: tell holders to call approve directly. No correction by the reader.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires the ECDSA signer to equal the holder (ERC20PermitUpgradeable 56-75), approve stays; no ERC-1271 in source or code; stated live: no pause, shares outstanding"
  claims: "5252a08d8e544705a5175df182317a2ea18144e6309d75ddf0b1235a8144a545"
related: []
---

## What happens

Aladdin CVX is the share token of a CVX vault; its permit sets an allowance when an ECDSA signature recovers to the holder, and it is live at the block. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. That holder can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0x6eeac56be9e17b9742100ab696b7158cba035106#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0x6eeac56be9e17b9742100ab696b7158cba035106#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin TransparentUpgradeableProxy; every call not from its admin is delegated (Proxy.sol line 31) to the implementation in its EIP-1967 slot, CvxCompounder 0x6eeac56be9e17b9742100ab696b7158cba035106 at the block, a vault over CVX with OpenZeppelin 4.9 ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline, uses the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (line 71), which calls the ecrecover builtin with no gas amount (ECDSAUpgradeable.sol line 139), and requires it to equal owner (line 72) before _approve (line 74). No pause, role, window or cap is on that path, so permit is live at the block; the token's name is Aladdin CVX and its total supply 362916367812012731742114 base units. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol lines 141-145) sets the caller's own allowance. An allowance lets a spender move shares or redeem them (ConcentratorCompounderBase.sol lines 223-226). The proxy's admin, the contract 0x12b1326459d72f2ab081116bf27ca46cd97762a0, whose owner() is 0xa0fb1b11cca5871fb0225b64308e249b97804e99, can change the implementation (TransparentUpgradeableProxy.sol lines 105-107), which could add an ERC-1271 path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with real code: permit has no such branch (ERC20PermitUpgradeable.sol lines 56-75), and the implementation's code holds neither 1626ba7e nor 0b135d3f.
- Ruled out: another signed function: the only recovery in the implementation's source is permit's (ERC20PermitUpgradeable.sol line 71); deposit, mint, withdraw, redeem and harvest take no signature.
- Ruled out: a closed or dormant path: permit's guards are the deadline, the nonce and the signer match; the vault code has no pause, and the proxy has a share supply of 362916367812012731742114 base units at the block.
- Ruled out: an unused address: this is the proxy users call; its implementation slot holds 0x6eeac56b and it has its own share supply.
- Ruled out: a fixed gas amount for the recovery: ECDSAUpgradeable.recover uses the ecrecover builtin (line 139), which sets no gas amount, so nothing fails with nobody migrating; the dossier lists no replays.
- Ruled out: a signature checked later for another party: permit sets the allowance in the same call and stores no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
