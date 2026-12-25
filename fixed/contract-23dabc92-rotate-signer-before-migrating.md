---
id: contract-23dabc92-rotate-signer-before-migrating
format: 2
title: An account's Falcon-and-ECDSA key stops working once its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the signer''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23dabc92e221d60aa75ca2c03e214142a962536f'
  code: bytecode
  code_url: https://etherscan.io/address/0x23dabc92e221d60aa75ca2c03e214142a962536f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Enable the Falcon-only scheme for the account, or approve a fresh hybrid key, before the signer's account
  takes real code.
evidence_level: executed
checks:
- id: selector
  selector: '0x23dabc92e221d60aa75ca2c03e214142a962536f'
  fn: verifyScheme(bytes,bytes,bytes)
  says: the verifier implements the shared stack's core verifier interface; its selector is in the runtime code
  for:
  - what
- id: reg-dispatch
  source: '0xe3484e0277791812a81d69c271b19c2284d24f5d'
  file: contracts/core/SignatureVerifier.sol
  line: 93
  has: return verifier.verifyScheme(message, signature, publicKey);
  says: the shared registry hands the message, the signature and the key to the scheme's verifier
  for:
  - what
- id: reg-no-replace
  source: '0xe3484e0277791812a81d69c271b19c2284d24f5d'
  file: contracts/core/SignatureVerifier.sol
  line: 65
  has: require(address(verifiers[schemeId]) == address(0), "Verifier already exists");
  says: the registry's owner cannot replace a scheme's verifier; only a proxy upgrade could
  for:
  - notes
- id: scheme2
  call: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  fn: verifiers(uint256)(address)
  args:
  - '2'
  is: '0x23dabc92e221d60aa75ca2c03e214142a962536f'
  says: the shared registry's Falcon-and-ECDSA scheme is checked by this verifier
  for:
  - notes
- id: allow2
  call: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  fn: isSchemeAllowed(uint256)(bool)
  args:
  - '2'
  is: true
  says: the registry's global allow list has the Falcon-and-ECDSA scheme switched on
  for:
  - action
- id: allow1
  call: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  fn: isSchemeAllowed(uint256)(bool)
  args:
  - '1'
  is: true
  says: the registry also has the Falcon-only scheme switched on, so a Falcon-only key is a live alternative
  for:
  - action
- id: validator-default
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: defaultSignatureVerifier()(address)
  is: '0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c'
  says: the validator module points at the shared registry
  for:
  - notes
- id: acc-root
  call: '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  fn: rootValidator()(bytes21)
  is: '0x0178fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  says: the account's root validator is the validator module cited here
  for:
  - notes
- id: acc-scheme2
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isSchemeAllowed(address,uint256)(bool)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  - '2'
  is: true
  says: the account's own allow list has the Falcon-and-ECDSA scheme switched on at the block
  for:
  - notes
- id: acc-key
  call: '0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5'
  fn: isKeyApproved(address,uint256,bytes32)(bool)
  args:
  - '0x0a1c6b7863090bab1b9af0d42a376195eee6aa64'
  - '2'
  - '0x8d9f5a6678be7d691d6285202d4a7bfcebfdc4cd1a2637ec55f5b63c16bb7c84'
  is: true
  says: the account's Falcon-and-ECDSA key is approved at the block, so its operations route through this verifier
  for:
  - whose
- id: val-decode
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 297
  has: signatureVerifier.decodeCompactSignature(signature);
  says: the validator decodes the compact signature into a scheme, an inner signature and a key
  for:
  - notes
