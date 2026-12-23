---
id: gateway-77d8b2ee-rotate-signer-before-migrating
format: 2
title: Gateway signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace a signer with removeSigner and addSigners before that signer's account moves to real code.
evidence_level: source
checks:
- id: ecrec
  bytecode: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  has: 60015afa15
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - notes
- id: no1271
  bytecode: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: signers
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  fn: getSigners()(address[])
  is:
  - '0xebf5e192f7e6019061fef12b60fd6aa4e5c3b91c'
  - '0x3b71a157e1c1d2c6674ae107744a05d891001bf2'
  - '0xd54adce4af565514c37d22905219ba78f7a80984'
  says: three signers are stored
  for:
  - what
- id: threshold
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  fn: signatureThreshold()(uint256)
  is: 2
  says: two signatures are required
  for:
  - what
- id: mint-ok
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  data: '0xe57cc35b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009c4000000000000000000000000024b7c804faedc2ad5ff0376ba7e0b2ef6e41188676e71c791fd50e591b3be7caf583ee178fcee703a1f3e9e8db1c569ac8b993fa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000406663396434303433383465653236613933643263663735396333313333646135313363663232396564363335646564316335653063613238393233313037663400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd0000000000000000000000000000000000000000000000000000000000000041431e2963894b6ef1bbd70556fe11faef076f9e02811aceaf2ccbc85e24dd9beb50ab7daa46541031aa5b4ef3b573d5a9e4d75232480743a28736e7fb8f1757fc1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd00000000000000000000000000000000000000000000000000000000000000412b8ba7f293fc71956a0b13dbe53cd9d7cfd1f1bae74116bd3aa2956c03e48c8a6cc851cb12275192d36c315e821c9e661f675188f82f2843363955aaef93e41f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd00000000000000000000000000000000000000000000000000000000000000412cb97e60f5c510a1b35d656c54a7847f2b81af8a6fbd27f9f7d7482285f58bf51fb37d24ad1c8ba331dcebcf76ba05791069c75f9fb339c69bd0543fc0eda56b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x24b7c804faedc2ad5ff0376ba7e0b2ef6e411886'
  at: 25983376
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the real mintNft request passes with its signatures just before its block
  for:
  - evidence-3
- id: mint-swapped
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  data: '0xe57cc35b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009c4000000000000000000000000024b7c804faedc2ad5ff0376ba7e0b2ef6e41188676e71c791fd50e591b3be7caf583ee178fcee703a1f3e9e8db1c569ac8b993fa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000406663396434303433383465653236613933643263663735396333313333646135313363663232396564363335646564316335653063613238393233313037663400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd0000000000000000000000000000000000000000000000000000000000000041431e2963894b6ef1bbd70556fe11faef076f9e02811aceaf2ccbc85e24dd9beb50ab7daa46541031aa5b4ef3b573d5a9e4d75232480743a28736e7fb8f1757fc1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd00000000000000000000000000000000000000000000000000000000000000412b8ba7f293fc71956a0b13dbe53cd9d7cfd1f1bae74116bd3aa2956c03e48c8a6cc851cb12275192d36c315e821c9e661f675188f82f2843363955aaef93e41f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd00000000000000000000000000000000000000000000000000000000000000412cb97e60f5c510a1b35d656c54a7847f2b81af8a6fbd27f9f7d7482285f58bf51fb37d24ad1c8ba331dcebcf76ba05791069c75f9fb339c69bd0543fc0eda56b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x24b7c804faedc2ad5ff0376ba7e0b2ef6e411886'
  at: 25983376
  override:
    '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d':
      stateDiff:
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf6': '0x0000000000000000000000001111111111111111111111111111111111111111'
        '0xb10e2d527612073b26eecdfd717e6a320cf44b4afac2b0732d9fcbe2b7fa0cf7': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: insufficient signatures
  says: 'with two stored signers swapped for another address, the same request fails: signers are matched to the
    list'
  for:
  - notes
