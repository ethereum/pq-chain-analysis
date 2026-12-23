---
id: usdplus-be211d65-signed-shortcut-lost
format: 2
title: Dinari stablecoin permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve still sets the allowance, and no tokens
  exist yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  name: UsdPlus
  project: dinari
  code: verified
  code_url: https://etherscan.io/address/0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b#code
  proxy_of: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  says: the EIP-1967 implementation slot of the proxy holds 0xab3e...ef4b
  for:
  - evidence-2
  - what
- id: proxy-code
  code: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  is: contract
  bytes: 130
  says: the address is a contract with the 130-byte ERC-1967 proxy code
  for:
  - notes
- id: token-name
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  fn: name()(string)
  is: USD+
  says: the token's name is USD+
  for:
  - what
- id: permit-selector
  selector: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation runtime code has the permit function
  for:
  - what
- id: approve-selector
  selector: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  fn: approve(address,uint256)
  says: the implementation runtime code has the approve function
  for:
  - what
- id: permit-recover
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - what
- id: permit-match
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner))
  says: permit reverts with InvalidPermit unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: lib/solady/src/tokens/ERC20.sol
  line: 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: permit stores the allowance for the spender
  for:
  - evidence-1
- id: approve-direct
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 200
  - 203
  has: mstore(0x00, caller()) sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the allowance of the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation runtime code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation runtime code has no legacy ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: supply
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - evidence-2
  - justification
  - what
- id: admin-role0
  call: '0x1f96d1656a6500e526e92b19eaa894a6a7647aba'
  fn: hasRole(address,uint8)(bool)
  args:
  - '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
  - 0
  is: true
  says: 0x4dd6...ec36 holds the default admin role
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: admin-role4
  call: '0x1f96d1656a6500e526e92b19eaa894a6a7647aba'
  fn: hasRole(address,uint8)(bool)
  args:
  - '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
  - 4
  is: true
  says: 0x4dd6...ec36 holds the deployer role
  for:
  - what
- id: admin-role2
  call: '0x1f96d1656a6500e526e92b19eaa894a6a7647aba'
  fn: hasRole(address,uint8)(bool)
  args:
  - '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
  - 2
  is: true
  says: 0x4dd6...ec36 holds the token operator role
  for:
  - notes
- id: admin-eoa
  code: '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
  - what
- id: admin-roles
  call: '0x1f96d1656a6500e526e92b19eaa894a6a7647aba'
  fn: userRoles(address)(bytes32)
  args:
  - '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
  is: '0x0000000000000000000000000000000000000000000000000000000000000017'
  says: '0x4dd6...ec36 has the role bitmap 0x17: roles 0, 1, 2 and 4'
  for:
  - notes
- id: admin-nonce
  nonce: '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
  is: 726
  says: the admin account's nonce is 726 at the block, so it is a live account
  for:
  - what
- id: set-limits-source
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: src/tokens/usdplus/UsdPlus.sol
  lines:
  - 151
  - 156
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: setIssuerLimits sets an issuer's mint and burn limits and only the default admin can call it
  for:
  - evidence-3
  - what
- id: set-limits-sim
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  data: '0x6113f83a0000000000000000000000004dd64ce164b74f1f27b414385323b0ba81c5ec3600000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
  is: 0x
  says: a simulated setIssuerLimits call from the admin account succeeds
  for:
  - evidence-3
  - justification
  - what
- id: set-limits-denied
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  data: '0x6113f83a0000000000000000000000004dd64ce164b74f1f27b414385323b0ba81c5ec3600000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000f4240'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'AC: unauthorized'
  says: the same call from an account without the role reverts
  for:
  - evidence-3
  - what
- id: mint-source
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: src/tokens/usdplus/UsdPlus.sol
  lines:
  - 161
  - 164
  has: _useMintingLimits(_msgSender(), value);
  says: mint spends the caller's issuer limit before minting
  for:
  - evidence-3