- id: val-key-gate
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 350
  has: if (!isKeyApproved(smartAccount, schemeId, pubKeyHash)) {
  says: the hybrid scheme's key must be the one the account approved
  for:
  - evidence-3
  - what
- id: val-key-to-verifier
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  lines:
  - 354
  - 355
  has: abi.encodePacked(hash), inner_signature, publicKeyOrAddress, schemeId, _bypassAllowList
  says: the validator passes the approved key unchanged to the registry and on to this verifier
  for:
  - evidence-3
- id: approve-key
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 236
  has: _setKeyApproval(msg.sender, schemeId, pubKeyHash, true);
  says: approvePublicKey records the key for the account that calls, and the batch and atomic-upgrade setters do
    the same
  for:
  - justification
  - what
- id: val-atomic
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  lines:
  - 272
  - 275
  has: _setSchemeAllowList(msg.sender, ECDSA_SCHEME_ID, false);
  says: the atomic upgrade approves the account's post-quantum key and then switches the plain ECDSA scheme off
  for:
  - action
- id: uninstall
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 216
  has: _incrementUninstallNonce(msg.sender);
  says: uninstalling the validator invalidates every approval the account made
  for:
  - notes
- id: bc-ecrecover
  bytecode: '0x23dabc92e221d60aa75ca2c03e214142a962536f'
  has: 6020600160805f825afa
  says: the runtime code makes a static call to the ecrecover precompile (0x01) with 128 input bytes and all remaining
    gas
  for:
  - evidence-2
- id: bc-eip191
  bytecode: '0x23dabc92e221d60aa75ca2c03e214142a962536f'
  has: 19457468657265756d205369676e6564204d657373
  says: the code retries the recovery against the EIP-191 personal-sign hash of the message
  for:
  - notes
- id: bc-falcon
  bytecode: '0x23dabc92e221d60aa75ca2c03e214142a962536f'
  has: 000000000000000000000000e7581500d3ce52f23f78380f5bd720ec183b3f55
  says: the Falcon verifier's address is a constant in the runtime code
  for:
  - evidence-2
- id: falcon-getter
  call: '0x23dabc92e221d60aa75ca2c03e214142a962536f'
  data: '0xa3fc4ff4'
  is: '0x000000000000000000000000e7581500d3ce52f23f78380f5bd720ec183b3f55'
  says: a public getter returns the same constant Falcon verifier address
  for:
  - notes
- id: falcon-code
  code: '0xe7581500d3ce52f23f78380f5bd720ec183b3f55'
  is: contract
  says: the constant Falcon verifier is a deployed contract at the block
  for:
  - notes
- id: owner-code
  code: '0x620447bbefbcc6c801428f584f3cb0c1d81f3703'
  is: empty
  says: the account's owner, whose key the hybrid half recovers, is a plain account with no code at the block
  for:
  - notes
- id: owner-signed
  call: '0x0000000000000000000000000000000000000001'
  data: '0xd0b335dd3858dd8420d88af9c09c42b2db8d8da864d29513374951c6ec8ef8db000000000000000000000000000000000000000000000000000000000000001be42e8c4c90f6a0031ac6b6e85df1053810dcac2bdb92ffbe4b1241ffd2d48e9b52cf952e451253d6c79fe318d0f4ee1ea023b6d72a4946b52f5f1ebcbc0e7248'
  is: '0x000000000000000000000000620447bbefbcc6c801428f584f3cb0c1d81f3703'
  says: the ECDSA half of the operation's hybrid signature recovers the account's owner, so that key's public key
    is public
  for:
  - notes
- id: op8-tx
  tx: '0xf28349c71fee6038fa070e3d19ad3d7d1817307a07b33ea9d6d333c54b90fa8c'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: the account's hybrid operation went through the entry point and succeeded
  for:
  - evidence-1
- id: op8-event
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0xd0b335dd3858dd8420d88af9c09c42b2db8d8da864d29513374951c6ec8ef8db'
  from: 24686148
  to: 24686148
  count: 1
  says: that operation's user-operation event names its hash and the account
  for:
  - notes
- id: replay-true
  call: '0x23dabc92e221d60aa75ca2c03e214142a962536f'
  data: '0x545a0bf5000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000005400000000000000000000000000000000000000000000000000000000000000020d0b335dd3858dd8420d88af9c09c42b2db8d8da864d29513374951c6ec8ef8db000000000000000000000000000000000000000000000000000000000000046be42e8c4c90f6a0031ac6b6e85df1053810dcac2bdb92ffbe4b1241ffd2d48e9b52cf952e451253d6c79fe318d0f4ee1ea023b6d72a4946b52f5f1ebcbc0e72481bad7f7a85e0d0091ff57f5ab8d2c1430947036c03dd1cda39b4b3084edc938745647012f872835281002000be003f2f7d2fea00b42f732fac00142ed42f5100312f0f2fda000800012fb60002003c01832f89019f2f5c00bf00ac2f1d2f6a2f7c2fb5002d00522fed2fd3002c2fbb2fd7002000242fe700da2fb92fbb2f49002c002e2fd8001a000300b72f47002d2fd92faa0207006200d22fe4009a00a32fee2ffc2e790025009a2f942fa300af2f1e004c00142ec52f642f2901032ff8002c2fc8004d2f270050006d2f002f7c000c004c00e9009f2fea00442fe92fe500480053010200c12ff500962fe4008d00712f9f2f802fe0009b004e2fb72fcb2fa500c20019001300922f9e2e5c00912fb12f71001000ab2fba00952fcd2ff72fb22fc32ff62f822fc1008900a72f722f2c00d400af003200bd013500952f7a2f59012600852ff82f2200b4000000200037002a00fa2fe82f9d00ad2f2e00ef012b008800e92f162eff2eca2f0b0096002d2f8c00842f7b00bd002c006c2f1e2e8700fa00170071003c003f00692f05004c2fd22f5a00aa2faf007c002700562fad003d2ff2010c2f550006002e000c2ecf2eeb2f0d00a700822fb0000100ae00162fbd2f92004700172ff42fdb0005012c2fb82eb0008000362fcb00272fd100452f5a009d00822fcd00f30083004000cf002a2f2c002e2f762fcc2f602efd007e2f822ee800662f972f84000b009300592f2d2fb9000a2f212f8a2f3a00a82ffb002900c72ec32f0c005b008900410130001c000d2eda2f0c00042ff52ff72f3f00cf00aa2efe00292ff12ffe002a01012ffc00b52ec600db00f62fac2f9a00892f452f2800db002f003d2efa004d000501272ffc0059008500212fb22fea00d02f9700dc2f482ffb0051002f2ff100e52f372fa8005b008c2f6900130031002900302fb50054004e2fba2fc0022f002000872fcf001e2fdd001700a000062fda00c000a5001a30002fb62ee62f7800ea2f4f2fea2fb30028003f2f1500582e8500c42f6c000b0076007c018f2fe72f1600bc2f5d00132f6901532ff52f6e2fc400602fb100942ff3006900482fd12f91002f2ff62fad00172fcf2fe52fdc00262fe9007b0000000a016500a200652fed008e0058003a2f242f922f6000322fef2fe52f7e00b9002600ca00812f792fdb0157000d2fdb2f872f6f00ef00742fd2004e007c01562f7c2fec00c70002006a2fa900ba2f6c2fea2fef006400aa2f9f00ab2f2500232ffd2ed02ef30096012a2fe700b7002e011c2fe22fe200cc00722f602fb92f792f412f740035002900a72f832f7200ca00740048001100972fc90110019c2f3300f52feb001d001e001a2f342e872fe12f602efd008300652f3400852ff42f962f772faa0032005900dd2f7f2f232f7f00b72e8a2fd82f600016008f00b52f95001f2faa00292ff3009e2fd82fe300512f7800a22ec900682f662faf007f006600392eed0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414620447bbefbcc6c801428f584f3cb0c1d81f370318610159102c077b1da327e917cf0789074123b1242a0eaf0a5e038c1fdf1ffe050009431e8c1f321d681ec007c31b432db103c218f9115021842f8609e12221016a171e13e92bd12e6511dd20d201fd0b33070116b007bc1479122512ca15ae1cc224222d811f09169e03b802542db42c500ad60afb2fc70dc31b68081621ed1f2409ac037107d804a825d20b541b652ff8155300a6004e17dc15110ec3004c21ec1f3021a309fd2fb90aab059a210e2b4805050d980a3f058f2978101909d40bf81e0e050b0eac267f01d50da61f9e096e236319ba0bae06c21ca610270d1c0dc90d7e26071b2f282a16660aca1a60188f2fdb298616f407822ead11a102551a122ed72ddd10f11ffd1c81219c24781b7721bb1e5d026916661c4a1c4f08f427f606f02d190f9e24bc1e26043a20f721da0c221b85099e2fa0147311220de81ad815cb09c91cf926a501bc298a2f2a1c7414ba12322da91af81d6e1a4c018707bb212e1dc421f8022f1aab1ac01b7e169627f417460d8228d10fea148f1bef1aa70eb02d352c9914420b3328cc23141da0053f024a29f91bac2e2321051bfa247514eb2cc11cca155a2cfb193e0bf7030109221f4b29b21f500d99050609280c5c1d381d47114b14d02c9a03031ac01ee21bb12d8206571a65047710b90aca10b021d105e709711d740e931b952c7709f91c7f18df2a8c208e2de129772cd31fed1383250f2fe92f250f8e2e572e4e24a611e12bc412871d8c2f2f03300040045f259d1c0805551bc72422112603830d9316050ff7226b066e2f012dfd0e9612d5024923691ee001bc009421912eec28561d4911ea2bf02b3a125b252a0e3e1e5c03342d4a23cf23dc03a909a0054b2f88291f05370bd421e70df9112f27e92f530ffb20f5248d09f90b0a00af20f209de2fa00ac01a670cee123619b1266812bb01af1cbd1c04154708221a3e29c725fd28a1271109320cca002f122b268722e711932bba232715ab099f0b381ef304022b6401fb202320ba19141bc908f304c72a4813060ebc0ac90d9e1ee40185034825f012952b6600b01b0c2831182b1bb807b915a42a892ebb09d12b5e03bb00a926e0267015f525cb29141239245c15e9060f0eb71a5912d322732e321c5d0f5d183916751c9a041a051e0fb622682f951a4208af1df92222079119430d2d161e257d205a02ce27f419f80ba1278a023208c829d505c0116814510cc01ea40200168b217028e62cb90868186723931cee2502025812ae22ca17ef1bbc1948140907fe09d216981b501ebe2b952ec907df09661e9a2bef0f6e011d1bd40a502dc10d1e1960224709632a192d5125220eb403b9100c0c88145d19ef1a420dfe07f7257a2bbf19740221046e1b772d0400b60a2211f50ddf214500d6240b07f805ae0ae221821ef61bf827ce113b0866000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the real hybrid signature of the account's operation verifies to true against this verifier at the block
  for:
  - evidence-1
  - what
  - whose
- id: replay-false
  call: '0x23dabc92e221d60aa75ca2c03e214142a962536f'
  data: '0x545a0bf5000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000005400000000000000000000000000000000000000000000000000000000000000020d0b335dd3858dd8420d88af9c09c42b2db8d8da864d29513374951c6ec8ef8db000000000000000000000000000000000000000000000000000000000000046be42e8c4c90f6a0031ac6b6e85df1053810dcac2bdb92ffbe4b1241ffd2d48e9b52cf952e451253d6c79fe318d0f4ee1ea023b6d72a4946b52f5f1ebcbc0e72481bad7f7a85e0d0091ff57f5ab8d2c1430947036c03dd1cda39b4b3084edc938745647012f872835281002000be003f2f7d2fea00b42f732fac00142ed42f5100312f0f2fda000800012fb60002003c01832f89019f2f5c00bf00ac2f1d2f6a2f7c2fb5002d00522fed2fd3002c2fbb2fd7002000242fe700da2fb92fbb2f49002c002e2fd8001a000300b72f47002d2fd92faa0207006200d22fe4009a00a32fee2ffc2e790025009a2f942fa300af2f1e004c00142ec52f642f2901032ff8002c2fc8004d2f270050006d2f002f7c000c004c00e9009f2fea00442fe92fe500480053010200c12ff500962fe4008d00712f9f2f802fe0009b004e2fb72fcb2fa500c20019001300922f9e2e5c00912fb12f71001000ab2fba00952fcd2ff72fb22fc32ff62f822fc1008900a72f722f2c00d400af003200bd013500952f7a2f59012600852ff82f2200b4000000200037002a00fa2fe82f9d00ad2f2e00ef012b008800e92f162eff2eca2f0b0096002d2f8c00842f7b00bd002c006c2f1e2e8700fa00170071003c003f00692f05004c2fd22f5a00aa2faf007c002700562fad003d2ff2010c2f550006002e000c2ecf2eeb2f0d00a700822fb0000100ae00162fbd2f92004700172ff42fdb0005012c2fb82eb0008000362fcb00272fd100452f5a009d00822fcd00f30083004000cf002a2f2c002e2f762fcc2f602efd007e2f822ee800662f972f84000b009300592f2d2fb9000a2f212f8a2f3a00a82ffb002900c72ec32f0c005b008900410130001c000d2eda2f0c00042ff52ff72f3f00cf00aa2efe00292ff12ffe002a01012ffc00b52ec600db00f62fac2f9a00892f452f2800db002f003d2efa004d000501272ffc0059008500212fb22fea00d02f9700dc2f482ffb0051002f2ff100e52f372fa8005b008c2f6900130031002900302fb50054004e2fba2fc0022f002000872fcf001e2fdd001700a000062fda00c000a5001a30002fb62ee62f7800ea2f4f2fea2fb30028003f2f1500582e8500c42f6c000b0076007c018f2fe72f1600bc2f5d00132f6901532ff52f6e2fc400602fb100942ff3006900482fd12f91002f2ff62fad00172fcf2fe52fdc00262fe9007b0000000a016500a200652fed008e0058003a2f242f922f6000322fef2fe52f7e00b9002600ca00812f792fdb0157000d2fdb2f872f6f00ef00742fd2004e007c01562f7c2fec00c70002006a2fa900ba2f6c2fea2fef006400aa2f9f00ab2f2500232ffd2ed02ef30096012a2fe700b7002e011c2fe22fe200cc00722f602fb92f792f412f740035002900a72f832f7200ca00740048001100972fc90110019c2f3300f52feb001d001e001a2f342e872fe12f602efd008300652f3400852ff42f962f772faa0032005900dd2f7f2f232f7f00b72e8a2fd82f600016008f00b52f95001f2faa00292ff3009e2fd82fe300512f7800a22ec900682f662faf007f006600392eed0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000414000000000000000000000000000000000000dead18610159102c077b1da327e917cf0789074123b1242a0eaf0a5e038c1fdf1ffe050009431e8c1f321d681ec007c31b432db103c218f9115021842f8609e12221016a171e13e92bd12e6511dd20d201fd0b33070116b007bc1479122512ca15ae1cc224222d811f09169e03b802542db42c500ad60afb2fc70dc31b68081621ed1f2409ac037107d804a825d20b541b652ff8155300a6004e17dc15110ec3004c21ec1f3021a309fd2fb90aab059a210e2b4805050d980a3f058f2978101909d40bf81e0e050b0eac267f01d50da61f9e096e236319ba0bae06c21ca610270d1c0dc90d7e26071b2f282a16660aca1a60188f2fdb298616f407822ead11a102551a122ed72ddd10f11ffd1c81219c24781b7721bb1e5d026916661c4a1c4f08f427f606f02d190f9e24bc1e26043a20f721da0c221b85099e2fa0147311220de81ad815cb09c91cf926a501bc298a2f2a1c7414ba12322da91af81d6e1a4c018707bb212e1dc421f8022f1aab1ac01b7e169627f417460d8228d10fea148f1bef1aa70eb02d352c9914420b3328cc23141da0053f024a29f91bac2e2321051bfa247514eb2cc11cca155a2cfb193e0bf7030109221f4b29b21f500d99050609280c5c1d381d47114b14d02c9a03031ac01ee21bb12d8206571a65047710b90aca10b021d105e709711d740e931b952c7709f91c7f18df2a8c208e2de129772cd31fed1383250f2fe92f250f8e2e572e4e24a611e12bc412871d8c2f2f03300040045f259d1c0805551bc72422112603830d9316050ff7226b066e2f012dfd0e9612d5024923691ee001bc009421912eec28561d4911ea2bf02b3a125b252a0e3e1e5c03342d4a23cf23dc03a909a0054b2f88291f05370bd421e70df9112f27e92f530ffb20f5248d09f90b0a00af20f209de2fa00ac01a670cee123619b1266812bb01af1cbd1c04154708221a3e29c725fd28a1271109320cca002f122b268722e711932bba232715ab099f0b381ef304022b6401fb202320ba19141bc908f304c72a4813060ebc0ac90d9e1ee40185034825f012952b6600b01b0c2831182b1bb807b915a42a892ebb09d12b5e03bb00a926e0267015f525cb29141239245c15e9060f0eb71a5912d322732e321c5d0f5d183916751c9a041a051e0fb622682f951a4208af1df92222079119430d2d161e257d205a02ce27f419f80ba1278a023208c829d505c0116814510cc01ea40200168b217028e62cb90868186723931cee2502025812ae22ca17ef1bbc1948140907fe09d216981b501ebe2b952ec907df09661e9a2bef0f6e011d1bd40a502dc10d1e1960224709632a192d5125220eb403b9100c0c88145d19ef1a420dfe07f7257a2bbf19740221046e1b772d0400b60a2211f50ddf214500d6240b07f805ae0ae221821ef61bf827ce113b0866000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the same hybrid signature returns false once the address inside the key is replaced, without reverting
  for:
  - evidence-1
  - justification
  - what
- id: scheme-gate
  source: '0x346cdc35d7d78eb406c98530fe2fb846ab794426'
  file: contracts/modules/TectonicValidator.sol
  line: 299
  has: if (!isSchemeAllowed(smartAccount, schemeId)) {
  says: validation refuses any scheme the account's own allow list has not enabled, before the verifier is reached
  for:
  - action
- id: "entrypoint"
  logs: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  topic: "0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f"
  topics: [null, "0x0000000000000000000000009d814f261d84875dddcd420ac8b88188589dadc8"]
  from: 24758438
  to: 24758438
  min: 1
  says: "EntryPoint v0.7 ran an operation of an account that uses it"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  data: "0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.7 takes handleOps from a caller with code"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-23dabc92, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the account''s own allow list has the Falcon-only scheme switched off at the block (isSchemeAllowed(account,1)
    false; the card''s allow1 check read only the registry''s global list), so approving a Falcon-only key alone
    is unusable: validation refuses a scheme the account has not allowed (TectonicValidator line 299) and atomicUpgradeToPQ(1,…)
    as the account reverts ''PQ scheme must be enabled first'' — the action should say to enable the Falcon-only
    scheme first (setSchemeAllowList, callable  (the card was edited after this answer)'
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The shared registry''s Falcon-and-ECDSA verifier (unverified, 1,913 bytes) recovers the signer with
    ecrecover and compares it with the address embedded in the account-approved key; a real operation''s hybrid
    signature replays true and the same call with the key''s address swapped returns false, proving the comparison
    behaviorally. PQ-17, INFORMATIONAL, with unfixed: no-vouch — every key setter on the validator records for the
    calling account, so a replacement key can only be approved through this same check, which dies when the signer''s
    plain account migrates; the card stays in findings/, matching the lane''s sibling card ecdsaverifier-5fd39717.
    The author''s draft was accepted; the refuter confirmed the pattern and reason but corrected the action (the
    account''s own allow list has the Falcon-only scheme off at the block, so the fix is to enable that scheme first
    or approve a fresh hybrid key) — I folded that in and re-submitted; the model check accepted.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the real operation's hybrid signature replays true and the key-address-swapped replay returns false, the key setters record for the calling account so a replacement is approved only through this same check, the scheme allow lists are read as corrected (the account has scheme 2 allowed, Falcon-only off), and the no-vouch reason stands because the replacement path dies with the migration"
  claims: "b1210bc8696a122480d7e895580267ac8908beed72a65779665831298ffe5ce3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer signs the operation and can send EntryPoint v0.7 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The signer signs its own operation and can send handleOps itself on EntryPoint v0.7, so its wallet vouches first: covered."
  claims: "3d49a5cec8e134758e22cad6a2f07da627b19fcee5e7b749a7939983648b45da"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: op8-tx and handleops-open show the signer bundles its own operation on EntryPoint v0.7, so its wallet runs first and vouches: covered"
  claims: "3d49a5cec8e134758e22cad6a2f07da627b19fcee5e7b749a7939983648b45da"
related: []
---

## What happens

This verifier is the registry's Falcon-and-ECDSA check: it recovers the signer and compares it with the address inside the key. A signer whose account takes real code can send its operation itself through EntryPoint v0.7, so its wallet runs first and vouches.

## Evidence

- [A real operation](https://etherscan.io/tx/0xf28349c71fee6038fa070e3d19ad3d7d1817307a07b33ea9d6d333c54b90fa8c) passed this check; replayed it returns true, and false with the key's address replaced.
- [The verifier](https://etherscan.io/address/0x23dabc92e221d60aa75ca2c03e214142a962536f#code) has no verified source; its bytecode recovers with ecrecover and holds a fixed Falcon verifier address.
- [The validator](https://etherscan.io/address/0x346cdc35d7d78eb406c98530fe2fb846ab794426#code) checks the account's approved key and passes it unchanged to the verifier.

## Reviewer notes

### Mechanism

The validator module decodes the operation's compact signature (scheme, signature, key) and, for the Falcon-and-ECDSA scheme, requires the account's allow list (line 299) and key approval (line 350) before handing the message, the inner signature and the key unchanged to the shared registry (lines 354-355). The registry dispatches to this verifier by scheme; addVerifier cannot replace a scheme's verifier (lines 65, 93). This contract has no verified source (1,913 bytes of runtime code that reads no storage). It recovers the ECDSA half with a static call to the ecrecover precompile that forwards all remaining gas, trying the raw message, then its personal-sign hash, and compares the recovered address with the first 20 bytes of the key argument. The rest of the signature and key go to a Falcon verifier at an address held as a constant. A real operation of account 0x0a1c6b78 (2026-03-18) carried scheme 2: a 1,044-byte key (the owner's address plus a Falcon key) and a 1,131-byte inner signature (an ECDSA signature over the operation hash, then the Falcon part). Replayed against the verifier it returns true, and with the key's address replaced it returns false. The signer signs its own operation and can send handleOps itself on EntryPoint v0.7, so its own wallet runs first and vouches. An EIP-7702 delegation on the signer is not affected: the change still recovers one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No fixed gas amount here: both of the verifier's outward calls (the precompile and the Falcon verifier) forward all remaining gas, so the price change touches only the senders' limits, not a constant in this code.
- Ruled out: The registry cannot re-point the scheme: addVerifier requires the slot to be empty, so scheme 2 keeps this verifier unless the registry proxy is upgraded (line 65).
- Ruled out: The validator's hybrid branch never compares the address inside the key with the account's stored owner; the account chose that address when it approved the key (lines 350-356), so the signer is whoever the account approved.
- Ruled out: Looked for a key setter that survives the migration: every setter records the approval for the account that calls it (approve, revoke, the batch pair, the atomic upgrade; lines 232-279), and an uninstall invalidates every approval (line 216); no one else can set an account's keys.
- Ruled out: Other users not ruled out: the verifier is a permissionless view any contract may call; the only use found is accounts whose validator uses the shared registry, like the account whose operation is cited above.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
