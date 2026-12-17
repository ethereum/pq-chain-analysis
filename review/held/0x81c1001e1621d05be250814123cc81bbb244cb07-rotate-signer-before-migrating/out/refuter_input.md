# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Dormant NodeSet yield oracle needs a new signer if its key's account takes code

Contract: PoAConstellationOracle 0x81c1001e1621d05be250814123cc81bbb244cb07 · project nodeset
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x9c778410221841a35e0eea0e82e27cce78ee3c27#code)

Why this severity: Breaks only if the oracle key's account takes real code; the admin Safe can grant the role to a new key first.

What happens: This oracle reports yield for NodeSet's Constellation ETH vault if its ECDSA signer holds the oracle role. It has taken no report since 13 May 2025. If that key's account takes real code, reports fail until the admin Safe grants the role to a new key; a 7702 delegation still works.

What the team can do: Grant the oracle role to a new key and revoke the old one before the oracle signer's account takes real code.

Evidence:
- [setTotalYieldAccrued](https://etherscan.io/address/0x9c778410221841a35e0eea0e82e27cce78ee3c27#code) recovers the report's signer with ECDSA and requires it to hold the directory's oracle role.
- A 3-of-5 [Safe](https://etherscan.io/address/0xa4539a9ece2a653afc7c8dd49d27dd079ed19d00) holds the directory's admin role, which administers the oracle role and can grant it to a new key.
- The [last report](https://etherscan.io/tx/0x007b1cf8579ccfa1387a2566a7995ee4c834498fdcf0bb26dd6f9adb7fef9fde) was signed by the key that holds the oracle role today, and set the yield to zero.

# Sentences of What happens

- what-1: This oracle reports yield for NodeSet's Constellation ETH vault if its ECDSA signer holds the oracle role. It has taken no report since 13 May 2025.  (checks: recover, role, vaultread, dirptr, lastupd)
- what-2: If that key's account takes real code, reports fail until the admin Safe grants the role to a new key; a 7702 delegation still works.  (checks: recover, role, grant, roleadmin, admin)

# Other parts and their checks

- evidence-1: checks recover, role
- evidence-2: checks admin, threshold, roleadmin, grant
- evidence-3: checks lasttx, lastlog, ecrec, signerrole, yield, lastupd
- justification: checks recover, role, grant, roleadmin, admin
- action: checks grant, revoke, roleadmin, admin
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "nodeset"}

# The author's checks, as run

- [ok] recover: setTotalYieldAccrued recovers the report's signer with ECDSA
    {"source": "0x9c778410221841a35e0eea0e82e27cce78ee3c27", "file": "contracts/Constellation/PoAConstellationOracle.sol", "line": 78, "has": "address recoveredAddress = ECDSA.recover("}
    found: contracts/Constellation/PoAConstellationOracle.sol lines 78-78: address recoveredAddress = ECDSA.recover(
- [ok] role: the recovered signer must hold ADMIN_ORACLE_ROLE in the directory, else the report reverts
    {"source": "0x9c778410221841a35e0eea0e82e27cce78ee3c27", "file": "contracts/Constellation/PoAConstellationOracle.sol", "line": 90, "has": "_directory.hasRole(Constants.ADMIN_ORACLE_ROLE, recoveredAddress),"}
    found: contracts/Constellation/PoAConstellationOracle.sol lines 90-90: _directory.hasRole(Constants.ADMIN_ORACLE_ROLE, recoveredAddress),
- [ok] vaultread: the WETH vault reads the yield this oracle reports
    {"source": "0x9c778410221841a35e0eea0e82e27cce78ee3c27", "file": "contracts/Constellation/WETHVault.sol", "line": 193, "has": "getTotalYieldAccrued();"}
    found: contracts/Constellation/WETHVault.sol lines 193-193: int256 outstandingYield = (IConstellationOracle(getDirectory().getOracleAddress())).getTotalYieldAccrued();
- [ok] dirptr: the protocol's directory names this proxy as its oracle
    {"call": "0x4343743dbc46f67d3340b45286d8cdc13c8575de", "fn": "getOracleAddress()(address)", "is": "0x81c1001e1621d05be250814123cc81bbb244cb07"}
    found: 0x81c1001e1621d05be250814123cc81bbb244cb07
- [ok] grant: a role's admin can grant it to a new account
    {"source": "0x9c778410221841a35e0eea0e82e27cce78ee3c27", "file": "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol", "line": 151, "has": "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"}
    found: @openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol lines 151-151: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] revoke: a role's admin can revoke it from the old account
    {"source": "0x9c778410221841a35e0eea0e82e27cce78ee3c27", "file": "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol", "line": 166, "has": "function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"}
    found: @openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol lines 166-166: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] roleadmin: the admin of ADMIN_ORACLE_ROLE is ADMIN_ROLE
    {"call": "0x4343743dbc46f67d3340b45286d8cdc13c8575de", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0xdda624b3662baf31aa915881b356244968cde3515a35d4018b798d68391991c6"], "is": "0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775"}
    found: 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
- [ok] admin: the Safe 0xa453...9d00 holds ADMIN_ROLE
    {"call": "0x4343743dbc46f67d3340b45286d8cdc13c8575de", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xa4539a9ece2a653afc7c8dd49d27dd079ed19d00"], "is": true}
    found: True
- [ok] threshold: the admin Safe needs 3 signatures
    {"call": "0xa4539a9ece2a653afc7c8dd49d27dd079ed19d00", "fn": "getThreshold()(uint256)", "is": 3}
    found: 3
- [ok] owners: the admin Safe has 5 owners
    {"call": "0xa4539a9ece2a653afc7c8dd49d27dd079ed19d00", "fn": "getOwners()(address[])", "is": ["0x7afab8a8b8c6b6c5c2bb1035e64c2d4f7f84e299", "0xcb8f6ed32121c910127079277fcbef73241424e3", "0x23c910023a65a2a18f0b5c8ad1206530d75ce0f7", "0x63e7549ea16f52bcb0415b308f17f3fee6415138", "0xd81a416d7dc74343a63f4123f84c00752ded1211"]}
    found: ('0x7afab8a8b8c6b6c5c2bb1035e64c2d4f7f84e299', '0xcb8f6ed32121c910127079277fcbef73241424e3', '0x23c910023a65a2a18f0b5c8ad1206530d75ce0f7', '0x63e7549ea16f52bcb0415b308f17f3fee6415138', '0xd81a416d7dc7
- [ok] signerrole: 0xb5f6...7894 holds ADMIN_ORACLE_ROLE at the block
    {"call": "0x4343743dbc46f67d3340b45286d8cdc13c8575de", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xdda624b3662baf31aa915881b356244968cde3515a35d4018b798d68391991c6", "0xb5f6eede05036a42af492638ec0a1704e7ce7894"], "is": true}
    found: True
- [ok] signercode: the oracle signing key's account has no code
    {"code": "0xb5f6eede05036a42af492638ec0a1704e7ce7894", "is": "empty"}
    found: empty, 0 bytes
- [ok] lasttx: a setTotalYieldAccrued call to this proxy succeeded
    {"tx": "0x007b1cf8579ccfa1387a2566a7995ee4c834498fdcf0bb26dd6f9adb7fef9fde", "to": "0x81c1001e1621d05be250814123cc81bbb244cb07", "ok": true}
    found: block 22,472,087, to 0x81c1001e1621d05be250814123cc81bbb244cb07, succeeded
- [ok] lastlog: that transaction emitted TotalYieldAccruedUpdated from this proxy
    {"logs": "0x81c1001e1621d05be250814123cc81bbb244cb07", "topic": "0x381cfb7939de0da388da877121c7cb5bd384c127cbcbac2f26aea626d92a0d63", "from": 22472087, "to": 22472087, "count": 1}
    found: 1 logs in blocks 22,472,087 to 22,472,087, the last in block 22,472,087
- [ok] ecrec: the last report's signature, over its EIP-191 hash of (0, 0, 1747111538, this address, chain 1), recovers 0xb5f6...7894
    {"call": "0x0000000000000000000000000000000000000001", "data": "0x76571dec76571f04ebe4d943249e5b3725c8aa52d4e88f6046664401ac642cd3000000000000000000000000000000000000000000000000000000000000001bdbb2d9e56b14d9af45d1defaf9ec608c55c9fb7f36a06eca0b83fe732a50638968c11ad97d0692f0a219dac61259d73f621a580c5170be4f3f3e1a79cc04640f", "is": "0x000000000000000000000000b5f6eede05036a42af492638ec0a1704e7ce7894"}
    found: 0x000000000000000000000000b5f6eede05036a42af492638ec0a1704e7ce7894
- [ok] yield: the stored yield is zero at the block
    {"call": "0x81c1001e1621d05be250814123cc81bbb244cb07", "fn": "getTotalYieldAccrued()(int256)", "is": 0}
    found: 0
- [ok] lastupd: the last report was stored at timestamp 1747112435, the time of block 22,472,087
    {"call": "0x81c1001e1621d05be250814123cc81bbb244cb07", "fn": "getLastUpdatedTotalYieldAccrued()(uint256)", "is": 1747112435}
    found: 1747112435
- [ok] vaultweth: the vault that reads this oracle holds about 157.15 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0xbb22d59b73d7a6f3a8a83a214becc67eb3b511fe"], "is": 157151653229835304038}
    found: 157151653229835304038
- [ok] team: the verified source names NodeSet as the team behind this oracle
    {"source": "0x9c778410221841a35e0eea0e82e27cce78ee3c27", "file": "contracts/Constellation/PoAConstellationOracle.sol", "line": 16, "has": "For more information, visit https://nodeset.io"}
    found: contracts/Constellation/PoAConstellationOracle.sol lines 16-16: * For more information, visit https://nodeset.io