- id: mint-limit-source
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: src/tokens/usdplus/ERC7281/ERC7281Min.sol
  line: 94
  has: if (currentLimit < value) revert ERC7281_LimitExceeded();
  says: a mint above the caller's current limit reverts
  for:
  - evidence-3
- id: mint-sim
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  data: '0x40c10f190000000000000000000000004dd64ce164b74f1f27b414385323b0ba81c5ec360000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
  reverts_with: '0x9a047dc9'
  says: a mint from the admin reverts with ERC7281_LimitExceeded because no limit is set yet
  for:
  - evidence-3
- id: mint-override
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  data: '0x40c10f190000000000000000000000004dd64ce164b74f1f27b414385323b0ba81c5ec360000000000000000000000000000000000000000000000000000000000000001'
  from: '0x4dd64ce164b74f1f27b414385323b0ba81c5ec36'
  override:
    '0xbe211d6516acedcb1dc68f5a32c755436588a994':
      stateDiff:
        '0x103218e836d082de321a1cc400c3ff12e591c979a348804176b8ae26dedb33fb': '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  is: 0x
  says: with a mint limit set for the admin, the same mint succeeds
  for:
  - evidence-3
- id: upgrade-source
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: src/tokens/usdplus/UsdPlus.sol
  lines:
  - 224
  - 232
  has: require(hasRole(msg.sender, DEPLOYER_ROLE), "Unauthorized");
  says: only an account with the deployer role can upgrade the proxy
  for:
  - what
- id: upgrade-selector
  selector: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation runtime code has the UUPS upgrade function
  for:
  - what
- id: impl-locked
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: src/tokens/usdplus/UsdPlus.sol
  lines:
  - 57
  - 59
  has: _disableInitializers();
  says: the implementation constructor disables its own initializers
  for:
  - notes
- id: proxy-init
  storage: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 5
  says: the proxy is initialized at version 5
  for:
  - notes
- id: access-control
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  fn: accessControl()(address)
  is: '0x1f96D1656a6500e526E92B19EAA894A6A7647ABa'
  says: the proxy's access control is the diamond at 0x1f96...7ABa
  for:
  - notes
- id: transfer-restrictor
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  fn: transferRestrictor()(address)
  is: '0x1f96D1656a6500e526E92B19EAA894A6A7647ABa'
  says: the proxy's transfer restrictor is the same diamond
  for:
  - notes
- id: treasury
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  fn: treasury()(address)
  is: '0xFdbAFa3772F2F125E3D169a1f383207E5b5E937E'
  says: the proxy's treasury is 0xFdbA...937E
  for:
  - notes
- id: balance-per-share
  call: '0xbe211d6516acedcb1dc68f5a32c755436588a994'
  fn: balancePerShare()(uint128)
  is: 1000000000000000000
  says: the balance per share is 1e18 at the block
  for:
  - notes
- id: team
  source: '0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b'
  file: src/tokens/usdplus/UsdPlus.sol
  line: 17
  has: /// @author Dinari (https://github.com/dinaricrypto/usdplus-contracts/blob/main/src/UsdPlus.sol)
  says: the verified source names Dinari as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-be211d65, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: UsdPlus proxy 0xbe211d65 (implementation 0xab3ea7db, verified; initialized at version 5, admin 0x4dd6...ec36
    is a live EOA holding default-admin and deployer roles in the diamond 0x1f96...7ABa): Solady permit calls ecrecover
    with all gas and reverts InvalidPermit unless it equals the holder, while approve sets the caller''s allowance
    directly; under EIP-8151 permit stops for holders whose accounts take real code (an EIP-7702 delegation keeps
    working). PQ-19 INFORMATIONAL migration notice: nothing is locked, the proxy holds $0 and totalSupply is 0 at
    the block; the live admin can set issuer limits and mint to restart the token. Neither ERC-1271 selector is
    in the implementation. Project dinari backed by the verified source''s author line. Refuter agreed; no correction
    made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: UsdPlus's Solady permit compares ecrecover with the named owner and reverts otherwise, with direct approve beside it; the proxy is initialized and supply is 0 with a live admin."
  claims: "235424b308c7da9b6004384dd5984a04f888be0a521cf422c027e84714778277"
