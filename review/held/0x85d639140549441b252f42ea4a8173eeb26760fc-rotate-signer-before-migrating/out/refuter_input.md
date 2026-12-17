# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MemeTournament signer keys must be replaced before moving to real code

Contract: MemeTournament 0x85d639140549441b252f42ea4a8173eeb26760fc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x85d639140549441b252f42ea4a8173eeb26760fc#code)

Why this severity: Works until a role signer moves to real code; the access manager can grant the role to a new key first.

What happens: MemeTournament lets an NFT owner enter a tournament or claim a reward only with an ECDSA signature from a key holding the participation or reward role; one key outside the deployer holds both. A role key whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Grant the signing roles to a new key with updateRole before 0x4c0bc5f9…8ee3 or the deployer moves its account to real code.

Evidence:
- [participate and claim](https://etherscan.io/address/0x85d639140549441b252f42ea4a8173eeb26760fc#code) recover the EIP-712 signer with ECDSA and require it to hold the participation or reward role.
- [updateRole](https://etherscan.io/address/0x85d639140549441b252f42ea4a8173eeb26760fc#code) lets the access manager grant roles; the deployer, an account without code, holds every role.
- [Role grant](https://etherscan.io/tx/0xb88e596581bd8f16297067a53360ef64b70926f0095927e07d97926f13aae0af): the deployer gives both signing roles to 0x4c0bc5f9…8ee3, an account without code.

# Sentences of What happens

- what-1: MemeTournament lets an NFT owner enter a tournament or claim a reward only with an ECDSA signature from a key holding the participation or reward role; one key outside the deployer holds both.  (checks: ecdsa, part, reward, signer-roles)
- what-2: A role key whose account moves to real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa)

# Other parts and their checks

- evidence-1: checks ecdsa, part, reward
- evidence-2: checks rotate, mgrcheck, deployer-roles, deployer-eoa
- evidence-3: checks grant-log, signer-roles, signer-eoa, grant-tx
- justification: checks ecdsa, part, reward, rotate, mgrcheck
- action: checks rotate, mgrcheck, deployer-roles, signer-roles
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the signed message's signer is recovered with plain ECDSA
    {"source": "0x85d639140549441b252f42ea4a8173eeb26760fc", "file": "MemeTournament.sol", "line": 1802, "has": "address signer = ECDSA.recover(digest, v, r, s);"}
    found: MemeTournament.sol lines 1802-1802: address signer = ECDSA.recover(digest, v, r, s);
- [ok] part: participate requires the recovered signer to hold the participation role
    {"source": "0x85d639140549441b252f42ea4a8173eeb26760fc", "file": "MemeTournament.sol", "line": 1620, "has": "require(isOperatorInRole(signer, ROLE_PARTICIPATION_MANAGER), \"access denied\");"}
    found: MemeTournament.sol lines 1620-1620: require(isOperatorInRole(signer, ROLE_PARTICIPATION_MANAGER), "access denied");
- [ok] reward: claim requires the recovered signer to hold the reward role
    {"source": "0x85d639140549441b252f42ea4a8173eeb26760fc", "file": "MemeTournament.sol", "line": 1687, "has": "require(isOperatorInRole(signer, ROLE_REWARD_MANAGER), \"access denied\");"}
    found: MemeTournament.sol lines 1687-1687: require(isOperatorInRole(signer, ROLE_REWARD_MANAGER), "access denied");
- [ok] rotate: updateRole sets another address's roles
    {"source": "0x85d639140549441b252f42ea4a8173eeb26760fc", "file": "MemeTournament.sol", "lines": [1042, 1047], "has": "userRoles[operator] = evaluateBy(msg.sender, userRoles[operator], role);"}
    found: MemeTournament.sol lines 1042-1047: function updateRole(address operator, uint256 role) public { // caller must have a permission to update user roles requi
- [ok] mgrcheck: only a caller with the access manager role can call updateRole
    {"source": "0x85d639140549441b252f42ea4a8173eeb26760fc", "file": "MemeTournament.sol", "line": 1044, "has": "require(isSenderInRole(ROLE_ACCESS_MANAGER), \"access denied\");"}
    found: MemeTournament.sol lines 1044-1044: require(isSenderInRole(ROLE_ACCESS_MANAGER), "access denied");
- [ok] deployer-roles: the deployer holds every role, including access manager, participation and reward
    {"call": "0x85d639140549441b252f42ea4a8173eeb26760fc", "fn": "userRoles(address)(uint256)", "args": ["0xcd316752ef2a1af72c3431817f30d7156b0d78e7"], "is": "115792089237316195423570985008687907853269984665640564039457584007913129639935"}
    found: 115792089237316195423570985008687907853269984665640564039457584007913129639935
- [ok] deployer-eoa: the deployer's account has no code at the block
    {"code": "0xcd316752ef2a1af72c3431817f30d7156b0d78e7", "is": "empty"}
    found: empty, 0 bytes
- [ok] deploy: the creation transaction of this contract, sent by the deployer
    {"tx": "0xbed091476c170a5984f3c239fd0a9b66d821cd9c60c90726d20c58827e4adaa4", "ok": true}
    found: block 17,641,030, to None, succeeded
- [ok] mcft-bal: the contract holds no MCFT
    {"call": "0xcf86f09accd244e3c81ec2bc335c53939ee0248e", "fn": "balanceOf(address)(uint256)", "args": ["0x85d639140549441b252f42ea4a8173eeb26760fc"], "is": "0"}
    found: 0
- [ok] eth-bal: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x85d639140549441b252f42ea4a8173eeb26760fc"], "is": "0"}
    found: 0
- [ok] nextid: nextId is still 1
    {"call": "0x85d639140549441b252f42ea4a8173eeb26760fc", "fn": "nextId()(uint96)", "is": "1"}
    found: 1
- [ok] signer-roles: 0x4c0bc5f9... holds 0xc0000: the participation and reward roles, nothing else
    {"call": "0x85d639140549441b252f42ea4a8173eeb26760fc", "fn": "userRoles(address)(uint256)", "args": ["0x4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3"], "is": "786432"}
    found: 786432
- [ok] signer-eoa: the signing key's account has no code at the block
    {"code": "0x4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3", "is": "empty"}
    found: empty, 0 bytes
- [ok] grant-log: the deployer granted both signing roles to 0x4c0bc5f9... in block 17,662,815
    {"logs": "0x85d639140549441b252f42ea4a8173eeb26760fc", "topic": "0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f", "from": 17662815, "to": 17662815, "count": 1, "has": "4c0bc5f9cba502e171e0aae60c76f5b9c2e48ee3"}
    found: 1 logs in blocks 17,662,815 to 17,662,815, the last in block 17,662,815
- [ok] old-signer-roles: the earlier signing key 0x208c27ac... holds no role at the block
    {"call": "0x85d639140549441b252f42ea4a8173eeb26760fc", "fn": "userRoles(address)(uint256)", "args": ["0x208c27ac2a666652fbbd4fb055c86308a83e0a38"], "is": "0"}
    found: 0
- [ok] revoke-log: the deployer revoked the earlier signing key's roles in block 17,662,811
    {"logs": "0x85d639140549441b252f42ea4a8173eeb26760fc", "topic": "0x5a10526456f5116c0b7b80582c217d666243fd51b6a2d92c8011e601c2462e5f", "from": 17662811, "to": 17662811, "count": 1, "has": "208c27ac2a666652fbbd4fb055c86308a83e0a38"}
    found: 1 logs in blocks 17,662,811 to 17,662,811, the last in block 17,662,811
- [ok] grant-tx: the transaction that granted the signing roles succeeded
    {"tx": "0xb88e596581bd8f16297067a53360ef64b70926f0095927e07d97926f13aae0af", "ok": true}
    found: block 17,662,815, to 0x85d639140549441b252f42ea4a8173eeb26760fc, succeeded
