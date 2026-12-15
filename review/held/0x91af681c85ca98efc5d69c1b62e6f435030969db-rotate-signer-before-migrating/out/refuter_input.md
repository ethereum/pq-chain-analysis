# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Tokenization deployments wait on one live reporter key that must rotate first

Contract: STOFactoryManagedUpgradeable 0x91af681c85ca98efc5d69c1b62e6f435030969db · project brickken
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69#code)

Why this severity: Only one reporter key can still sign: the other's account is a Safe running code no signature recovers to.

What happens: The factory deploys a token and an escrow only with a fee report signed by one of two reporter keys; both have signed accepted reports. One key's account is a Safe already running real code that no signature recovers to, so its reports are already refused today; the other's account has no code yet.

What the team can do: Rotate the live reporter key to an account that stays key-only before its holder migrates, and drop the dead Safe membership.

Evidence:
- The [verified source](https://etherscan.io/address/0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69#code) recovers each fee report's signer with ecrecover and requires the offchain reporter role.
- A [successful tokenization deployment](https://etherscan.io/tx/0x30bdda2104898285ee697e5ce35c8dda8e28df7efd2f623b66e80e94cba72577) ran under this code; its report recovered to a role member.

# Sentences of What happens

- what-1: The factory deploys a token and an escrow only with a fee report signed by one of two reporter keys; both have signed accepted reports.  (checks: entry, recover, role-check, member-count, safe-reports, eoa-reports, nonce-use, stos, paused)
- what-2: One key's account is a Safe already running real code that no signature recovers to, so its reports are already refused today; the other's account has no code yet.  (checks: member-safe, safe-code, safe-mastercopy, ecdsa-zero, zero-role, member-eoa, eoa-empty)

# Other parts and their checks

- evidence-1: checks recover, role-check
- evidence-2: checks tx, impl-at-tx, role-check
- justification: checks ecdsa-zero, grant, role-admin, admin-count, admin-member
- action: checks grant, role-admin, admin-count, admin-member, safe-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "brickken"}

# The author's checks, as run

- [ok] entry: deployments enter through newTokenization, which passes the report to the fee check before deploying
    {"source": "0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69", "file": "contracts/sto/factory/STOFactoryManagedUpgradeable.sol", "lines": [86, 92], "has": "function newTokenization("}
    found: contracts/sto/factory/STOFactoryManagedUpgradeable.sol lines 86-92: function newTokenization( TokenizationConfig calldata config, OffchainReport calldata offchainReport, PermitStruct calld
- [ok] recover: the fee report's signer is recovered with ecrecover
    {"source": "0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69", "file": "contracts/sto/factory/STOFactoryUpgradeable.sol", "line": 275, "has": "signer = ECDSAUpgradeable.recover(hash, offchainReport.signature);"}
    found: contracts/sto/factory/STOFactoryUpgradeable.sol lines 275-275: signer = ECDSAUpgradeable.recover(hash, offchainReport.signature);
- [ok] role-check: the recovered signer must hold the factory's offchain reporter role, or the call reverts
    {"source": "0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69", "file": "contracts/sto/factory/STOFactoryManagedUpgradeable.sol", "lines": [148, 151], "has": "if (!hasRole(Roles.FACTORY_OFFCHAIN_REPORTER_ROLE, signer)) {"}
    found: contracts/sto/factory/STOFactoryManagedUpgradeable.sol lines 148-151: signer = super._validateOffchainReport(offchainReport); if (!hasRole(Roles.FACTORY_OFFCHAIN_REPORTER_ROLE, signer)) { re
- [ok] nonce-use: the recovered signer's report nonce is consumed right after the fee check passes
    {"source": "0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69", "file": "contracts/sto/factory/STOFactoryUpgradeable.sol", "lines": [223, 224], "has": "_useNonce(signer);"}
    found: contracts/sto/factory/STOFactoryUpgradeable.sol lines 223-224: (uint256 amountToPay, address signer) = getFees(offchainReport); _useNonce(signer);
- [ok] ecdsa-zero: when the recovery yields no address, the library reports an invalid signature and recover reverts
    {"source": "0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69", "file": "lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol", "lines": [139, 142], "has": "if (signer == address(0)) {"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol lines 139-142: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] member-count: two keys hold the factory's offchain reporter role
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3"], "is": 2}
    found: 2
- [ok] member-safe: the first reporter key is the Safe's address
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3", 0], "is": "0xfa7578ce42858d0b93fcd490d59231c0c05c84de"}
    found: 0xfa7578ce42858d0b93fcd490d59231c0c05c84de
- [ok] member-eoa: the second reporter key is the signer account without code
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3", 1], "is": "0xb8912c444df799e3cf405417734cae16a86d3114"}
    found: 0xb8912c444df799e3cf405417734cae16a86d3114
- [ok] safe-code: the first reporter key's account holds real code at the block
    {"code": "0xfa7578ce42858d0b93fcd490d59231c0c05c84de", "is": "contract", "bytes": 171}
    found: contract, 171 bytes
- [ok] safe-mastercopy: the account answers the Safe proxy's masterCopy selector, so it is a Safe proxy
    {"bytecode": "0xfa7578ce42858d0b93fcd490d59231c0c05c84de", "has": "a619486e"}
    found: present in 171 bytes
- [ok] eoa-empty: the second reporter key's account has no code
    {"code": "0xb8912c444df799e3cf405417734cae16a86d3114", "is": "empty"}
    found: empty, 0 bytes
- [ok] safe-reports: the Safe key's report nonce is 4 at the block
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "nonces(address)(uint256)", "args": ["0xfa7578ce42858d0b93fcd490d59231c0c05c84de"], "is": 4}
    found: 4
- [ok] eoa-reports: the other key's report nonce is 37 at the block
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "nonces(address)(uint256)", "args": ["0xb8912c444df799e3cf405417734cae16a86d3114"], "is": 37}
    found: 37
- [ok] zero-role: the zero address holds no reporter role, so an empty recovery fails the role check too
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3", "0x0000000000000000000000000000000000000000"], "is": false}
    found: False
- [ok] admin-count: one account holds the default admin role, which administers every role here
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "getRoleMemberCount(bytes32)(uint256)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000"], "is": 1}
    found: 1
