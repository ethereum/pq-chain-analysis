---
id: bridgeevm-96b83000-signer-key
format: 2
title: "DNX bridge mints on one operator key's forgeable ECDSA signature"
status: confirmed
severity: MEDIUM
justification: "One forged key mints up to the cap; the proxy's admin can upgrade the bridge."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x96b8300007b8e10816c6d80d27f55739615b7a67"
  name: "BridgeEVM"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x96b8300007b8e10816c6d80d27f55739615b7a67#code
  proxy_of: "0x255443d8cfe2c3f77832b71099155cec35b80386"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x793f464d5a9b3a7481560602cc451f0de1904e0d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum operator signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x255443d8cfe2c3f77832b71099155cec35b80386"
  file: "contracts/BridgeEVM.sol"
  line: 205
  has: "if (!hasRole(OPERATOR_ROLE, ECDSA.recover(digest, signature))) revert IncorrectSignedData();"
  says: "receiveTokens recovers the signer with ECDSA and reverts unless that address holds the operator role"
  for: [what, justification, action]
- id: "mint"
  source: "0x255443d8cfe2c3f77832b71099155cec35b80386"
  file: "contracts/BridgeEVM.sol"
  line: 207
  has: "dnx.mint(msg.sender, transaction.amount);"
  says: "after the operator check the bridge mints the signed amount to the caller"
  for: [what, whose]
- id: "user"
  source: "0x255443d8cfe2c3f77832b71099155cec35b80386"
  file: "contracts/BridgeEVM.sol"
  line: 190
  has: "if (transaction.user != msg.sender) revert IncorrectUser();"
  says: "the caller must be the user named in the signed transfer"
  for: [what, whose]
- id: "ecrecover-only"
  source: "0x255443d8cfe2c3f77832b71099155cec35b80386"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [142, 145]
  has: "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {"
  says: "OpenZeppelin 5.0 ECDSA calls ecrecover alone and reports an invalid signature when no address comes back"
  for: [what, justification, action]
- id: "operator"
  call: "0x96b8300007b8e10816c6d80d27f55739615b7a67"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929", "0xe1cfe11a29aea4db4ab22918b61cebd950971960"]
  is: true
  says: "0xe1cfe11a holds OPERATOR_ROLE (keccak256 of the role's name) on the bridge"
  for: [evidence-1, what]
- id: "grant"
  source: "0x255443d8cfe2c3f77832b71099155cec35b80386"
  file: "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol"
  line: 143
  has: "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"
  says: "grantRole gives a role to an account and needs the role's admin role"
  for: [evidence-1, what]
- id: "revoke"
  source: "0x255443d8cfe2c3f77832b71099155cec35b80386"
  file: "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol"
  line: 158
  has: "function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"
  says: "revokeRole takes a role from an account and needs the role's admin role"
  for: [evidence-1]
- id: "role-admin"
  call: "0x96b8300007b8e10816c6d80d27f55739615b7a67"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the admin role of OPERATOR_ROLE is DEFAULT_ADMIN_ROLE, the zero role"
  for: [evidence-1, what]
- id: "admin-holds"
  call: "0x96b8300007b8e10816c6d80d27f55739615b7a67"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xe775e022a1ae53e2e8376cf445ac07260a55bb50"]
  is: true
  says: "0xe775e022 holds DEFAULT_ADMIN_ROLE on the bridge, so it can grant and revoke the operator role"
  for: [evidence-1, what]
- id: "admin-code"
  code: "0xe775e022a1ae53e2e8376cf445ac07260a55bb50"
  is: "contract"
  bytes: 171
  says: "the admin 0xe775e022 is a contract of 171 bytes"
  for: [evidence-1]
- id: "operator-code"
  code: "0xe1cfe11a29aea4db4ab22918b61cebd950971960"
  is: "empty"
  says: "the operator holds no code at the block"
  for: [what, evidence-1]
- id: "safe-impl"
  call: "0xe775e022a1ae53e2e8376cf445ac07260a55bb50"
  fn: "masterCopy()(address)"
  is: "0x41675c099f32341bf84bfc5382af534df5c7461a"
  says: "the admin is a Safe proxy whose singleton is 0x4167…461a"
  for: [evidence-2, notes]
- id: "safe-threshold"
  call: "0xe775e022a1ae53e2e8376cf445ac07260a55bb50"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owners must confirm a Safe transaction"
  for: [evidence-2, notes]
- id: "safe-owners"
  call: "0xe775e022a1ae53e2e8376cf445ac07260a55bb50"
  fn: "getOwners()(address[])"
  is: ["0xf621a5690a1d99b92afb9dcfe4657f0d99e0b82e", "0x4ce266b4e7ba7498d29943baa08c2d8e5c215c08", "0xd28b3aff6b24126bfe4cb2b194429a690a956888"]
  says: "the Safe has three owners"
  for: [evidence-2, notes]
- id: "token-supply"
  call: "0x9928a8600d14ac22c0be1e8d58909834d7ceaf13"
  fn: "totalSupply()(uint256)"
  is: "109499896758544854"
  says: "the token's supply sits just below its soft cap"
  for: [what, justification]
- id: "token-softcap"
  call: "0x9928a8600d14ac22c0be1e8d58909834d7ceaf13"
  fn: "softCap()(uint256)"
  is: "109500000000000000"
  says: "the token's mint cap is its soft cap"
  for: [what, justification]
- id: "mint-src"
  source: "0x4baa55ce549b2a252b898926134645228dec713b"
  file: "contracts/DNX.sol"
  lines: [70, 77]
  has: "if (totalSupply() > softCap) revert SoftCapExceeded();"
  says: "the token refuses a supply above its soft cap"
  for: [what, justification]
