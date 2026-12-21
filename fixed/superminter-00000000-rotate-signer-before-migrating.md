---
id: superminter-00000000-rotate-signer-before-migrating
format: 2
title: SuperMinter signed mints stop if a signer moves to real code without ERC-1271
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code that does not answer ERC-1271; a new signer can be set
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  name: SuperMinter
  code: verified
  code_url: https://etherscan.io/address/0x0000000000cf4558c36229ac0026ee16d3ae35cd#code
  copies: 1
value:
  usd: 11
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSigner or setPlatformSigner before moving a signer's account to real code without
  ERC-1271.
evidence_level: source
checks:
- id: name
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: name()(string)
  is: SuperMinter
  says: the contract names itself SuperMinter
  for:
  - name
- id: mode
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: contracts/modules/SuperMinter.sol
  line: 318
  has: else if (mode == VERIFY_SIGNATURE) _verifyAndClaimSignature(d, p);
  says: mintTo checks a signature for schedules in signature mode
  for:
  - what
- id: call-site
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: contracts/modules/SuperMinter.sol
  line: 1008
  has: SignatureCheckerLib.isValidSignatureNowCalldata(signer, computeMintToDigest(p), p.signature)
  says: the signed mint path checks the effective signer with Solady's SignatureCheckerLib
  for:
  - evidence-1
  - what
- id: effective
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: contracts/modules/SuperMinter.sol
  line: 1171
  has: 'return _usePlatformSigner(d) ? platformSigner[d.platform] : d.signer;'
  says: the signer is the platform's signer or the schedule's stored signer
  for:
  - what