- id: mint-bad
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  data: '0xe57cc35b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009c4100000000000000000000000024b7c804faedc2ad5ff0376ba7e0b2ef6e41188676e71c791fd50e591b3be7caf583ee178fcee703a1f3e9e8db1c569ac8b993fa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000406663396434303433383465653236613933643263663735396333313333646135313363663232396564363335646564316335653063613238393233313037663400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd0000000000000000000000000000000000000000000000000000000000000041431e2963894b6ef1bbd70556fe11faef076f9e02811aceaf2ccbc85e24dd9beb50ab7daa46541031aa5b4ef3b573d5a9e4d75232480743a28736e7fb8f1757fc1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd00000000000000000000000000000000000000000000000000000000000000412b8ba7f293fc71956a0b13dbe53cd9d7cfd1f1bae74116bd3aa2956c03e48c8a6cc851cb12275192d36c315e821c9e661f675188f82f2843363955aaef93e41f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd00000000000000000000000000000000000000000000000000000000000000412cb97e60f5c510a1b35d656c54a7847f2b81af8a6fbd27f9f7d7482285f58bf51fb37d24ad1c8ba331dcebcf76ba05791069c75f9fb339c69bd0543fc0eda56b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x24b7c804faedc2ad5ff0376ba7e0b2ef6e411886'
  at: 25983376
  reverts_with: insufficient signatures
  says: 'the same request with one field changed fails: the signatures are checked'
  for:
  - notes
- id: tx
  tx: '0x5c5b41f041d33bfba92805faad345a7166411d0e6f2ba4bef813bcf81cab959f'
  to: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  ok: true
  says: a real mintNft call that recovered two of the signers succeeded
  for:
  - evidence-3
- id: owner
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  fn: owner()(address)
  is: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  says: the owner is this address
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: owner-live
  nonce: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  min: 159
  says: the owner key has sent transactions
  for:
  - action
- id: add
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  data: '0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: ''
  says: the owner can add a signer
  for:
  - action
  - what
- id: remove
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  data: '0x0e316ab7000000000000000000000000d54adce4af565514c37d22905219ba78f7a80984'
  from: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: ''
  says: the owner can remove a signer
  for:
  - action
  - what
- id: thresh
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  data: '0xbbde53740000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdf77830fc5c9cf6f7093b72e84f852a23533291b'
  is: ''
  says: the owner can change the threshold
  for:
  - what
- id: notowner
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  data: '0xbbde53740000000000000000000000000000000000000000000000000000000000000001'
  from: '0x24b7c804faedc2ad5ff0376ba7e0b2ef6e411886'
  reverts_with: '0x118cdaa7'
  says: another account cannot change the threshold (OwnableUnauthorizedAccount)
  for:
  - what
- id: sig0
  code: '0xebf5e192f7e6019061fef12b60fd6aa4e5c3b91c'
  is: empty
  says: this signer has no code at the block
  for:
  - notes
- id: sig1
  code: '0x3b71a157e1c1d2c6674ae107744a05d891001bf2'
  is: empty
  says: this signer has no code at the block
  for:
  - notes
- id: sig2
  code: '0xd54adce4af565514c37d22905219ba78f7a80984'
  is: empty
  says: this signer has no code at the block
  for:
  - notes
- id: src-recover
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: address recovered = digest.recover(sigs[i].signature);
  says: each signature is recovered with ECDSA
  line: 585
  for:
  - evidence-1
  - justification
  - what
- id: src-ecrecover
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  line: 190
  for:
  - evidence-1
  - what
