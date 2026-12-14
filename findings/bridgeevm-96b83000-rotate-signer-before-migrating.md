---
id: bridgeevm-96b83000-rotate-signer-before-migrating
format: 2
title: DNX bridge stops accepting an operator whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an operator's account takes real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  name: BridgeEVM
  code: verified
  code_url: https://etherscan.io/address/0x255443d8cfe2c3f77832b71099155cec35b80386#code
  proxy_of: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  copies: 1
  upgradeable: 'yes'
  admin: '0x793f464d5a9b3a7481560602cc451f0de1904e0d'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the admin grant the operator role to a new key, and revoke the old one, before the operator's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/BridgeEVM.sol
  line: 205
  has: if (!hasRole(OPERATOR_ROLE, ECDSA.recover(digest, signature))) revert IncorrectSignedData();
  says: receiveTokens recovers the signer with ECDSA and reverts unless that address holds the operator role
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/BridgeEVM.sol
  line: 207
  has: dnx.mint(msg.sender, transaction.amount);
  says: after the operator check the bridge mints the signed amount to the caller
  for:
  - evidence-1
  - what
  - whose
- id: user
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/BridgeEVM.sol
  line: 190
  has: if (transaction.user != msg.sender) revert IncorrectUser();
  says: the caller must be the user named in the signed transfer
  for:
  - what
  - whose
