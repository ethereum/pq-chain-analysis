---
id: poaconstellationoracle-81c1001e-rotate-signer-before-migrating
format: 2
title: Dormant NodeSet yield oracle needs a new signer if its key's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the oracle key's account takes real code; the admin Safe can grant the role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81c1001e1621d05be250814123cc81bbb244cb07'
  name: PoAConstellationOracle
  project: nodeset
  code: verified
  code_url: https://etherscan.io/address/0x9c778410221841a35e0eea0e82e27cce78ee3c27#code
  proxy_of: '0x9c778410221841a35e0eea0e82e27cce78ee3c27'
  copies: 4
  family: b3c205087e9fb562668d07b8854537e6
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the oracle role to a new key and revoke the old one before the oracle signer's account takes real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x9c778410221841a35e0eea0e82e27cce78ee3c27'
  file: contracts/Constellation/PoAConstellationOracle.sol
  line: 78
  has: address recoveredAddress = ECDSA.recover(
  says: setTotalYieldAccrued recovers the report's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x9c778410221841a35e0eea0e82e27cce78ee3c27'
  file: contracts/Constellation/PoAConstellationOracle.sol
  line: 90
  has: _directory.hasRole(Constants.ADMIN_ORACLE_ROLE, recoveredAddress),
  says: the recovered signer must hold ADMIN_ORACLE_ROLE in the directory, else the report reverts
  for:
  - evidence-1
  - justification
  - what
- id: vaultread
  source: '0x9c778410221841a35e0eea0e82e27cce78ee3c27'
  file: contracts/Constellation/WETHVault.sol
  line: 193
  has: getTotalYieldAccrued();
  says: the WETH vault reads the yield this oracle reports
  for:
  - what
- id: dirptr
  call: '0x4343743dbc46f67d3340b45286d8cdc13c8575de'
  fn: getOracleAddress()(address)
  is: '0x81c1001e1621d05be250814123cc81bbb244cb07'
  says: the protocol's directory names this proxy as its oracle
  for:
  - what
- id: grant
  source: '0x9c778410221841a35e0eea0e82e27cce78ee3c27'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a role's admin can grant it to a new account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x9c778410221841a35e0eea0e82e27cce78ee3c27'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a role's admin can revoke it from the old account
  for:
  - action
- id: roleadmin
  call: '0x4343743dbc46f67d3340b45286d8cdc13c8575de'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xdda624b3662baf31aa915881b356244968cde3515a35d4018b798d68391991c6'
  is: '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  says: the admin of ADMIN_ORACLE_ROLE is ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x4343743dbc46f67d3340b45286d8cdc13c8575de'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xa4539a9ece2a653afc7c8dd49d27dd079ed19d00'
  is: true
  says: the Safe 0xa453...9d00 holds ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0xa4539a9ece2a653afc7c8dd49d27dd079ed19d00'
  fn: getThreshold()(uint256)
  is: 3
  says: the admin Safe needs 3 signatures
  for:
  - evidence-2
- id: owners
  call: '0xa4539a9ece2a653afc7c8dd49d27dd079ed19d00'
  fn: getOwners()(address[])
  is:
  - '0x7afab8a8b8c6b6c5c2bb1035e64c2d4f7f84e299'
  - '0xcb8f6ed32121c910127079277fcbef73241424e3'
  - '0x23c910023a65a2a18f0b5c8ad1206530d75ce0f7'
  - '0x63e7549ea16f52bcb0415b308f17f3fee6415138'
  - '0xd81a416d7dc74343a63f4123f84c00752ded1211'
  says: the admin Safe has 5 owners
  for:
  - notes
- id: signerrole
  call: '0x4343743dbc46f67d3340b45286d8cdc13c8575de'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdda624b3662baf31aa915881b356244968cde3515a35d4018b798d68391991c6'
  - '0xb5f6eede05036a42af492638ec0a1704e7ce7894'
  is: true
  says: 0xb5f6...7894 holds ADMIN_ORACLE_ROLE at the block
  for:
  - evidence-3
- id: signercode
  code: '0xb5f6eede05036a42af492638ec0a1704e7ce7894'
  is: empty
  says: the oracle signing key's account has no code
  for:
  - notes
- id: lasttx
  tx: '0x007b1cf8579ccfa1387a2566a7995ee4c834498fdcf0bb26dd6f9adb7fef9fde'
  to: '0x81c1001e1621d05be250814123cc81bbb244cb07'
  ok: true
  says: a setTotalYieldAccrued call to this proxy succeeded
  for:
  - evidence-3
- id: lastlog
  logs: '0x81c1001e1621d05be250814123cc81bbb244cb07'
  topic: '0x381cfb7939de0da388da877121c7cb5bd384c127cbcbac2f26aea626d92a0d63'
  from: 22472087
  to: 22472087
  count: 1
  says: that transaction emitted TotalYieldAccruedUpdated from this proxy
  for:
  - evidence-3
- id: ecrec
  call: '0x0000000000000000000000000000000000000001'
  data: '0x76571dec76571f04ebe4d943249e5b3725c8aa52d4e88f6046664401ac642cd3000000000000000000000000000000000000000000000000000000000000001bdbb2d9e56b14d9af45d1defaf9ec608c55c9fb7f36a06eca0b83fe732a50638968c11ad97d0692f0a219dac61259d73f621a580c5170be4f3f3e1a79cc04640f'
  is: '0x000000000000000000000000b5f6eede05036a42af492638ec0a1704e7ce7894'
  says: the last report's signature, over its EIP-191 hash of (0, 0, 1747111538, this address, chain 1), recovers
    0xb5f6...7894
  for:
  - evidence-3
- id: yield
  call: '0x81c1001e1621d05be250814123cc81bbb244cb07'
  fn: getTotalYieldAccrued()(int256)
  is: 0
  says: the stored yield is zero at the block
  for:
  - evidence-3
- id: lastupd
  call: '0x81c1001e1621d05be250814123cc81bbb244cb07'
  fn: getLastUpdatedTotalYieldAccrued()(uint256)
  is: 1747112435
  says: the last report was stored at timestamp 1747112435, the time of block 22,472,087
  for:
  - evidence-3
  - what
- id: vaultweth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb22d59b73d7a6f3a8a83a214becc67eb3b511fe'
  is: 157151653229835304038
  says: the vault that reads this oracle holds about 157.15 WETH
  for:
  - notes
- id: team
  source: '0x9c778410221841a35e0eea0e82e27cce78ee3c27'
  file: contracts/Constellation/PoAConstellationOracle.sol
  line: 16
  has: For more information, visit https://nodeset.io
  says: the verified source names NodeSet as the team behind this oracle
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-81c1001e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: PoAConstellationOracle accepts a yield report only from an ECDSA signer
    holding the oracle role (no ERC-1271); the admin Safe can grant the role to a new key. Reader applied the refuter''s
    objection: the card now says the oracle has taken no report since 13 May 2025. Refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setTotalYieldAccrued needs ECDSA.recover plus the directory's oracle role (lines 78, 90); a 3-of-5 Safe holding ADMIN_ROLE administers that role; the node confirms the signer and last update."
  claims: "b8b9b6fcf3b4a1c279053e9a10f8704ab1ca109337a78c50b206c694cf644997"
related: []
---

## What happens

This oracle reports yield for NodeSet's Constellation ETH vault if its ECDSA signer holds the oracle role. It has taken no report since 13 May 2025. If that key's account takes real code, reports fail until the admin Safe grants the role to a new key; a 7702 delegation still works.

## Evidence

- [setTotalYieldAccrued](https://etherscan.io/address/0x9c778410221841a35e0eea0e82e27cce78ee3c27#code) recovers the report's signer with ECDSA and requires it to hold the directory's oracle role.
- A 3-of-5 [Safe](https://etherscan.io/address/0xa4539a9ece2a653afc7c8dd49d27dd079ed19d00) holds the directory's admin role, which administers the oracle role and can grant it to a new key.
- The [last report](https://etherscan.io/tx/0x007b1cf8579ccfa1387a2566a7995ee4c834498fdcf0bb26dd6f9adb7fef9fde) was signed by the key that holds the oracle role today, and set the yield to zero.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running PoAConstellationOracle. setTotalYieldAccrued (lines 77-122) hashes the yield, expected oracle error, timestamp, this address and the chain id, recovers the signer with OpenZeppelin ECDSA.recover (line 78) and requires _directory.hasRole(ADMIN_ORACLE_ROLE, signer) (line 90), then stores the yield and resets the operator distributor's oracle error. The directory (0x4343...75de) names this proxy as its oracle, and WETHVault.getDistributableYield reads getTotalYieldAccrued (line 193); the vault 0xbb22...11fe holds about 157.15 WETH at the block. The role admin of ADMIN_ORACLE_ROLE is ADMIN_ROLE (getRoleAdmin), held by a 3-of-5 Safe 1.4.1 (0xa453...9d00), which can grantRole and revokeRole (AccessControlUpgradeable lines 151 and 166). The last report (tx 0x007b...9fde, block 22,472,087) carries a signature that recovers 0xb5f6...7894, which holds ADMIN_ORACLE_ROLE at the block, has no code and nonce 0 (an off-chain signing key). getLastUpdatedTotalYieldAccrued is 1747112435 (2025-05-13) and the stored yield is 0 at the block, so the oracle has not been updated since then; it is not closed, the role holder can still post reports.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: setTotalYieldAccrued calls only ECDSA.recover then hasRole (lines 77-92); OpenZeppelin ECDSA 4.9 has no ERC-1271 path.
- Ruled out: a second path that sets the yield without a signature: the oracle has no other setter of _totalYieldAccrued; the directory admin can instead point the directory at another oracle (setOracle) or upgrade it through the long timelock.
- Ruled out: a gas amount fixed in the code: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: unused implementation: this is the proxy, and the directory's getOracleAddress returns this address at the block.
- Ruled out: the signing key already having code: 0xb5f6...7894 has empty code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132. Holds.