- id: ecdsa-first
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  lines:
  - 109
  - 118
  has: if iszero(or(iszero(returndatasize()), xor(signer, mload(t)))) {
  says: ecrecover runs first and accepts when it returns the signer
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  line: 127
  has: let f := shl(224, 0x1626ba7e)
  says: after a failed ecrecover the library builds an ERC-1271 isValidSignature call
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-target
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: lib/solady/src/utils/SignatureCheckerLib.sol
  line: 144
  has: signer, // The `signer` address.
  says: the ERC-1271 call goes to the signer
  for:
  - evidence-1
  - what
- id: set-signer
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: contracts/modules/SuperMinter.sol
  lines:
  - 523
  - 536
  has: if (!usePlatformSigner) d.signer = signer;
  says: setSigner replaces a signature schedule's signer
  for:
  - action
  - evidence-2
  - justification
- id: owner-guard
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: contracts/modules/SuperMinter.sol
  lines:
  - 866
  - 870
  has: if (!OwnableRoles(edition).hasAnyRole(sender, LibOps.ADMIN_ROLE)) LibOps.revertUnauthorized();
  says: only the edition's owner or an admin may call setSigner
  for:
  - action
  - evidence-2
- id: set-platform-signer
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: contracts/modules/SuperMinter.sol
  lines:
  - 615
  - 619
  has: platformSigner[sender] = signer;
  says: each platform sets its own platform signer
  for:
  - action
  - evidence-2
  - justification
- id: create-guard
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: contracts/modules/SuperMinter.sol
  lines:
  - 225
  - 226
  has: _requireOnlyEditionOwnerOrAdmin(c.edition);
  says: an edition owner or admin can create mint schedules
  for:
  - what
- id: create-sig
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: contracts/modules/SuperMinter.sol
  lines:
  - 238
  - 239
  has: _validateSigner(c.signer);
  says: a new schedule can be created in signature mode with a signer
  for:
  - what
- id: mints-all
  logs: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  topic: '0xcbaa8cb5ab7e807c363e8c49ecb8b778bb2217e8e7d375826e911413a4c734f4'
  from: 18202650
  count: 85
  says: 'every mint schedule created here, from deployment to the block: 85 MintCreated logs, each carrying its
    mode and signer'
  for:
  - what
- id: mode-set
  source: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  file: contracts/modules/SuperMinter.sol
  line: 286
  has: d.mode = c.mode;
  says: a schedule's mode is written only when it is created
  for:
  - what
- id: ed1
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xb50ae239f6c90d943e309346a89a5f24652f02d1'
  is:
  - - '0xb50ae239f6c90d943e309346a89a5f24652f02d1'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 10000000000000000
    - 1698393600
    - 4294967295
    - 5
    - 50
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xb50ae239f6c90d943e309346a89a5f24652f02d1'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1698393600
    - 4294967295
    - 4294967295
    - 4294967295
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xb50ae239 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed2
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x1e707972460d740427b7f012fd79cb24cc923311'
  is:
  - - '0x1e707972460d740427b7f012fd79cb24cc923311'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 10000000000000000
    - 1697489100
    - 4294967295
    - 5
    - 50
    - 29
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x1e707972460d740427b7f012fd79cb24cc923311'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1697489100
    - 4294967295
    - 4294967295
    - 4294967295
    - 12
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x1e707972 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed3
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x49e11e093e263b90d6930756f879b888dcf163a9'
  is:
  - - '0x49e11e093e263b90d6930756f879b888dcf163a9'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1697918400
    - 4294967295
    - 10000
    - 2147483647
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x49e11e093e263b90d6930756f879b888dcf163a9'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1697398920
    - 1697830920
    - 10000
    - 2147483647
    - 1
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x262b09b9146670e52a7837bea7eac50f7cad90d6d60c7816df4d7982d9edf258'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x49e11e093e263b90d6930756f879b888dcf163a9'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1697918400
    - 4294967295
    - 4294967295
    - 4294967295
    - 3
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x49e11e09 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed4
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x7fd90681defe581a34ada0e019f6e0fd8d616a42'
  is:
  - - '0x7fd90681defe581a34ada0e019f6e0fd8d616a42'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 0
    - 1697479200
    - 4294967295
    - 1
    - 100
    - 91
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x7fd90681defe581a34ada0e019f6e0fd8d616a42'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 0
    - 1697428200
    - 1697479200
    - 1
    - 100
    - 9
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x88e1051ebc05c9f4f31206b3c979877d6467ad4921585131cb457f9dcb93c4de'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x7fd90681defe581a34ada0e019f6e0fd8d616a42'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1697479200
    - 4294967295
    - 4294967295
    - 4294967295
    - 191
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x7fd90681 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed5
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xac150dceeb62cbfabb96150ad8548ff476a36b80'
  is:
  - - '0xac150dceeb62cbfabb96150ad8548ff476a36b80'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 6200000000000000
    - 1697734800
    - 4294967295
    - 5
    - 50
    - 2
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xac150dceeb62cbfabb96150ad8548ff476a36b80'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1697734800
    - 4294967295
    - 4294967295
    - 4294967295
    - 6
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xac150dce and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed6
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x9bd4f2f731fd485880c3afb608a3fa5439d3c61c'
  is:
  - - '0x9bd4f2f731fd485880c3afb608a3fa5439d3c61c'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1698188400
    - 4294967295
    - 10000
    - 2147483647
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x9bd4f2f731fd485880c3afb608a3fa5439d3c61c'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1698188400
    - 4294967295
    - 4294967295
    - 4294967295
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x9bd4f2f7 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed7
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xc25fa07997d0c5c1605a56e8b476f7e22c6b1f3f'
  is:
  - - '0xc25fa07997d0c5c1605a56e8b476f7e22c6b1f3f'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1697837400
    - 4294967295
    - 5
    - 99
    - 87
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xc25fa07997d0c5c1605a56e8b476f7e22c6b1f3f'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 3300000000000000
    - 1697789940
    - 1697833200
    - 3
    - 99
    - 12
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x31f2e35087b0c50225982307a067dacb60770048027b525863de777e89e8a0c7'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xc25fa07997d0c5c1605a56e8b476f7e22c6b1f3f'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1697837400
    - 4294967295
    - 4294967295
    - 4294967295
    - 109
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xc25fa079 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed8
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x6e0cce9c1d809d205418c56dab6e476f658778f2'
  is:
  - - '0x6e0cce9c1d809d205418c56dab6e476f658778f2'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 100000000000000000
    - 1698465600
    - 4294967295
    - 5
    - 5
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x6e0cce9c1d809d205418c56dab6e476f658778f2'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 80000000000000000
    - 1698379200
    - 1698465600
    - 5
    - 5
    - 3
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0xa776276e36ae9fd8500e10280631c1ef6c257117b37f6b4917368bea14c2b88c'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x6e0cce9c1d809d205418c56dab6e476f658778f2'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1698465600
    - 4294967295
    - 4294967295
    - 4294967295
    - 10
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x6e0cce9c and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed9
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x65a5fb92e336f9ab5496ceee0ef8c3962d58a507'
  is:
  - - '0x65a5fb92e336f9ab5496ceee0ef8c3962d58a507'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 20000000000000000
    - 1698984000
    - 4294967295
    - 100
    - 500
    - 2
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x65a5fb92e336f9ab5496ceee0ef8c3962d58a507'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 0
    - 1697774400
    - 1698983940
    - 1
    - 500
    - 43
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0xc3fc11f1a877d3d3e7f816bde8b58d03644545087d70667090c697414b2b64bc'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x65a5fb92 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed10
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xe9168094c706d1b644b5a14d42820c9944bc3f4b'
  is:
  - - '0xe9168094c706d1b644b5a14d42820c9944bc3f4b'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 10000000000000000
    - 1698456600
    - 4294967295
    - 1
    - 10
    - 6
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xe9168094 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed11
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xbd3e2ad94a97ec79dc93eae324d47d66d9c7976a'
  is:
  - - '0xbd3e2ad94a97ec79dc93eae324d47d66d9c7976a'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 1000000000000000
    - 1698420600
    - 4294967295
    - 10000
    - 2147483647
    - 1
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xbd3e2ad94a97ec79dc93eae324d47d66d9c7976a'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1698420600
    - 4294967295
    - 4294967295
    - 4294967295
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xbd3e2ad9 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed12
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xae0a5c90f8ca73dc13c5d8d5fee4ebb9bbea8fc6'
  is:
  - - '0xae0a5c90f8ca73dc13c5d8d5fee4ebb9bbea8fc6'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2600000000000000
    - 1700343900
    - 4294967295
    - 100
    - 888
    - 2
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xae0a5c90f8ca73dc13c5d8d5fee4ebb9bbea8fc6'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2200000000000000
    - 1698534000
    - 1698789600
    - 5
    - 222
    - 0
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x190126be04e776243cde58cb72c03269c09ed9c96b548c3c1358b1f575b5e206'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xae0a5c90 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed13
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xe63af0a10a14ba2a1526f7296955e3ff00bb16d6'
  is:
  - - '0xe63af0a10a14ba2a1526f7296955e3ff00bb16d6'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 50000000000000000
    - 1699416000
    - 4294967295
    - 3
    - 28
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xe63af0a10a14ba2a1526f7296955e3ff00bb16d6'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 25000000000000000
    - 1698638400
    - 1699415880
    - 3
    - 8
    - 0
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0xfd5958cc4ad878bb39623ef497cd9b0d035b14b06479bb23be01781be8f9b4da'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xe63af0a10a14ba2a1526f7296955e3ff00bb16d6'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1699416000
    - 4294967295
    - 4294967295
    - 4294967295
    - 1
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xe63af0a1 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed14
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x5c747d14383ff69c2b020d2c603f56a4107de381'
  is:
  - - '0x5c747d14383ff69c2b020d2c603f56a4107de381'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1699016400
    - 4294967295
    - 10000
    - 2147483647
    - 5
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x5c747d14383ff69c2b020d2c603f56a4107de381'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1699016400
    - 4294967295
    - 4294967295
    - 4294967295
    - 7
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x5c747d14 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed15
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x893a5ae7beba92cbed046151a36d5d9fabcbb71f'
  is:
  - - '0x893a5ae7beba92cbed046151a36d5d9fabcbb71f'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 3000000000000000
    - 1698724800
    - 4294967295
    - 10000
    - 2147483647
    - 3
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x893a5ae7beba92cbed046151a36d5d9fabcbb71f'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2000000000000000
    - 1698681600
    - 1698724800
    - 10000
    - 2147483647
    - 2
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0xe10191fba166dd3f6c34c90610e1ad29daa4413f4137e1c8a55f54c9961b1bf1'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x893a5ae7beba92cbed046151a36d5d9fabcbb71f'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1698724800
    - 4294967295
    - 4294967295
    - 4294967295
    - 1
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x893a5ae7 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed16
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xd867aaabde1e54b82102032a2d4d73f3a40a4ec5'
  is:
  - - '0xd867aaabde1e54b82102032a2d4d73f3a40a4ec5'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2200000000000000
    - 1698798600
    - 4294967295
    - 10
    - 369
    - 1
    - 0
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xd867aaabde1e54b82102032a2d4d73f3a40a4ec5'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1698798600
    - 4294967295
    - 4294967295
    - 4294967295
    - 0
    - 0
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xd867aaab and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed17
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x83f97baedc513924fcf1ef5cdfe85306b696badd'
  is:
  - - '0x83f97baedc513924fcf1ef5cdfe85306b696badd'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1704776400
    - 4294967295
    - 3
    - 25
    - 2
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x83f97baedc513924fcf1ef5cdfe85306b696badd'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1704776400
    - 4294967295
    - 4294967295
    - 4294967295
    - 5
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x83f97bae and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed18
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x8178853a9ebc2f807c02bf82eb4b9e9d80a3842d'
  is:
  - - '0x8178853a9ebc2f807c02bf82eb4b9e9d80a3842d'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2000000000000000
    - 1698908340
    - 4294967295
    - 5
    - 100
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x8178853a and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed19
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x27789d0d9d991d4349f4fae5228de10cfb9d0505'
  is:
  - - '0x27789d0d9d991d4349f4fae5228de10cfb9d0505'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2000000000000000
    - 1698952320
    - 4294967295
    - 10000
    - 2147483647
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x27789d0d and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed20
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x69484a514fb7bb62db87065d142fab938b0bb78e'
  is:
  - - '0x69484a514fb7bb62db87065d142fab938b0bb78e'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 7000000000000000
    - 1699020000
    - 4294967295
    - 100
    - 500
    - 88
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x69484a514fb7bb62db87065d142fab938b0bb78e'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1699020000
    - 4294967295
    - 4294967295
    - 4294967295
    - 70
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x69484a51 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed21
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xb963fc55e59c07e7f278ccf369b75d83c7f84227'
  is:
  - - '0xb963fc55e59c07e7f278ccf369b75d83c7f84227'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1700096400
    - 4294967295
    - 10000
    - 2147483647
    - 5
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xb963fc55e59c07e7f278ccf369b75d83c7f84227'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2000000000000000
    - 1699981200
    - 1700096400
    - 10000
    - 2147483647
    - 23
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x456499702cb9168acce3ab24cd490f11e59d7981981c03643962d85226f6359f'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xb963fc55e59c07e7f278ccf369b75d83c7f84227'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1700096400
    - 4294967295
    - 4294967295
    - 4294967295
    - 11
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xb963fc55 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed22
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xbc59e13b6e04c77e65eb8b53fe27e1fbeb42a4bf'
  is:
  - - '0xbc59e13b6e04c77e65eb8b53fe27e1fbeb42a4bf'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 25000000000000000
    - 1699660800
    - 4294967295
    - 1
    - 25
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xbc59e13b6e04c77e65eb8b53fe27e1fbeb42a4bf'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 20000000000000000
    - 1699313460
    - 1699918320
    - 1
    - 10
    - 0
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0xca02712a2d0bd02945c96e93e0aa9eb876c3afd08f1aa423570cbfac615ee3f8'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xbc59e13b and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed23
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x9f8b4e7ff2b76ba26007217fad7674c1856e989f'
  is:
  - - '0x9f8b4e7ff2b76ba26007217fad7674c1856e989f'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1699088400
    - 4294967295
    - 10000
    - 2147483647
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x9f8b4e7f and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed24
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xc0cbb04bede63c30c1b7ba2d206c36d28e7b3a34'
  is:
  - - '0xc0cbb04bede63c30c1b7ba2d206c36d28e7b3a34'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2800000000000000
    - 1699109100
    - 4294967295
    - 10000
    - 2147483647
    - 8
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xc0cbb04b and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed25
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x86454f1277c7f565b29da70c8f0b958dcae19458'
  is:
  - - '0x86454f1277c7f565b29da70c8f0b958dcae19458'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5300000000000000
    - 1699205400
    - 4294967295
    - 10000
    - 2147483647
    - 21
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x86454f1277c7f565b29da70c8f0b958dcae19458'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 3200000000000000
    - 1699191600
    - 1699209000
    - 10000
    - 2147483647
    - 67
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x455aa297ca92bc4ddc241770e23b82ae2ac4acfe9d2817cf637cc46758ceb5df'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x86454f12 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed26
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x3100f084b41a04f1ebcd040aacd12474e4382271'
  is:
  - - '0x3100f084b41a04f1ebcd040aacd12474e4382271'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1699293720
    - 4294967295
    - 1
    - 25
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x3100f084 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed27
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x83c4d9c75f38878ef92c6691fd8f6e567c20be28'
  is:
  - - '0x83c4d9c75f38878ef92c6691fd8f6e567c20be28'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 10000000000000000
    - 1699876800
    - 4294967295
    - 5
    - 100
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x83c4d9c75f38878ef92c6691fd8f6e567c20be28'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1699876800
    - 4294967295
    - 4294967295
    - 4294967295
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x83c4d9c7 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed28
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xe2b6bf7a3a48bee7d75df931052a8960c1724d00'
  is:
  - - '0xe2b6bf7a3a48bee7d75df931052a8960c1724d00'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 25000000000000000
    - 1700141400
    - 4294967295
    - 17
    - 144
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xe2b6bf7a and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed29
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x98c891992a89eece4643be951c2f971de3c65b93'
  is:
  - - '0x98c891992a89eece4643be951c2f971de3c65b93'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 6900000000000000
    - 1700294400
    - 4294967295
    - 69
    - 69
    - 9
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x98c891992a89eece4643be951c2f971de3c65b93'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1700294400
    - 4294967295
    - 4294967295
    - 4294967295
    - 1
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x98c89199 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed30
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x667469cc0415db29de4490f2a0d5903d41c963f4'
  is:
  - - '0x667469cc0415db29de4490f2a0d5903d41c963f4'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2600000000000000
    - 1700297100
    - 4294967295
    - 100
    - 888
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x667469cc0415db29de4490f2a0d5903d41c963f4'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 1000000000000000
    - 1700283600
    - 1700542800
    - 50
    - 222
    - 1
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x831be48d1f793362223f8564d18ab34da3ee27d83d8c0434ddfaf499dc01e867'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x667469cc and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed31
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x5e8e708e0c7d267e210bbb4bf7184cce4b309149'
  is:
  - - '0x5e8e708e0c7d267e210bbb4bf7184cce4b309149'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 6900000000000000
    - 1700578800
    - 4294967295
    - 10
    - 420
    - 1
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x5e8e708e0c7d267e210bbb4bf7184cce4b309149'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 0
    - 1700578800
    - 1704085140
    - 1
    - 28
    - 3
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0xe961d8bbe7bd52609087896d8f1acf83e0396d9c82c6551894008b7696349122'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x5e8e708e and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed32
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x61d0379d1b00c0d4dae2911c6b211a0b799a9da4'
  is:
  - - '0x61d0379d1b00c0d4dae2911c6b211a0b799a9da4'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5200000000000000
    - 1700688600
    - 4294967295
    - 5
    - 60
    - 2
    - 0
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x61d0379d and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed33
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x0c3dde9eeb7c27b458b3348d7d5c7caa56c83c23'
  is:
  - - '0x0c3dde9eeb7c27b458b3348d7d5c7caa56c83c23'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2200000000000000
    - 1700819040
    - 4294967295
    - 1
    - 111
    - 9
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x0c3dde9eeb7c27b458b3348d7d5c7caa56c83c23'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 1000000000000000
    - 1700774400
    - 1700817600
    - 5
    - 111
    - 11
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0xaab77e463a89c59f0c6c770f90802e46733349e224275b6b2954c47decdbae2d'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x0c3dde9eeb7c27b458b3348d7d5c7caa56c83c23'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1700819040
    - 4294967295
    - 4294967295
    - 4294967295
    - 12
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x0c3dde9e and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed34
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x895e8b90d59458931ea75b39aab1e6ac5cd9f298'
  is:
  - - '0x895e8b90d59458931ea75b39aab1e6ac5cd9f298'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 7700000000000000
    - 1700969400
    - 4294967295
    - 7
    - 77
    - 14
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x895e8b90d59458931ea75b39aab1e6ac5cd9f298'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 4500000000000000
    - 1700944200
    - 1700969340
    - 2
    - 16
    - 1
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x2fecd66e59319db24dfc4bc61609105915523a83a6ce7e178bb73945639c0c80'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x895e8b90 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed35
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x88715b67293163ce72c26646e0b5b4367cba7c21'
  is:
  - - '0x88715b67293163ce72c26646e0b5b4367cba7c21'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1700980200
    - 4294967295
    - 1
    - 1000
    - 1
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x88715b67293163ce72c26646e0b5b4367cba7c21'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1700980200
    - 4294967295
    - 4294967295
    - 4294967295
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x88715b67 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed36
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xeeb3be4f38f01f0b14876fff794979212dad5b30'
  is:
  - - '0xeeb3be4f38f01f0b14876fff794979212dad5b30'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 10000000000000000
    - 1701100800
    - 4294967295
    - 10000
    - 2147483647
    - 2
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xeeb3be4f38f01f0b14876fff794979212dad5b30'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1701100800
    - 4294967295
    - 4294967295
    - 4294967295
    - 2
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xeeb3be4f and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed37
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x85cdd1ff679c28d2f10d5ee9f041d45552994b09'
  is:
  - - '0x85cdd1ff679c28d2f10d5ee9f041d45552994b09'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5000000000000000
    - 1701471540
    - 4294967295
    - 5
    - 419
    - 2
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x85cdd1ff and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed38
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x27360e424987cc8d34c97a4512ef4597f4a5696a'
  is:
  - - '0x27360e424987cc8d34c97a4512ef4597f4a5696a'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 8800000000000000
    - 1701909000
    - 4294967295
    - 10000
    - 2147483647
    - 8
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x27360e42 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed39
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x24bff4bccb9ab5d6ffbba5f5537bc81ae9004f50'
  is:
  - - '0x24bff4bccb9ab5d6ffbba5f5537bc81ae9004f50'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2500000000000000
    - 1702418400
    - 4294967295
    - 100
    - 888
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x24bff4bccb9ab5d6ffbba5f5537bc81ae9004f50'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 100000000000000
    - 1702101600
    - 1702418340
    - 50
    - 222
    - 1
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x831be48d1f793362223f8564d18ab34da3ee27d83d8c0434ddfaf499dc01e867'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x24bff4bc and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed40
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xe2f8ab9a479184c91979b74b167d207a0477e543'
  is:
  - - '0xe2f8ab9a479184c91979b74b167d207a0477e543'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 5400000000000000
    - 1702618200
    - 4294967295
    - 5
    - 100
    - 1
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xe2f8ab9a479184c91979b74b167d207a0477e543'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1702618200
    - 4294967295
    - 4294967295
    - 4294967295
    - 10
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xe2f8ab9a and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed41
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x03676689c0e461643fe5bf177b51b80e6fa91faf'
  is:
  - - '0x03676689c0e461643fe5bf177b51b80e6fa91faf'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 0
    - 1702423800
    - 4294967295
    - 10000
    - 2147483647
    - 9
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x03676689 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed42
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xf5a4c01456a262ea4926ed37bd02fb4de5d440e8'
  is:
  - - '0xf5a4c01456a262ea4926ed37bd02fb4de5d440e8'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 30000000000000000
    - 1702630800
    - 4294967295
    - 5
    - 30
    - 7
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xf5a4c01456a262ea4926ed37bd02fb4de5d440e8'
    - 0
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 555000000000000
    - 1702630800
    - 4294967295
    - 4294967295
    - 4294967295
    - 26
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xf5a4c014 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed43
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0x22cb342583863edc4e4b8750e673a76e8c43fe79'
  is:
  - - '0x22cb342583863edc4e4b8750e673a76e8c43fe79'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2500000000000000
    - 1703534400
    - 4294967295
    - 100
    - 888
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0x22cb342583863edc4e4b8750e673a76e8c43fe79'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 100000000000000
    - 1703275200
    - 1703534400
    - 50
    - 222
    - 1
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x831be48d1f793362223f8564d18ab34da3ee27d83d8c0434ddfaf499dc01e867'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0x22cb3425 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
- id: ed44
  call: '0x0000000000cf4558c36229ac0026ee16d3ae35cd'
  fn: mintInfoList(address)((address,uint8,uint8,address,uint96,uint32,uint32,uint32,uint32,uint32,uint16,uint8,bool,bool,bytes32,bytes32,address,bool)[])
  args:
  - '0xc2f48a54595fc59a8a7d5e7556a921197d0b76b2'
  is:
  - - '0xc2f48a54595fc59a8a7d5e7556a921197d0b76b2'
    - 1
    - 0
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 2500000000000000
    - 1704139200
    - 4294967295
    - 100
    - 888
    - 0
    - 500
    - 0
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x0000000000000000000000000000000000000000'
    - false
  - - '0xc2f48a54595fc59a8a7d5e7556a921197d0b76b2'
    - 1
    - 1
    - '0x00005ff8b061293b72e0f49c7ebc066d19e162ad'
    - 100000000000000
    - 1703880000
    - 1704139200
    - 50
    - 222
    - 1
    - 500
    - 1
    - false
    - false
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0x831be48d1f793362223f8564d18ab34da3ee27d83d8c0434ddfaf499dc01e867'
    - '0x0000000000000000000000000000000000000000'
    - false
  says: 'every mint schedule of edition 0xc2f48a54 and its mode (field 12: 0 default, 1 Merkle, 2 signature)'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000-b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SuperMinter (verified): signature-mode schedules mint only with the schedule''s or platform''s
    signer, checked by Solady SignatureCheckerLib (ecrecover first, ERC-1271 fallback), so a signer whose new code
    does not answer ERC-1271 loses the path: INFORMATIONAL migration notice (PQ-17), re-rated from LOW. Reader corrections
    after the pre-filing check: the path is dormant, shown by reading mintInfoList of each of the 44 editions at
    the block (85 schedules, matching the 85 MintCreated logs since deployment, none in signature mode); an edition
    owner or admin can create one. The team stays an open question, so the card stays a candidate.'
- who: "reader-47"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ed1-ed44 read mintInfoList of 44 editions: 85 schedules, 67 mode 0 and 18 mode 1, none mode 2; each creation adds one list entry and one MintCreated log (lines 271-298), so dormant holds."
  claims: "faaf62e2e498acf389359205a897bf7e66ac1742ca1ae11ee93eadab99140959"
related: []
---

## What happens

In signature mode, SuperMinter mints only with a signature of the schedule's signer or its platform's signer, tried with ECDSA first. A signer moved to real code that does not answer ERC-1271 stops counting. Dormant: none of its 85 schedules uses signatures; an edition owner can add one.

## Evidence

- The [verified source](https://etherscan.io/address/0x0000000000cf4558c36229ac0026ee16d3ae35cd#code) checks the signer with Solady's SignatureCheckerLib: ecrecover first, then ERC-1271 on the signer.
- Edition owners or admins replace a schedule's signer with [setSigner](https://etherscan.io/address/0x0000000000cf4558c36229ac0026ee16d3ae35cd#code); each platform sets its own with setPlatformSigner.

## Reviewer notes

### Mechanism

mintTo (SuperMinter.sol line 318) calls _verifyAndClaimSignature for schedules in VERIFY_SIGNATURE mode. It takes _effectiveSigner (line 1171): the platform's signer from platformSigner[d.platform] when the platform flag is set, else the schedule's stored signer, and calls Solady SignatureCheckerLib.isValidSignatureNowCalldata (line 1008). The library (lines 100-150) runs ecrecover with all remaining gas for a 65-byte signature and accepts when it returns the signer; otherwise it calls isValidSignature(bytes32,bytes) (0x1626ba7e) on the signer and accepts only the magic value. Under EIP-8151 a signer whose account has real code no longer recovers, so its signatures count only if its code answers ERC-1271. setSigner (lines 523-536, edition owner or ADMIN_ROLE through _requireOnlyEditionOwnerOrAdmin, lines 866-870) replaces a schedule's signer; setPlatformSigner (lines 615-619) lets any caller set its own platform's signer. createEditionMint (lines 225-239) lets an edition owner open new signature-mode schedules, so the path is not closed. A schedule's mode is written only at creation (line 286), and each creation logs MintCreated: 85 from deployment to the block. Each of the 44 editions' mintInfoList, read at the block, holds its schedules; together they are the 85 logged, and none is in signature mode (mode 2).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not-affected through ERC-1271: Solady tries ecrecover first and asks ERC-1271 only as a fallback, so a signer whose new real code does not answer ERC-1271 loses the path (the earlier removal was wrong).
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards gas() (library line 109), so nothing breaks at activation by itself.
- Ruled out: fees: withdrawForAffiliate and withdrawForPlatform (lines 546-566) pay accrued ETH without any signature, so no funds are locked by the signed path.
- Ruled out: a direct path: DEFAULT and VERIFY_MERKLE schedules mint without a signature, but a schedule's mode is fixed at creation; an owner can open a new schedule in another mode.

### Questions

- Who holds the platform signer keys (likely the platform's backend), and whether the team that runs it is Sound.xyz: no check here names the team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