- id: ecrecover-only
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) {
  says: OpenZeppelin 5.0 ECDSA calls ecrecover alone and reports an invalid signature when no address comes back
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  has: 0b135d3f
  absent: true
  says: the implementation's code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: operator
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0xe1cfe11a29aea4db4ab22918b61cebd950971960'
  is: true
  says: 0xe1cfe11a holds OPERATOR_ROLE (keccak256 of the role's name) on the bridge
  for:
  - evidence-2
  - what
- id: operator-no-code
  code: '0xe1cfe11a29aea4db4ab22918b61cebd950971960'
  is: empty
  says: the operator 0xe1cfe11a is an account without code
  for:
  - evidence-2
  - what
- id: grant
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: grantRole gives a role to an account and needs the role's admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: revokeRole takes a role from an account and needs the role's admin role
  for:
  - action
  - evidence-2
- id: role-admin
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of OPERATOR_ROLE is DEFAULT_ADMIN_ROLE, the zero role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-holds
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe775e022a1ae53e2e8376cf445ac07260a55bb50'
  is: true
  says: 0xe775e022 holds DEFAULT_ADMIN_ROLE on the bridge, so it can grant and revoke the operator role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0xe775e022a1ae53e2e8376cf445ac07260a55bb50'
  is: contract
  bytes: 171
  says: the admin 0xe775e022 is a contract of 171 bytes
  for:
  - evidence-2
- id: old-admin
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xebaaa759f1bfe1352f9974e6ae229da59df37c9b'
  is: false
  says: the deployer 0xebaaa759, the first admin, no longer holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: not-paused
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused
  for:
  - what
- id: chain
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: getSupportedChain(uint256)(bool)
  args:
  - '18446744073709551615'
  is: true
  says: the source chain id used by the cited mint, 18446744073709551615, is supported
  for:
  - what
- id: token
  call: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  fn: getDNX()(address)
  is: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  says: the token the bridge mints is 0x9928a860
  for:
  - what
- id: minter
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  is: true
  says: the bridge holds MINTER_ROLE on the token
  for:
  - what
- id: token-not-paused
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: cap
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: softCap()(uint256)
  is: '109500000000000000'
  says: the token's supply cap is 109,500,000 DNX at 9 decimals
  for:
  - evidence-3
  - what
- id: supply
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: totalSupply()(uint256)
  is: '109499121576338491'
  says: the token's supply is 109,499,121.576338491 DNX, 878.423661509 below the cap
  for:
  - evidence-3
  - what
- id: decimals
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: decimals()(uint8)
  is: 9
  says: the token has 9 decimals
  for:
  - evidence-3
  - what
- id: cap-revert
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: mint(address,uint256)()
  args:
  - '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  - '1000000000000'
  from: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  reverts_with: '0xa9dd28bb'
  says: a mint of 1,000 DNX from the bridge reverts with SoftCapExceeded()
  for:
  - evidence-3
  - what
- id: token-admin
  call: '0x9928a8600d14ac22c0be1e8d58909834d7ceaf13'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe775e022a1ae53e2e8376cf445ac07260a55bb50'
  is: true
  says: 0xe775e022 holds DEFAULT_ADMIN_ROLE on the token too
  for:
  - notes
- id: cap-setter
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/DNX.sol
  line: 52
  has: function setSoftCap(uint256 newSoftCap) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: in the DNX source compiled with the bridge, the token's admin role sets the cap
  for:
  - notes
- id: unpause
  source: '0x255443d8cfe2c3f77832b71099155cec35b80386'
  file: contracts/BridgeEVM.sol
  line: 278
  has: function unpause() external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the bridge's admin role can lift a pause
  for:
  - notes
- id: used
  tx: '0xa007c577733929ee0568c607d2a1b3cf3635ef41feb45c73a328d4da0bbed6b4'
  to: '0x96b8300007b8e10816c6d80d27f55739615b7a67'
  ok: true
  says: a receiveTokens transaction to this proxy succeeded in block 26,401,075
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-96b83000, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification (breaks-by-itself): ''Nothing breaks unless an operator''s account takes real code''
    is too wide. The cited mint used 105,454 of 107,458 gas, 2,004 spare, less than the 3,100 a cold recovery costs
    more, so it fails as sent with nobody migrating. Say instead that the operator key stops counting only if its
    account takes real code, and let the row sender-gas-limits|0x96b8... (todo) carry the rated card; the notice
    itself (PQ-17, INFORMATIONAL, action) stands. (the card was edited after this answer)'
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wrapped DNX bridge proxy: receiveTokens mints DNX only on an ECDSA signature from an operator-role
    key (no ERC-1271 path); the admin contract grants and revokes the role. Live at the block, with soft-cap room
    for about 878 DNX that the token''s admin can raise. PQ-17 INFORMATIONAL: the admin grants the role to a new
    key before an operator''s account takes real code. Correction by the reader: the refuter objected that the justification
    said nothing breaks unless an operator migrates, while the cited mint has a tight gas limit; the justification
    now says only that the signed path works until an operator''s account takes real code, and the gas limit is
    this address''s separate sender-gas-limits card. The refuter held every other part.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: receiveTokens mints only on an operator-role key's ECDSA signature; the admin grants and revokes the role; no ERC-1271; stated live: not paused, role held, about 878 DNX of cap room left"
  claims: "095be868986b118e5f7c7d954c2cc3b9d7db8dcb0d56e4c499f3fd41a8ca3d8c"
related: [bridgeevm-96b83000-sender-gas-limits]
---

## What happens

The bridge mints DNX to a user when a key with the operator role has signed the transfer. Signatures of an operator whose account takes real code fail; the admin can grant the role to a new key. An EIP-7702 delegation still works. At the block it runs; the token's cap leaves room for about 878 DNX.

## Evidence

- [receiveTokens](https://etherscan.io/address/0x255443d8cfe2c3f77832b71099155cec35b80386#code) recovers the signer with ECDSA and mints only if it holds the operator role; it has no ERC-1271 path.
- An operator, [0xe1cf…1960](https://etherscan.io/address/0xe1cfe11a29aea4db4ab22918b61cebd950971960), is an account without code; the admin contract [0xe775…bb50](https://etherscan.io/address/0xe775e022a1ae53e2e8376cf445ac07260a55bb50) can grant and revoke the role.
- A [mint](https://etherscan.io/tx/0xa007c577733929ee0568c607d2a1b3cf3635ef41feb45c73a328d4da0bbed6b4) went through in block 26,401,075. The token caps supply at 109,500,000 DNX; 109,499,121.58 exist, and a mint above the room left reverts.

## Reviewer notes

### Mechanism

The proxy runs BridgeEVM (0x255443d8…). receiveTokens (BridgeEVM, lines 189-209) requires the bridge not paused, the caller to be the transfer's user, the source chain supported and the transfer not completed. It recovers an EIP-712 digest with OpenZeppelin 5.0 ECDSA.recover (ecrecover alone, lines 142-145) and reverts unless the address holds OPERATOR_ROLE (line 205), then marks the transfer and calls dnx.mint for the caller. receiveTokensBatch loops over it. Under EIP-8151 an operator with real code recovers as no address, so the call reverts. At the block: not paused; chain 18446744073709551615 supported; 0xe1cfe11a… holds the role and has no code; the token 0x9928a860… is not paused and has the bridge as minter. Its cap is 109,500,000 DNX, its supply 109,499,121.576338491: 878.423661509 DNX of room, and a 1,000 DNX mint from the bridge reverts with SoftCapExceeded. Outgoing transfers burn supply; setSoftCap (DNX source compiled with the bridge, line 52) lets the token's admin role, held by 0xe775e022…, raise the cap. grantRole and revokeRole need DEFAULT_ADMIN_ROLE, held by 0xe775e022…, a 171-byte contract whose owners were not read; it can also unpause. The proxy's admin 0x793f464d… (owner not read) can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: line 205 uses ECDSA.recover alone; the implementation's bytecode holds neither 1626ba7e nor 0b135d3f.
- Ruled out: an unused implementation: this is the proxy; it holds the roles, the token and the chain setting, and a receiveTokens transaction to it succeeded.
- Ruled out: a closed path: every guard is open at the block; the first admin 0xebaaa759… lost the admin role, 0xe775e022… holds it.
- Ruled out: a mint without an operator signature: the bridge calls dnx.mint nowhere else (line 207). Outgoing sendTokens needs no operator signature.
- Ruled out: a signature relied on and checked later (a rated finding): the user transfers on the other chain before the operator signs, the signature is checked in the call that mints, and a transfer is marked by its own hash (lines 192-193, 206), so a new operator key can sign it again.
- Ruled out: the full operator set: roles cannot be listed by calls. The explorer's logs (a lead, not re-run) show two operator grants, the first one revoked.
- Ruled out: a separate rated issue, not folded in: the cited transaction's gas limit is 107,458, and the implementation's earlier row lists a replay in which it fails under EIP-8151 alone (a tight sender gas limit). This row's dossier has no replay.
- Ruled out: the permit in sendTokensWithPermit: the user's own signature to the token; sendTokens is the direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