- id: "softcap-src"
  source: "0x4baa55ce549b2a252b898926134645228dec713b"
  file: "contracts/DNX.sol"
  lines: [52, 56]
  has: "function setSoftCap(uint256 newSoftCap) public onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "the token admin can raise the soft cap up to the hard cap"
  for: [notes]
- id: "token-admin"
  call: "0x9928a8600d14ac22c0be1e8d58909834d7ceaf13"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xe775e022a1ae53e2e8376cf445ac07260a55bb50"]
  is: true
  says: "the Safe holds the token's admin role"
  for: [notes]
- id: "not-paused"
  call: "0x96b8300007b8e10816c6d80d27f55739615b7a67"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for: [what]
- id: "chain"
  call: "0x96b8300007b8e10816c6d80d27f55739615b7a67"
  fn: "getSupportedChain(uint256)(bool)"
  args: ["18446744073709551615"]
  is: true
  says: "the source chain id used by the cited mint, 18446744073709551615, is supported"
  for: [what]
- id: "token"
  call: "0x96b8300007b8e10816c6d80d27f55739615b7a67"
  fn: "getDNX()(address)"
  is: "0x9928a8600d14ac22c0be1e8d58909834d7ceaf13"
  says: "the token the bridge mints is 0x9928a860"
  for: [what]
- id: "minter"
  call: "0x9928a8600d14ac22c0be1e8d58909834d7ceaf13"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x96b8300007b8e10816c6d80d27f55739615b7a67"]
  is: true
  says: "the bridge holds MINTER_ROLE on the token"
  for: [what]
- id: "token-not-paused"
  call: "0x9928a8600d14ac22c0be1e8d58909834d7ceaf13"
  fn: "paused()(bool)"
  is: false
  says: "the token is not paused"
  for: [what]
- id: "proxy-admin"
  storage: "0x96b8300007b8e10816c6d80d27f55739615b7a67"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000793f464d5a9b3a7481560602cc451f0de1904e0d"
  says: "the proxy's admin contract is 0x793f…4e0d"
  for: [evidence-2, justification, action, notes]
- id: "upgrader"
  call: "0x793f464d5a9b3a7481560602cc451f0de1904e0d"
  fn: "owner()(address)"
  is: "0xe775e022a1ae53e2e8376cf445ac07260a55bb50"
  says: "the admin contract's owner is 0xe775…bb50"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade"
  call: "0x793f464d5a9b3a7481560602cc451f0de1904e0d"
  data: "0x99a88ec400000000000000000000000096b8300007b8e10816c6d80d27f55739615b7a67000000000000000000000000255443d8cfe2c3f77832b71099155cec35b80386"
  from: "0xe775e022a1ae53e2e8376cf445ac07260a55bb50"
  is: "0x"
  says: "an upgrade of this proxy passes when 0xe775…bb50 calls the admin contract"
  for: [evidence-2, justification, action, notes]
- id: "do-upgrade-other"
  call: "0x793f464d5a9b3a7481560602cc451f0de1904e0d"
  data: "0x99a88ec400000000000000000000000096b8300007b8e10816c6d80d27f55739615b7a67000000000000000000000000255443d8cfe2c3f77832b71099155cec35b80386"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "the same upgrade fails from another account"
  for: [evidence-2, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3a79-762a-89dd-e53a1a6b38d8, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveTokens mints on OPERATOR_ROLE's ecrecover; the Safe can swap the role or upgrade; the token's soft cap bounds minting; MEDIUM by the upgrade."
  claims: "7187eaafea46f6422c33c7f34bf4342c854cdebf50c9259ba935be0b26d5f63c"
related:
- bridgeevm-96b83000-rotate-signer-before-migrating
---

## What happens

This bridge mints DNX to a user whose transfer an account with its operator role signed with ECDSA. The token's cap leaves little room now, and burns free more. A quantum attacker who derives that key can mint up to the cap to itself.

## Evidence

- An operator, [0xe1cf…1960](https://etherscan.io/address/0xe1cfe11a29aea4db4ab22918b61cebd950971960), has no code; the admin Safe [0xe775…bb50](https://etherscan.io/address/0xe775e022a1ae53e2e8376cf445ac07260a55bb50) can grant and revoke the role.
- The [Safe](https://etherscan.io/address/0xe775e022a1ae53e2e8376cf445ac07260a55bb50) owns the proxy admin, so it can upgrade the bridge.

## Reviewer notes

### Mechanism

receiveTokens (BridgeEVM 189-209) needs an unpaused bridge, the transfer's user as caller, a supported source chain and an unused transfer, recovers an EIP-712 digest with OpenZeppelin ECDSA, requires OPERATOR_ROLE (205) and mints. The Safe holds DEFAULT_ADMIN_ROLE and owns the proxy admin: granting or revoking the role swaps one ECDSA key, while an upgrade can change the check. The token's supply sits just below its soft cap, which the Safe can raise to the hard cap; burns free room. Rated MEDIUM (exposure rubric, step 3): the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x255443d8cfe2c3f77832b71099155cec35b80386
- EIP-1967 admin slot at block 26,700,000: 0x793f464d5a9b3a7481560602cc451f0de1904e0d
- Sourcify for 0x96b8300007b8e10816c6d80d27f55739615b7a67: verified, name TransparentUpgradeableProxy
- Etherscan for 0x255443d8cfe2c3f77832b71099155cec35b80386: verified, name BridgeEVM
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: minting above the cap: the token refuses it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; the Safe's role changes swap an ECDSA key, the fix is an upgrade.
