# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Redemption signatures stop working if the signer moves its account to real code

Contract: RedeemContract 0xf23e3c427038f3dede81d9b900300c31464bc145
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf23e3c427038f3dede81d9b900300c31464bc145#code)

Why this severity: Breaks only if a signer key moves to real code; the factory's admin can grant the role to a new key first.

What happens: This contract forwards a user's redemption to the project's sale when an ECDSA signature recovers a key holding the factory's redeem signer or admin role. A signer whose account takes real code no longer counts, so its signed redemptions fail; an EIP-7702 delegation keeps working.

What the team can do: Grant the redeem signer role to a new key and revoke the old one before moving the signer's account to real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0xf23e3c427038f3dede81d9b900300c31464bc145#code) recovers the signer with ECDSA and requires the redeem signer or admin role on the factory.
- The [factory](https://etherscan.io/address/0xddfd84290166b373f34440fef99c05e498f71a84) lets its admin grant and revoke the redeem signer role.

# Sentences of What happens

- what-1: This contract forwards a user's redemption to the project's sale when an ECDSA signature recovers a key holding the factory's redeem signer or admin role.  (checks: ecdsa, role, forward, sale)
- what-2: A signer whose account takes real code no longer counts, so its signed redemptions fail; an EIP-7702 delegation keeps working.  (checks: ecdsa, role)

# Other parts and their checks

- evidence-1: checks ecdsa, role
- evidence-2: checks grant, revoke, roleadmin, admin
- justification: checks ecdsa, role, grant, admin
- action: checks grant, revoke, admin, signer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the signer is recovered with ECDSA
    {"source": "0xf23e3c427038f3dede81d9b900300c31464bc145", "file": "src/Redeem.sol", "line": 99, "has": "address signer = ECDSA.recover(structHash, _v, _r, _s);"}
    found: src/Redeem.sol lines 99-99: address signer = ECDSA.recover(structHash, _v, _r, _s);
- [ok] role: the recovered signer must hold the redeem signer role or the admin role on the factory
    {"source": "0xf23e3c427038f3dede81d9b900300c31464bc145", "file": "src/Redeem.sol", "lines": [101, 107], "has": "IAccessControl(factory).hasRole(REDEEM_SIGNER_ROLE, signer)"}
    found: src/Redeem.sol lines 101-107: if ( IAccessControl(factory).hasRole(REDEEM_SIGNER_ROLE, signer) == false && IAccessControl(factory).hasRole(SUPER_ADMIN
- [ok] forward: after the check the redemption is passed to the project's sale
    {"source": "0xf23e3c427038f3dede81d9b900300c31464bc145", "file": "src/Redeem.sol", "line": 61, "has": "ISaleCallee(info.sale).redeem(_receiver, _amount, _option);"}
    found: src/Redeem.sol lines 61-61: ISaleCallee(info.sale).redeem(_receiver, _amount, _option);
- [ok] factory: the factory whose roles decide the signer
    {"call": "0xf23e3c427038f3dede81d9b900300c31464bc145", "fn": "factory()(address)", "is": "0xddfd84290166b373f34440fef99c05e498f71a84"}
    found: 0xddfd84290166b373f34440fef99c05e498f71a84
- [ok] sale: the project's sale accepts a redeem call from this contract at the block
    {"call": "0xd5bee6f8eb4bfcc30d74c1274cfc73a459a4b11e", "data": "0x687e03a2000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000", "from": "0xf23e3c427038f3dede81d9b900300c31464bc145", "is": "0x"}
    found: 0x
- [ok] saleredeem: the sale names this contract as its redeem address
    {"call": "0xd5bee6f8eb4bfcc30d74c1274cfc73a459a4b11e", "fn": "redeemAddress()(address)", "is": "0xf23e3c427038f3dede81d9b900300c31464bc145"}
    found: 0xf23e3c427038f3dede81d9b900300c31464bc145
- [ok] roleadmin: the admin role governs the redeem signer role
    {"call": "0xddfd84290166b373f34440fef99c05e498f71a84", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0xae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] admin: 0xd67b…e924 holds the factory's admin role
    {"call": "0xddfd84290166b373f34440fef99c05e498f71a84", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924"], "is": true}
    found: True
- [ok] adminlive: the admin account has sent 249 transactions
    {"nonce": "0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924", "is": 249}
    found: 249
- [ok] grant: the admin can grant the redeem signer role to a new key
    {"call": "0xddfd84290166b373f34440fef99c05e498f71a84", "data": "0x2f2ff15dae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3000000000000000000000000000000000000000000000000000000000000dead", "from": "0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924", "is": "0x"}
    found: 0x
- [ok] revoke: the admin can revoke the redeem signer role from the current key
    {"call": "0xddfd84290166b373f34440fef99c05e498f71a84", "data": "0xd547741fae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e300000000000000000000000069cd6ed2c39cc314b62330174c35315fb41927b0", "from": "0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924", "is": "0x"}
    found: 0x
- [ok] grantother: an account without the admin role cannot grant the role
    {"call": "0xddfd84290166b373f34440fef99c05e498f71a84", "data": "0x2f2ff15dae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3000000000000000000000000000000000000000000000000000000000000dead", "from": "0x000000000000000000000000000000000000dead", "reverts": true}
    found: reverted (eth_call: {'data': '0x08c379a000000000000000000000000000000000000000000000000000)
- [ok] signer: 0x69cd…27b0 holds the redeem signer role
    {"call": "0xddfd84290166b373f34440fef99c05e498f71a84", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3", "0x69cd6ed2c39cc314b62330174c35315fb41927b0"], "is": true}
    found: True
- [ok] signereoa: the redeem signer has no code yet
    {"code": "0x69cd6ed2c39cc314b62330174c35315fb41927b0", "is": "empty"}
    found: empty, 0 bytes
- [ok] granted: the redeem signer role was granted to 0x69cd…27b0 when the factory was deployed
    {"logs": "0xddfd84290166b373f34440fef99c05e498f71a84", "topic": "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d", "topics": ["0xae07782d8862f8aaaa5bd65f635a0f5f6f591b65ae680bc2a1cc85306f2b91e3"], "from": 23917521, "to": 23917521, "count": 1, "has": "69cd6ed2c39cc314b62330174c35315fb41927b0"}
    found: 1 logs in blocks 23,917,521 to 23,917,521, the last in block 23,917,521
