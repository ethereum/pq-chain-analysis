---
id: asx-67d85a29-signed-shortcut-lost
format: 2
title: Permit and vote signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcuts are lost; approve and delegate still work for such holders.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  name: ASX
  code: verified
  code_url: https://etherscan.io/address/0x4ca68738b0463ecb0fe3d28076698efdbf44fb22#code
  proxy_of: '0x4ca68738b0463ecb0fe3d28076698efdbf44fb22'
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: 'Holders: before moving your account to real code, approve and delegate by direct call; do not rely on signed
  permits or vote signatures.'
evidence_level: source
checks:
- id: psrc
  source: '0x4ca68738b0463ecb0fe3d28076698efdbf44fb22'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: ECDSAUpgradeable.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - what
- id: dsrc
  source: '0x4ca68738b0463ecb0fe3d28076698efdbf44fb22'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 161
  - 168
  has: ECDSAUpgradeable.recover(
  says: delegateBySig recovers its signer with ECDSA and delegates for it
  for:
  - evidence-2
  - what
- id: esrc
  source: '0x4ca68738b0463ecb0fe3d28076698efdbf44fb22'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-2
  - what
- id: pstub
  call: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xf13bc8fef3c93f44cff4a6957aecc6cf4e7ce2a8554316337832bb629c6400ef'
  - '0x771d5ffa1c77d8709712d21f4d6df520ee41e07ca215cee07b82b81e37e88296'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: an owner with real code that answers the ERC-1271 magic value is still refused
  for:
  - justification
  - what
- id: pok
  call: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  says: a valid signature of its owner is accepted at the block
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf13bc8fef3c93f44cff4a6957aecc6cf4e7ce2a8554316337832bb629c6400ef771d5ffa1c77d8709712d21f4d6df520ee41e07ca215cee07b82b81e37e88296'
  is: 0x
  for:
  - what
- id: astub
  call: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '5'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 'true'
  says: an account with real code can approve by direct call
  for:
  - action
  - justification
  - what
- id: dstub
  call: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  from: '0x00000000000000000000000000000000000000aa'
  override:
    '0x00000000000000000000000000000000000000aa':
      code: '0x631626ba7e60e01b60005260206000f3'
  says: an account with real code can delegate its votes by direct call
  data: '0x5c19a95c00000000000000000000000000000000000000000000000000000000000000bb'
  is: 0x
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  fn: totalSupply()(uint256)
  is: '99354406365573549123136691'
  says: tokens exist, held by users
  for:
  - whose
- id: admin-self
  storage: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000067d85a291fcdc862a78812a3c26d55e28ffb2701'
  says: the EIP-1967 admin slot holds the proxy's own address, not any other account
  for:
  - admin
  - upgradeable
- id: impl-slot
  storage: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004ca68738b0463ecb0fe3d28076698efdbf44fb22'
  says: the EIP-1967 implementation slot holds the token's implementation
  for:
  - notes
- id: ifadmin-src
  source: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 42
  - 46
  has: if (msg.sender == _getAdmin()) {
  says: admin-gated functions run only when msg.sender equals the stored admin; any other caller is forwarded to
    the implementation
  for:
  - upgradeable
- id: delegate-src
  source: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  lines:
  - 21
  - 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy's only external operation is a delegatecall, keeping the original caller as msg.sender; it never
    issues a plain call to itself
  for:
  - admin
  - upgradeable
- id: admin-call
  call: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  data: '0xf851a440'
  from: '0x67d85a291fcdc862a78812a3c26d55e28ffb2701'
  is: '0x00000000000000000000000067d85a291fcdc862a78812a3c26d55e28ffb2701'
  says: a call made as if from the stored admin reaches admin(); no real transaction or internal call ever has that
    msg.sender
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
- who: r-67d85a29, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: Upgradeable says yes but admin slot is the proxy itself, so nobody can upgrade; header
    should say no (admin none) (the card was edited after this answer)'
- who: reader-84, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the proxy''s permit and delegateBySig recover by
    ecrecover only, a valid permit is accepted at the block (live as read); direct approve and delegate work; the
    proxy''s admin slot holds its own address, so the header says no upgrade and no admin (checks).'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable.sol:71-72) and delegateBySig recover via ecrecover only; pok accepts a valid permit at the block; no pause, ERC-1271 or upgrade function in ASX.sol"
  claims: "d3828384d0eef1ab91328b4179cb00ae9b8d9496354088e12d1a62aa00bea144"
related: []
---

## What happens

This token accepts a permit or a delegation signature only if ECDSA recovers the signer; it never asks the account itself. A holder whose account takes real code can no longer sign them. Direct approve and delegate calls still work, and permit accepts a valid signature today.

## Evidence

- [permit](https://etherscan.io/address/0x4ca68738b0463ecb0fe3d28076698efdbf44fb22#code) requires the ECDSA-recovered signer to equal the owner.
- [delegateBySig](https://etherscan.io/address/0x4ca68738b0463ecb0fe3d28076698efdbf44fb22#code) recovers its signer the same way.

## Reviewer notes

### Mechanism

psrc and dsrc recover the signer with ECDSA and compare or use it directly; esrc is the ecrecover call. pstub shows an owner with real code answering the ERC-1271 magic value is still refused. astub and dstub show the direct calls work from such an account. pok shows a valid signature is accepted at the block; supply shows tokens exist. The proxy's EIP-1967 admin slot (admin-self) holds the proxy's own address, not a reachable account; ifadmin-src shows its ifAdmin modifier only reaches admin(), implementation(), upgradeTo and changeAdmin when msg.sender equals that stored admin, and delegate-src shows the proxy's only external operation is a delegatecall to the implementation (never a plain call, so the proxy can never appear as the msg.sender of a call into itself); admin-call confirms that condition is the only one that reaches the upgrade logic. No caller can ever satisfy it, so the proxy has no reachable admin and cannot be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: pstub, a signer with real code answering the magic value, is refused with invalid signature.
- Ruled out: a closed path: pok passes for a valid signature and supply is above zero.
- Ruled out: an admin who upgrades or reconfigures the proxy: admin-self and impl-slot show the proxy's own address sits in its EIP-1967 admin slot while the implementation slot holds the token's code; ifadmin-src and delegate-src show msg.sender can never equal that admin, and admin-call shows that is the only condition the admin functions ever check. No caller can use them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
