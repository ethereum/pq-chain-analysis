---
id: xdeus-1204990d-signed-shortcut-lost
format: 2
title: xDEUS holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a'
  name: xDEUS
  code: verified
  code_url: https://etherscan.io/address/0x8884c7dc7c92e7951def95e521a6392c6bea3314#code
  proxy_of: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  copies: 4
  family: 300836491357628a5cee1165b7ecef63
  upgradeable: 'yes'
  admin: '0xedaef3a18fa7d616d3d52af94fb4f354ea004dc3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  says: the proxy runs the xDEUS implementation at 0x8884...3314
  for:
  - notes
- id: admin
  storage: '0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xedaef3a18fa7d616d3d52af94fb4f354ea004dc3'
  says: the proxy admin is the ProxyAdmin contract at 0xedae...4dc3
  for:
  - notes
- id: name
  call: '0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a'
  fn: name()(string)
  is: xDEUS
  says: the token's name at the proxy is xDEUS
  for:
  - what
- id: init
  call: '0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a'
  fn: initialize()()
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: the proxy is already initialized
  for:
  - notes
- id: permit-src
  source: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: a valid permit sets the holder's allowance to the spender
  for:
  - what
- id: approve-src
  source: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover-src
  source: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover builtin with no fixed gas amount
  for:
  - notes
- id: no1271
  bytecode: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve function
  for:
  - evidence-2
  - what
- id: mint-src
  source: '0x8884c7dc7c92e7951def95e521a6392c6bea3314'
  file: contracts/token/xDEUS.sol
  lines:
  - 24
  - 26
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE)
  says: mint is gated by MINTER_ROLE and takes no signature
  for:
  - notes
- id: supply
  call: '0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is zero at the block
  for:
  - evidence-3
  - what
- id: permit-live
  call: '0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 9999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit runs through the proxy and rejects a bad signature
  for:
  - evidence-1
  - what
- id: approve-live
  call: '0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approve call through the proxy succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-owner
  call: '0xedaef3a18fa7d616d3d52af94fb4f354ea004dc3'
  fn: owner()(address)
  is: '0x22b6fedf84f17b65d29a5a8d3adea8e37b404ec6'
  says: the ProxyAdmin is owned by the Timelock contract at 0x22B6...4EC6
  for:
  - notes
- id: timelock-delay
  call: '0x22b6fedf84f17b65d29a5a8d3adea8e37b404ec6'
  fn: getMinDelay()(uint256)
  is: 259200
  says: the admin's owner is a timelock with a three-day delay
  for:
  - notes
- id: upgrade
  call: '0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a'
  data: '0x3659cfe60000000000000000000000008884c7dc7c92e7951def95e521a6392c6bea3314'
  from: '0xedaef3a18fa7d616d3d52af94fb4f354ea004dc3'
  is: 0x
  says: the proxy admin can upgrade the proxy to another implementation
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
- who: r-1204990d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: xDEUS proxy (implementation 0x8884c7dc7c92e7951def95e521a6392c6bea3314)
    permit recovers with ECDSA and requires signer == owner with no ERC-1271 path; direct approve works; total supply
    0 at block; reader dropped the author''s question on role holders as the card claims nothing about them'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the xDEUS proxy runs an implementation whose permit recovers with ECDSA and compares to the holder with no ERC-1271 path, approve is direct, and supply is 0 at the block. All 20 checks pass."
  claims: "8d530e51003923cb6281f57c2d5b93dc70757598e5a742241bcb7d8ce335c291"
related: []
---

## What happens

xDEUS lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Total supply is zero at the block, so no xDEUS exists to spend.

## Evidence

- [permit](https://etherscan.io/address/0x8884c7dc7c92e7951def95e521a6392c6bea3314#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8884c7dc7c92e7951def95e521a6392c6bea3314#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a#readContract) is zero at the block, so no xDEUS exists to spend.

## Reviewer notes

### Mechanism

0x1204990d6b3d5b6d2adc6cb8d4c9b6f03dbd969a is an OpenZeppelin TransparentUpgradeableProxy, initialized (initialize reverts), whose EIP-1967 implementation slot holds 0x8884c7dc7c92e7951def95e521a6392c6bea3314, verified xDEUS. xDEUS inherits ERC20Upgradeable and ERC20PermitUpgradeable. permit (draft-ERC20PermitUpgradeable.sol lines 56-75) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 71), requires signer == owner (line 72) and calls _approve(owner, spender, value) (line 74). It never asks the holder's account; neither ERC-1271 selector is in the bytecode. ERC20Upgradeable.approve (lines 141-145) sets the caller's own allowance with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for such a holder; an EIP-7702 delegation still recovers. The proxy admin is ProxyAdmin 0xedae..., owned by Timelock 0x22b6... (min delay 259,200 seconds); upgradeTo from the admin succeeds. Total supply is 0; mint (xDEUS.sol lines 24-26) is gated by MINTER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271 path: permit never asks the holder's account, and neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation bytecode.
- Ruled out: Direct path missing: approve is in the code, and an eth_call of approve through the proxy from a fresh address returns true.
- Ruled out: Unused implementation: this address is the initialized proxy (name xDEUS; initialize reverts), not the uninitialized implementation 0x8884c7dc7c92e7951def95e521a6392c6bea3314; the implementation alone answers no name.
- Ruled out: Path closed: supply is 0, but permit is live (a bad signature reverts 'ERC20Permit: invalid signature') and the admin can upgrade (upgradeTo succeeds from the admin), so the token is dormant, not closed.
- Ruled out: Fixed gas or breaks by itself: the recovery is the Solidity ecrecover builtin (ECDSAUpgradeable.sol line 157), no fixed gas amount; the dossier has no replay of this address.
- Ruled out: Second signed path: the only recovery in the source is permit and the ECDSA library it calls; mint is gated by MINTER_ROLE and takes no signature.
- Ruled out: Re-checked later: permit sets the allowance immediately and the holder can change it by approve.
- Ruled out: Copies: the dossier lists no other addresses running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