- id: src-match
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: if (recovered == signers[j] && !seen[j]) {
  says: a recovered address counts only if it is in the stored signer list
  line: 588
  for:
  - evidence-1
  - justification
  - what
- id: src-quorum
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: return valid >= signatureThreshold;
  says: the call passes only when the signature threshold is reached
  lines:
  - 594
  - 596
  for:
  - what
- id: src-add
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: function addSigners(address[] calldata newSigners) external onlyOwner {
  says: only the owner adds signers
  line: 128
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-remove
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: function removeSigner(address signer) external onlyOwner {
  says: only the owner removes a signer
  line: 140
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-thresh
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: function setSignatureThreshold(uint256 newThreshold) external onlyOwner {
  says: only the owner sets the threshold
  line: 153
  for:
  - evidence-2
  - what
- id: src-gate
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: 'require(attestedMintEnabled, "Gateway: attested mint disabled");'
  says: signed mints also need attestedMintEnabled
  line: 301
  for:
  - notes
- id: src-disable
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: attestedMintEnabled = false;
  says: the owner can switch signed mints off for good
  lines:
  - 225
  - 227
  for:
  - notes
- id: src-mint
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: _verifyContributions(prefix, request.signerSetSignatureContributions),
  says: mintNft runs the signer check
  lines:
  - 296
  - 298
  for:
  - what
- id: src-coverage
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: 'require(_verifyContributions(prefix, sigs), "Gateway: insufficient signatures");'
  says: attestCoverage runs the signer check
  line: 218
  for:
  - what
- id: src-refresh
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: 'require(_verifyContributions(prefix, sigs), "Gateway: insufficient signatures");'
  says: claimCollateralForRefresh runs the signer check
  line: 520
  for:
  - what
- id: src-settle
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: 'require(_verifyContributions(prefix, sigs), "Gateway: insufficient signatures");'
  says: settleLiquidationCascade runs the signer check
  line: 504
  for:
  - what
- id: src-burn
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: 'require(_verifyContributions(prefix, sigs), "Gateway: insufficient signatures");'
  says: mintAndBurnNfts runs the signer check
  line: 547
  for:
  - what
- id: src-vault
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: 'require(_verifyContributions(prefix, sigs), "Gateway: insufficient signatures");'
  says: registerVaultScript runs the signer check
  line: 262
  for:
  - what
- id: src-usermint
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: request.ethereumUserAddress,
  says: a signed mint creates a collateral record for the user
  lines:
  - 304
  - 305
  for:
  - whose
- id: src-usercov
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: setCoveredDebt(customer, covered, gridDigest, vaultKey);
  says: a signed attestation sets a customer's covered debt in the pool
  line: 220
  for:
  - whose
- id: attested-on
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  fn: attestedMintEnabled()(bool)
  is: true
  says: signed mints are switched on at the block
  for:
  - notes
- id: src-zero
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is reported as an invalid signature
  lines:
  - 190
  - 192
  for:
  - what
- id: src-throw
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: _throwError(error, errorArg);
  says: recover reverts on any recovery error
  lines:
  - 124
  - 126
  for:
  - what
- id: src-revert
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts with ECDSAInvalidSignature
  lines:
  - 276
  - 277
  for:
  - what
- id: mint-norec
  call: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  data: '0xe57cc35b000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009c4000000000000000000000000024b7c804faedc2ad5ff0376ba7e0b2ef6e41188676e71c791fd50e591b3be7caf583ee178fcee703a1f3e9e8db1c569ac8b993fa0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000406663396434303433383465653236613933643263663735396333313333646135313363663232396564363335646564316335653063613238393233313037663400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd0000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd00000000000000000000000000000000000000000000000000000000000000412b8ba7f293fc71956a0b13dbe53cd9d7cfd1f1bae74116bd3aa2956c03e48c8a6cc851cb12275192d36c315e821c9e661f675188f82f2843363955aaef93e41f1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006aa951fd00000000000000000000000000000000000000000000000000000000000000412cb97e60f5c510a1b35d656c54a7847f2b81af8a6fbd27f9f7d7482285f58bf51fb37d24ad1c8ba331dcebcf76ba05791069c75f9fb339c69bd0543fc0eda56b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x24b7c804faedc2ad5ff0376ba7e0b2ef6e411886'
  at: 25983376
  reverts_with: '0xf645eedf'
  says: the real mint request with one unrecoverable signature reverts the whole call (ECDSAInvalidSignature)
  for:
  - what
- id: src-withdraw
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: address customer = msg.sender;
  says: withdrawal claims are made by the customer's own call, unsigned
  lines:
  - 350
  - 356
  for:
  - notes
- id: src-liq
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: 'require(msg.sender == liquidator, "Gateway: not liquidator");'
  says: liquidation claims come from the liquidator's call, unsigned
  lines:
  - 387
  - 392
  for:
  - notes
- id: src-term
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: 'require(msg.sender == liquidator, "Gateway: not liquidator");'
  says: terminal claims come from the liquidator's call, unsigned
  lines:
  - 426
  - 431
  for:
  - notes
- id: src-lapse
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  has: 'require(msg.sender == liquidator, "Gateway: not liquidator");'
  says: lapse claims come from the liquidator's call, unsigned
  lines:
  - 458
  - 463
  for:
  - notes
- id: src-name
  source: '0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d'
  file: src/Gateway.sol
  line: 20
  has: contract Gateway is Ownable, ReentrancyGuard {
  says: the verified contract is named Gateway
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-77d8b2ee, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: a code signer''s signature does not just stop counting: OZ recover reverts on a zero
    recovery (ECDSA.sol 190-192, 276-277; Gateway 585), so including it reverts the whole call; the card should
    say its signature must be left out or the call fails; what-1: withdrawal, liquidation, terminal and lapse claims
    need no signature (Gateway 350-490); say refresh claims and liquidation settlements, plus vault-script registration
    and mint-and-burn (the card was edited after this answer)'
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as INFORMATIONAL PQ-17. The code was verified on Sourcify after the dossier was built, so the
    card was rebuilt on source, with the name Gateway. The second refuter objected that a signer with code reverts
    the call rather than being skipped, and that what-1 listed unsigned claims; both corrected with checks.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the six signed paths each call _verifyContributions, which recovers with OpenZeppelin ECDSA.recover, counts only stored signers and needs the threshold (2 of 3 stored, all without code); an empty recovery reverts the whole call (ECDSA source lines and a replayed mint request with one unrecoverable signature reverting with ECDSAInvalidSignature); the owner, a live key without code, is the only one who can add or remove signers or change the threshold; the verified source names the contract Gateway (line 20); no ERC-1271 selector is present."
  claims: "162bd9dacdf67cf8da03b30203e3efa53ac1f080b512d2e061288368e4879383"
related: []
---

## What happens

Two of three stored ECDSA signers must approve mints, coverage, vault scripts, refresh claims, mint-and-burns and liquidation settlements. A signature from an account with real code reverts the call and must be left out; EIP-7702 delegations still work. The owner, one key, can replace signers.

## Evidence

- The [verified signer check](https://repo.sourcify.dev/1/0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d) recovers each signature with ecrecover and counts only addresses in the stored signer list; it has no ERC-1271 path.
- In the [verified code](https://repo.sourcify.dev/1/0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d), addSigners, removeSigner and setSignatureThreshold are owner-only.
- A [mint request](https://etherscan.io/tx/0x5c5b41f041d33bfba92805faad345a7166411d0e6f2ba4bef813bcf81cab959f) signed by two of the stored signers succeeded.

## Reviewer notes

### Mechanism

Gateway.sol (verified on Sourcify, exact match). _verifyContributions (lines 570-597) skips signatures outside a THRESHOLD_SIGNING_SECONDS window, recovers each with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 190), which reverts ECDSAInvalidSignature on an empty recovery (190-192, 124-126, 276-277), so the skip at line 586 never runs and one such signature fails the whole call (shown by the real mint input with one zeroed signature at block 25,983,376), counts recovered addresses found in the signers array once each, and passes at signatureThreshold (2 of 3 at the block). It guards mintNft (297), attestCoverage (218), registerVaultScript (262), settleLiquidationCascade (504), claimCollateralForRefresh (520) and mintAndBurnNfts (547). mintNft also needs attestedMintEnabled (301), true at the block; disableAttestedMint (225-227) turns it off for good, owner-only. addSigners, removeSigner and setSignatureThreshold are onlyOwner (128, 140, 153); the owner is an EOA with 159 transactions, and eth_call from it succeeds. The replay of the real mintNft input at block 25,983,376 passes, and fails with one field changed or two signer entries overwritten. Not a proxy; recovery forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _verifyContributions has none, and neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas, so the higher price breaks nothing by itself.
- Ruled out: signers already with code: all three stored signers have no code at the block.
- Ruled out: a signature held and rechecked later: each signature must be used within THRESHOLD_SIGNING_SECONDS of its timestamp (line 581).
- Ruled out: the isSigner mapping as the gate: line 588 matches the signers array, and clearing the mapping left the real request passing.
- Ruled out: withdrawal, liquidation, terminal and lapse claims as signed paths: they check the caller (customer or liquidator), not signatures (lines 350-490).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
