---
id: alephvaultfactory-0d7d57a2-rotate-signer-before-migrating
format: 2
title: Unused Aleph vault factory stops if its auth signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the auth signer's account takes real code; the operations Safe can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  name: AlephVaultFactory
  code: verified
  code_url: https://etherscan.io/address/0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1#code
  proxy_of: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  copies: 5
  family: 445173c4823bf24170d36dbf08bc6cc8
  upgradeable: 'yes'
  admin: '0x926b454f0880c07ea8ddcaaf4e9f47b0c0346771'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the auth signer with setAuthSigner before its account takes real code or this factory is put to
  use.
evidence_level: source
checks:
- id: team
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: src/factory/AlephVaultFactory.sol
  line: 37
  has: 'Terms of Service: https://aleph.finance/terms-of-service'
  says: the factory's source names Aleph
  for:
  - what
- id: deploy
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: src/factory/AlephVaultFactory.sol
  lines:
  - 196
  - 201
  has: AuthLibrary.verifyVaultDeploymentAuthSignature(
  says: deployVault first checks the deployment pass against the stored authSigner
  for:
  - evidence-1
  - justification
  - what
- id: deploy-signer
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: src/factory/AlephVaultFactory.sol
  line: 200
  has: _sd.authSigner,
  says: the pass is checked against the stored authSigner
  for:
  - evidence-1
  - what
- id: recover
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: src/libraries/AuthLibrary.sol
  line: 149
  has: address _signer = _hash.toEthSignedMessageHash().recover(_authSignature.authSignature);
  says: the pass is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: src/libraries/AuthLibrary.sol
  lines:
  - 150
  - 151
  has: revert InvalidAuthSignature();
  says: a recovered address other than the auth signer reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile with all gas
  for:
  - what
- id: zero
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is an invalid signature
  for:
  - what
- id: revert
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts
  for:
  - what
- id: setter
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: src/factory/AlephVaultFactory.sol
  lines:
  - 150
  - 155
  has: _sd.authSigner = _authSigner;
  says: setAuthSigner, open only to the OPERATIONS_MULTISIG role, replaces the auth signer
  for:
  - action
  - evidence-1
  - justification
- id: setter-guard
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: src/factory/AlephVaultFactory.sol
  line: 150
  has: function setAuthSigner(address _authSigner) external onlyRole(RolesLibrary.OPERATIONS_MULTISIG) {
  says: only the OPERATIONS_MULTISIG role may call setAuthSigner
  for:
  - action
  - evidence-1
  - justification
- id: signer
  storage: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  slot: '0x045123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed809'
  is: '0x0000000000000000000000003f4055ea9036bbbdcf15f4446b5173bea398866e'
  says: the stored auth signer at the block
  for:
  - what
- id: signer-code
  code: '0x3f4055ea9036bbbdcf15f4446b5173bea398866e'
  is: empty
  says: the auth signer has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x3f4055ea9036bbbdcf15f4446b5173bea398866e'
  is: 0
  says: the auth signer account has sent no transaction
  for:
  - notes
- id: ops-role
  call: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8a8b5c700000000000000000000000000000000000000000000000000000000'
  - '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  is: true
  says: the Safe holds the OPERATIONS_MULTISIG role on the factory
  for:
  - action
  - evidence-1
  - justification
- id: safe-threshold
  call: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  fn: getThreshold()(uint256)
  is: '2'
  says: the operations Safe needs 2 signatures
  for:
  - action
  - justification
- id: safe-owners
  call: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  fn: getOwners()(address[])
  is:
  - '0x8f1001458900b02acb87402f1e769218a48ce7e3'
  - '0x2ffaceef3f55fa395dc5f6c1922abefcee5542e5'
  - '0x37aaad084e01b701ac168a74815d343bd2d0339c'
  says: the operations Safe has 3 owners
  for:
  - action
- id: safe-version
  call: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  fn: VERSION()(string)
  is: 1.4.1
  says: the operations multisig is a Safe 1.4.1
  for:
  - action
  - justification
  - what
- id: set-ok
  call: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  data: '0x0532bca100000000000000000000000000000000000000000000000000000000000a5160'
  from: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  is: 0x
  says: setAuthSigner called by the Safe succeeds at the block
  for:
  - action
  - justification
- id: set-other
  call: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  data: '0x0532bca100000000000000000000000000000000000000000000000000000000000a5160'
  from: '0x00000000000000000000000000000000000a1e9b'
  reverts_with: '0xe2517d3f00000000000000000000000000000000000000000000000000000000000a1e9bd8a8b5c700000000000000000000000000000000000000000000000000000000'
  says: setAuthSigner from any other account reverts for lack of the role
  for:
  - action
- id: admin-owner
  call: '0x926b454f0880c07ea8ddcaaf4e9f47b0c0346771'
  fn: owner()(address)
  is: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  says: the proxy admin that can upgrade the factory is owned by the same Safe
  for:
  - notes
- id: vaults
  storage: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  slot: '0x045123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed80b'
  is: '0x0'
  says: the factory's vault list is empty at the block
  for:
  - evidence-2
  - what
- id: vaults-add
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: src/factory/AlephVaultFactory.sol
  lines:
  - 227
  - 228
  has: _sd.vaults.add(_vault);
  says: each deployed vault is added to the list, and nothing removes one
  for:
  - what
- id: born-before
  code: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  at: 23578304
  is: empty
  says: no code at the factory at block 23,578,304
  for:
  - what
- id: born
  code: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  at: 23578305
  is: contract
  says: the factory has code from block 23,578,305
  for:
  - what
- id: pa-before
  code: '0x926b454f0880c07ea8ddcaaf4e9f47b0c0346771'
  at: 23578304
  is: empty
  says: the proxy admin had no code before the factory
  for:
  - what
- id: pa-born
  code: '0x926b454f0880c07ea8ddcaaf4e9f47b0c0346771'
  at: 23578305
  is: contract
  says: the proxy admin was created in the factory's block, as the factory's first creation
  for:
  - what
- id: nonce
  nonce: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  is: 2
  says: the factory has created one contract, its proxy admin, and no vault
  for:
  - evidence-2
  - what
- id: acc-ref
  storage: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  slot: '0x045123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed80a'
  is: '0x000000000000000000000000cf5ba8232353e9c6f77e63cf23459af4b84e55a3'
  says: the factory's accountant
  for:
  - what
- id: acc-call
  source: '0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1'
  file: src/factory/AlephVaultFactory.sol
  line: 229
  has: IAccountant(_sd.accountant).initializeVaultTreasury(_vault, _userInitializationParams.vaultTreasury);
  says: each deployment calls the accountant
  for:
  - what
- id: acc-role
  call: '0xcf5ba8232353e9c6f77e63cf23459af4b84e55a3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8d43416800000000000000000000000000000000000000000000000000000000'
  - '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  is: false
  says: the accountant does not give this factory its VAULT_FACTORY role
  for:
  - evidence-2
  - what
- id: sim-today
  call: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  data: '0x463e97ca000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000c05700000000000000000000000000000000000000000000000000000000000007ea50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000006707174657374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000046366673100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000019371400000000000000000000000000000000000000000000000000000000000000041967534233d83774d5c0bca4e24a06beef622777c37d0ea7f6ba354755ee4ea97052e1d9cf2936fc4bbd603d85cc17229245844686cfea16078049a01bb3259d31b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a1e9b'
  override:
    '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69':
      stateDiff:
        '0x045123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed809': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xe2517d3f0000000000000000000000000d7d57a2bb3f01ba2329ff6c3cf3030887e94f698d43416800000000000000000000000000000000000000000000000000000000'
  says: with a test auth signer, a validly signed deployment passes the pass check, then reverts at the accountant
    for lack of a role
  for:
  - evidence-2
  - what
- id: setvf-ok
  call: '0xcf5ba8232353e9c6f77e63cf23459af4b84e55a3'
  data: '0x3ea7fbdb0000000000000000000000000d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  from: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  is: 0x
  says: setVaultFactory for this factory, called by the Safe on the accountant, succeeds
  for:
  - what
- id: acc-ops
  call: '0xcf5ba8232353e9c6f77e63cf23459af4b84e55a3'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8a8b5c700000000000000000000000000000000000000000000000000000000'
  - '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  is: true
  says: the Safe holds the OPERATIONS_MULTISIG role on the accountant
  for:
  - what
- id: sim-restart
  call: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  data: '0x463e97ca000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000c05700000000000000000000000000000000000000000000000000000000000007ea500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000000067071746573740000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000463666731000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000193714000000000000000000000000000000000000000000000000000000000000000414a2ff48b0a54a3764ac341f8a77f87fe8d6ae3cc0ec71cf8d903de106cac737e53f5ba271dff15179905f2e611b768c0ceac7ba305cba173c7d3a9679211eb201b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a1e9b'
  override:
    '0x1e8d0483a7e48948abb96d1874b6985547bcd28a':
      code: '0x7f3ea7fbdb00000000000000000000000000000000000000000000000000000000600052730d7d57a2bb3f01ba2329ff6c3cf3030887e94f696004526000600060246000600073cf5ba8232353e9c6f77e63cf23459af4b84e55a35af11561009b57366000600037600060003660006000730d7d57a2bb3f01ba2329ff6c3cf3030887e94f695af13d600060003e610096573d6000fd5b3d6000f35b60fa60005260206000fd'
    '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69':
      stateDiff:
        '0x045123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed809': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x00000000000000000000000045963f84b9f6ffdb1879466edeb11cab5f09df18'
  says: if the Safe calls setVaultFactory on the accountant, then deployVault with a test signer pass, a vault is
    deployed
  for:
  - what
- id: no1271
  call: '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  data: '0x463e97ca000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000c05700000000000000000000000000000000000000000000000000000000000007ea50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000002400000000000000000000000000000000000000000000000000000000000000006707174657374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000046366673100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000019371400000000000000000000000000000000000000000000000000000000000000041967534233d83774d5c0bca4e24a06beef622777c37d0ea7f6ba354755ee4ea97052e1d9cf2936fc4bbd603d85cc17229245844686cfea16078049a01bb3259d31b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000a1e9b'
  override:
    '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69':
      stateDiff:
        '0x045123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed809': '0x00000000000000000000000000000000000000000000000000000000000b1271'
    '0x00000000000000000000000000000000000b1271':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x7f023c72'
  says: 'an auth signer whose code answers ERC-1271 with the magic value is not asked: the deployment reverts InvalidAuthSignature'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69'
  is: '0'
  says: the factory holds no ETH
  for:
  - notes
- id: f2-vaults
  storage: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  slot: '0x045123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed80b'
  is: '0x3'
  says: Aleph's other factory lists 3 vaults
  for:
  - notes
- id: f2-signer
  storage: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  slot: '0x045123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed809'
  is: '0x0000000000000000000000003f4055ea9036bbbdcf15f4446b5173bea398866e'
  says: Aleph's other factory uses the same auth signer
  for:
  - notes
- id: f2-safe
  storage: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  slot: '0x045123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed806'
  is: '0x0000000000000000000000001e8d0483a7e48948abb96d1874b6985547bcd28a'
  says: Aleph's other factory has the same operations Safe
  for:
  - notes
- id: f2-before
  code: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  at: 23578387
  is: empty
  says: the other factory had no code at block 23,578,387
  for:
  - notes
- id: f2-born
  code: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  at: 23578388
  is: contract
  says: the other factory has code from block 23,578,388
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0d7d57a2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AlephVaultFactory proxy 0x0d7d57a2 (implementation 0x87eda57a). deployVault recovers a deployment
    pass with OZ ECDSA.recover and reverts unless it equals the stored authSigner 0x3f40...866e, which has no code
    and nonce 0. There is no ERC-1271 path. setAuthSigner is open only to OPERATIONS_MULTISIG, held by a 2-of-3
    Safe 1.4.1 (0x1e8d) that also owns the proxy admin. The path is dormant: the factory was created at block 23,578,305,
    its vault list is empty, and its nonce is 2 (its only creation is the proxy admin). Its accountant 0xcf5b lacks
    VAULT_FACTORY for it, so a signed deploy reverts today. The Safe can call setVaultFactory, and after that a
    simulated deploy succeeds. Rated INFORMATIONAL PQ-17, a migration notice. The factory Aleph uses is 0x7a9aa939,
    created at block 23,578,388: same Safe and auth signer, 3 vaults, and other code. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only deployment passes, Safe-controlled signer rotation, and a dormant path that can reopen; no duplicate is listed."
  claims: "cdb586f7437c356858566c08da092bfb7cb9e62c9415a2430d36807457459320"
related: []
---

## What happens

This Aleph factory deploys a vault only with a pass signed by its stored auth signer key. It has deployed no vault; its accountant must first accept it, which the operations Safe can do. If the signer's account takes real code, every pass fails; an EIP-7702 delegation keeps working.

## Evidence

- [deployVault](https://etherscan.io/address/0x87eda57a17b7443ef24dfb0f72dc7e87a020f7e1#code) needs a pass that ECDSA recovers to the stored auth signer; the operations Safe can replace that key.
- [The factory](https://etherscan.io/address/0x0d7d57a2bb3f01ba2329ff6c3cf3030887e94f69) lists no vault, and its accountant does not yet accept it as a factory.

## Reviewer notes

### Mechanism

deployVault (AlephVaultFactory.sol 190-232) calls verifyVaultDeploymentAuthSignature (AuthLibrary.sol 74-85), which hashes caller, factory, name, configId, chain id and expiry block, and _verifyAuthSignature (142-153) recovers it with OpenZeppelin ECDSA.recover and reverts InvalidAuthSignature unless it equals the stored authSigner, 0x3f40...866e at the block, an account with no code and nonce 0. Under EIP-8151 a signer with real code recovers to zero, which ECDSA.recover turns into ECDSAInvalidSignature, so every deployment reverts; an EIP-7702 delegation still recovers. There is no ERC-1271 path. setAuthSigner (150-162) replaces the key and is open only to the OPERATIONS_MULTISIG role, held by a 2-of-3 Safe 1.4.1 that also owns the proxy admin. State at block 26,438,999: the factory, created at block 23,578,305, has an empty vault list and nonce 2 (its only creation is its proxy admin). Its accountant 0xcf5b...55a3 does not grant it VAULT_FACTORY, so a validly signed deployment reverts at the accountant today. The Safe can call setVaultFactory on the accountant; with that call first and a pass of the auth signer, a simulated deployment succeeds. The path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path: an auth signer whose code answers ERC-1271 is still refused (no1271); _verifyAuthSignature only recovers with ECDSA.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the ecrecover builtin, which forwards all gas.
- Ruled out: path closed for good: the accountant refuses this factory today, but the Safe, which holds the OPERATIONS_MULTISIG role there, can call setVaultFactory, after which a deployment succeeds (setvf-ok, sim-restart).
- Ruled out: a direct path: deployVault always checks the pass, and no other function deploys a vault.
- Ruled out: Aleph's factory in use is 0x7a9aa939261fb51ddc9491c929224417a8459229, created at block 23,578,388 with the same Safe and auth signer and 3 vaults (f2-vaults, f2-signer, f2-safe); it runs other code and is not covered by this card.
- Ruled out: the vaults also check passes of the auth signer for deposits and settlements; that is their own code, not this factory's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