- [ok] admin-member: that sole admin is the same Safe
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "getRoleMember(bytes32,uint256)(address)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", 0], "is": "0xfa7578ce42858d0b93fcd490d59231c0c05c84de"}
    found: 0xfa7578ce42858d0b93fcd490d59231c0c05c84de
- [ok] role-admin: the reporter role's admin role is the default admin role
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x628cdeda042a2a7d76a8884d4cf6ce99bee316818ea211c803a1e1941412a9d3"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] grant: the admin role can grant the reporter role to a new key at any time
    {"source": "0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69", "file": "lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol", "line": 151, "has": "function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))"}
    found: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol lines 151-151: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
- [ok] stos: the factory had deployed 58 tokenizations at the block
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "idSTOs()(uint256)", "is": 58}
    found: 58
- [ok] paused: the factory is not paused at the block
    {"call": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] tx: a real newTokenization call to this factory succeeded
    {"tx": "0x30bdda2104898285ee697e5ce35c8dda8e28df7efd2f623b66e80e94cba72577", "to": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "ok": true}
    found: block 26,422,205, to 0x91af681c85ca98efc5d69c1b62e6f435030969db, succeeded
- [ok] impl-at-tx: this implementation was already running when that deployment succeeded
    {"storage": "0x91af681c85ca98efc5d69c1b62e6f435030969db", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000bb0b08a9bf9b31185c5b925b1e32baf2d29e1b69", "at": 26422205}
    found: 0x000000000000000000000000bb0b08a9bf9b31185c5b925b1e32baf2d29e1b69
- [ok] team: the code's own comments name Brickken as the operator running its admin through a Safe multisig
    {"source": "0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69", "file": "contracts/sto/helpers/Roles.sol", "line": 8, "has": "Brickken operates through Gnosis Safe multisig"}
    found: contracts/sto/helpers/Roles.sol lines 8-8: // can also perform some special actions. Brickken operates through Gnosis Safe multisig for every