related: []
---

## What happens

This upgradeable USD+ token lets permit set an allowance when ecrecover returns the holder; approve sets it directly. No tokens exist at the block; an admin with no code can set a mint limit. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b#code) calls ecrecover with all remaining gas and reverts with InvalidPermit unless the result equals the holder; approve sets the caller's allowance with no signature.
- [The proxy](https://etherscan.io/address/0xbe211d6516acedcb1dc68f5a32c755436588a994#readContract) points at the verified implementation and has totalSupply 0; its admin account with no code holds the default admin role.
- [The access control](https://etherscan.io/address/0x1f96D1656a6500e526E92B19EAA894A6A7647ABa#readContract) lets that admin call setIssuerLimits; a mint from it reverts with ERC7281_LimitExceeded until a limit is set.

## Reviewer notes

### Mechanism

The proxy 0xbe211d6516acedcb1dc68f5a32c755436588a994 has implementation 0xab3ea7dbe170cfa8ab718d5d90ab86ee316eef4b (UsdPlus, verified) in its EIP-1967 slot. UsdPlus inherits Solady ERC20, whose permit (lib/solady/src/tokens/ERC20.sol lines 389-469) hashes the EIP-712 permit with the owner's nonce, calls ecrecover with gas() (line 448), reverts InvalidPermit unless the result equals owner (lines 454-456), and stores the allowance (line 463). There is no ERC-1271 branch. approve (lines 186-206) stores caller()'s allowance with no signature. State at block 26,438,999: initialized version 5; accessControl and transferRestrictor 0x1f96D1656a6500e526E92B19EAA894A6A7647ABa; treasury 0xFdbAFa3772F2F125E3D169a1f383207E5b5E937E; balancePerShare 1e18; totalSupply 0. Account 0x4dd64ce164b74f1f27b414385323b0ba81c5ec36 has no code, nonce 726, and userRoles 0x17: roles 0 (default admin), 1, 2 (token operator), 4 (deployer). setIssuerLimits (UsdPlus lines 151-156) requires DEFAULT_ADMIN_ROLE; a call from it succeeds (another account gets AC: unauthorized). mint (lines 161-164) spends the caller's issuer limit (ERC7281Min line 94): a mint from it reverts ERC7281_LimitExceeded today and succeeds when its mintMaxLimit slot is overridden to max. _authorizeUpgrade (lines 224-232) requires DEPLOYER_ROLE, also held by it. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for that owner; a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither isValidSignature selector is in the implementation's runtime code and permit has no such call.
- Ruled out: a failure with nobody migrating: ecrecover gets all remaining gas (ERC20.sol line 448), not a fixed 3,000.
- Ruled out: another party holding a signature the token checks later: permit is spent in the same call that uses it, so this is not a later re-check.
- Ruled out: another signed path: the verified source has no ecrecover or recover call other than permit.
- Ruled out: an unused implementation: this row is the initialized proxy itself; implementation 0xab3ea7db locks its own initializers in the constructor.
- Ruled out: a closed path: admin 0x4dd64ce164b74f1f27b414385323b0ba81c5ec36 has no code and holds the default admin and deployer roles; a simulated setIssuerLimits call from it succeeds, and a mint succeeds once its limit is set, so the dormant token can be restarted.
- Ruled out: a transfer-restrictor block: the same admin account holds TOKEN_OPERATOR_ROLE (role 2), which checkTransferRestricted (UsdPlus lines 104-118) lets bypass the blacklist check.
- Ruled out: value at this address: 0 ETH and no priced tokens; the token's total supply is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
