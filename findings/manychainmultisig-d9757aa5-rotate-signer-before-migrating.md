---
id: manychainmultisig-d9757aa5-rotate-signer-before-migrating
format: 2
title: CCIP proposer multisig stops counting migrated signers
status: confirmed
severity: INFORMATIONAL
justification: Relayers submit signer ECDSA signatures; replacing them takes a timelock batch that needs signers of this set.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  name: ManyChainMultiSig
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e#code
  proxy_of: null
  copies: 78
  family: '0x09aae7037f3f02378ff8b36c4e90c76fdde9b4e0fa3372182f47d0d9a2f8745e'
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Replace a signer with setConfig through the timelock before that signer's account takes real code.
evidence_level: source
sources:
- who: skylenet:T-01a29212-aa33-7335-9561-2aa7bf38fd42
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a2928c-d8d3-756a-8dd2-ccfc38726bc7, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setRoot is open to anyone (ManyChainMultiSig.sol:193-200) and setConfig is onlyOwner, the timelock, whose admin is itself and whose proposers and bypasser need these signers"
  claims: "cd7320ff62a0faab6a237862d68048264d4a52950a8e68cfe6b62a9e24982c91"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: \"all need signers of this set\": by getConfig neither the sibling nor the bypasser reaches quorum without these 39 signers, and they and this multisig are the timelock's only proposers and bypasser"
  claims: "fad57acbfbf0bdda2e4a88e0d5de8761e725a72c8415ce472efb1294a3e2e640"
- who: "skylenet:T-01a2b4e3-aa85-7355-94c4-5bc806382ab1, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs at block 26,660,000 as stated: setRoot's ECDSA.recover, setConfig onlyOwner via the RBACTimelock, both proposers' and the bypasser's configs"
  claims: "3fcb67da74b8622db8b19efcbe35794adbbe97da2650cf7c3619ff6c72afc979"
related: []
unfixed: third-party
checks:
- id: ecdsa
  source: '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  file: src/ManyChainMultiSig.sol
  line: 220
  has: address signerAddress = ECDSA.recover(signedHash, sig.v, sig.r, sig.s);
  says: setRoot recovers each signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: submit
  source: '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  file: src/ManyChainMultiSig.sol
  lines:
  - 193
  - 200
  has: this method can be executed by anyone
  says: relayers submit the signed root
  for:
  - what
  - evidence-1
- id: execute
  source: '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  file: src/ManyChainMultiSig.sol
  line: 340
  has: function execute(Op calldata op, bytes32[] calldata proof) external payable {
  says: execute runs operations proven against the signed root
  for:
  - what
- id: setconfig
  source: '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  file: src/ManyChainMultiSig.sol
  lines:
  - 393
  - 399
  has: ) external onlyOwner {
  says: only the owner can replace the signer set
  for:
  - what
  - evidence-2
  - action
- id: owner
  call: '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner is CCIP's RBACTimelock
  for:
  - what
  - evidence-2
  - admin
- id: proposer-self
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  is: true
  says: this multisig holds the timelock proposer role
  for:
  - what
  - evidence-2
- id: proposer-sibling
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xe53289f32c8e690b7173aa33affe9b6b0cb0012f'
  is: true
  says: the sibling multisig also holds the proposer role
  for:
  - what
  - evidence-3
- id: bypasser
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  - '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  is: true
  says: a third multisig holds the bypasser role
  for:
  - what
  - evidence-3
- id: schedule
  source: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  file: src/RBACTimelock.sol
  lines:
  - 273
  - 278
  has: ) public virtual onlyRoleOrAdminRole(PROPOSER_ROLE) {
  says: only a proposer or the admin can schedule a timelock batch
  for:
  - what
  - evidence-2
  - justification
- id: config-self
  call: '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  fn: getConfig()(((address,uint8,uint8)[],uint8[32],uint8[32]))
  is:
  - - - '0x013d4a675fd02359c3c35abc514dafd97b127e34'
      - 0
      - 3
    - - '0x0d2730ad6d62a49907fb9273cd4a59d1092cb472'
      - 1
      - 3
    - - '0x15c50aadc2ff201fa0545996528082c9fc551eb0'
      - 2
      - 2
    - - '0x1a1981c347cd352cdf4882c343fc9c24c4796e94'
      - 3
      - 3
    - - '0x1bd478db8e202a887440b2f89e854927651ce142'
      - 4
      - 2
    - - '0x1e2cdb5fe0461c3688e090b879fd1156ed32a887'
      - 5
      - 2
    - - '0x29c5f7acfdea3f48486b282af0fa797b0f04d845'
      - 6
      - 1
    - - '0x3ce065c714810e0b2a85ed71f1582038823c75d8'
      - 7
      - 1
    - - '0x41eadbc688797a02bfabe48472995833489ce69d'
      - 8
      - 1
    - - '0x4833c0fce02c92ff8d92903bab14827ff1cbd4bf'
      - 9
      - 1
    - - '0x4c29a3a0ece46f27417953b925fa9cc01bf99253'
      - 10
      - 2
    - - '0x4d12e3bae007227ca63d55a8e3c4ddc3ebbfa2b6'
      - 11
      - 2
    - - '0x532657ddd472e9f9061963a44955acccee318b1c'
      - 12
      - 1
    - - '0x54081602645704ee2b76fee30e8b4d4f2d82d4e0'
      - 13
      - 2
    - - '0x568dcf31bee597cbca90f6063123f48df502532b'
      - 14
      - 2
    - - '0x5aa4d76f0cd8ea04fb3c4c4b771a0b9e03dc776c'
      - 15
      - 1
    - - '0x615b9b28b754afd1fd03ebab2bae8b14a6dc94ee'
      - 16
      - 1
    - - '0x6bfbf6bc4bc5cd20768daa6f58f0743baff2e5f4'
      - 17
      - 3
    - - '0x767edf33e430e14c6611cb1a9ea3108e2c6346c2'
      - 18
      - 2
    - - '0x7b404a74f7d78191f4359c6cc75f895b5a44bdb2'
      - 19
      - 2
    - - '0x843742760078df85609690d85827173a1a96d14a'
      - 20
      - 1
    - - '0x8569de6e68f22937e69b7338e47ee751accfb266'
      - 21
      - 1
    - - '0x89810cb91a5fe67ddf3483182f08e1559a5699de'
      - 22
      - 1
    - - '0x8abfc1005bee7ec7ddd4df69fac70399b9deff61'
      - 23
      - 2
    - - '0x957913184d083731770a15e4d401e4a8310bb5f3'
      - 24
      - 1
    - - '0x97d0895bed8acd240c32427191d96b18eb283748'
      - 25
      - 2
    - - '0x9a2595b4482f463fc629fbf5900e6fab6d4d5fd0'
      - 26
      - 2
    - - '0xade26816bb84a0c3cb8e468157eb4dc13b006c44'
      - 27
      - 2
    - - '0xb2675c40d0e3b7466cc419ccbdac289392618ce8'
      - 28
      - 1
    - - '0xd107276078c6605be0cec43d765733291b7102af'
      - 29
      - 1
    - - '0xd924a8a91c1406afaf55be2ad3ee24cc09d8814c'
      - 30
      - 2
    - - '0xe062e7d123ac8df480c56147f911144f55c10f88'
      - 31
      - 1
    - - '0xe3fe08c2ac10a690284edebf20a3820479277162'
      - 32
      - 1
    - - '0xea6247a8565de25e7d1e31f3055911566a2addc6'
      - 33
      - 2
    - - '0xf27805fd4416ce6cb433c5a63a39b2bcc47a4bf6'
      - 34
      - 1
    - - '0xf3c4a0c49234c6f08acf889522812d0647a8481b'
      - 35
      - 2
    - - '0xfbb1b9f0adfc8696e716cc8ad05a2febc1605028'
      - 36
      - 3
    - - '0xfc660abd73677bb4942f1bddd1054a975d228d29'
      - 37
      - 3
    - - '0xfccd1128fc823dd78e76240dc206a7a26494f271'
      - 38
      - 2
  - - 2
    - 2
    - 2
    - 2
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  says: this multisig's signer set and group quorums
  for:
  - what
  - notes
- id: config-sibling
  call: '0xe53289f32c8e690b7173aa33affe9b6b0cb0012f'
  fn: getConfig()(((address,uint8,uint8)[],uint8[32],uint8[32]))
  is:
  - - - '0x013d4a675fd02359c3c35abc514dafd97b127e34'
      - 0
      - 3
    - - '0x0d2730ad6d62a49907fb9273cd4a59d1092cb472'
      - 1
      - 3
    - - '0x15c50aadc2ff201fa0545996528082c9fc551eb0'
      - 2
      - 2
    - - '0x1a1981c347cd352cdf4882c343fc9c24c4796e94'
      - 3
      - 3
    - - '0x1bd478db8e202a887440b2f89e854927651ce142'
      - 4
      - 2
    - - '0x1e2cdb5fe0461c3688e090b879fd1156ed32a887'
      - 5
      - 2
    - - '0x29c5f7acfdea3f48486b282af0fa797b0f04d845'
      - 6
      - 1
    - - '0x3ce065c714810e0b2a85ed71f1582038823c75d8'
      - 7
      - 1
    - - '0x41eadbc688797a02bfabe48472995833489ce69d'
      - 8
      - 1
    - - '0x4833c0fce02c92ff8d92903bab14827ff1cbd4bf'
      - 9
      - 1
    - - '0x4c29a3a0ece46f27417953b925fa9cc01bf99253'
      - 10
      - 2
    - - '0x4d12e3bae007227ca63d55a8e3c4ddc3ebbfa2b6'
      - 11
      - 2
    - - '0x532657ddd472e9f9061963a44955acccee318b1c'
      - 12
      - 1
    - - '0x54081602645704ee2b76fee30e8b4d4f2d82d4e0'
      - 13
      - 2
    - - '0x568dcf31bee597cbca90f6063123f48df502532b'
      - 14
      - 2
    - - '0x5aa4d76f0cd8ea04fb3c4c4b771a0b9e03dc776c'
      - 15
      - 1
    - - '0x615b9b28b754afd1fd03ebab2bae8b14a6dc94ee'
      - 16
      - 1
    - - '0x6bfbf6bc4bc5cd20768daa6f58f0743baff2e5f4'
      - 17
      - 3
    - - '0x70f498a0ad8a17fc853fcb8edbe31fbce71173e6'
      - 18
      - 2
    - - '0x767edf33e430e14c6611cb1a9ea3108e2c6346c2'
      - 19
      - 2
    - - '0x7b404a74f7d78191f4359c6cc75f895b5a44bdb2'
      - 20
      - 2
    - - '0x843742760078df85609690d85827173a1a96d14a'
      - 21
      - 1
    - - '0x8569de6e68f22937e69b7338e47ee751accfb266'
      - 22
      - 1
    - - '0x89810cb91a5fe67ddf3483182f08e1559a5699de'
      - 23
      - 1
    - - '0x8abfc1005bee7ec7ddd4df69fac70399b9deff61'
      - 24
      - 2
    - - '0x957913184d083731770a15e4d401e4a8310bb5f3'
      - 25
      - 1
    - - '0x97d0895bed8acd240c32427191d96b18eb283748'
      - 26
      - 2
    - - '0x9a2595b4482f463fc629fbf5900e6fab6d4d5fd0'
      - 27
      - 2
    - - '0xa42c8570771240d1e2f3211064a7c7472cc05b7d'
      - 28
      - 3
    - - '0xa69dceb575892efe06c90b4c79be7dec5112de7b'
      - 29
      - 1
    - - '0xade26816bb84a0c3cb8e468157eb4dc13b006c44'
      - 30
      - 2
    - - '0xb2675c40d0e3b7466cc419ccbdac289392618ce8'
      - 31
      - 1
    - - '0xd107276078c6605be0cec43d765733291b7102af'
      - 32
      - 1
    - - '0xd924a8a91c1406afaf55be2ad3ee24cc09d8814c'
      - 33
      - 2
    - - '0xe062e7d123ac8df480c56147f911144f55c10f88'
      - 34
      - 1
    - - '0xe3fe08c2ac10a690284edebf20a3820479277162'
      - 35
      - 1
    - - '0xea6247a8565de25e7d1e31f3055911566a2addc6'
      - 36
      - 2
    - - '0xf27805fd4416ce6cb433c5a63a39b2bcc47a4bf6'
      - 37
      - 1
    - - '0xf3c4a0c49234c6f08acf889522812d0647a8481b'
      - 38
      - 2
    - - '0xfbb1b9f0adfc8696e716cc8ad05a2febc1605028'
      - 39
      - 3
    - - '0xfc660abd73677bb4942f1bddd1054a975d228d29'
      - 40
      - 3
    - - '0xfccd1128fc823dd78e76240dc206a7a26494f271'
      - 41
      - 2
  - - 2
    - 2
    - 2
    - 2
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  says: the sibling proposer's set holds this multisig's 39 signers and 3 more, one in each of groups 1, 2 and 3, whose quorums are 2
  for:
  - what
  - evidence-3
  - notes
- id: config-bypasser
  call: '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  fn: getConfig()(((address,uint8,uint8)[],uint8[32],uint8[32]))
  is:
  - - - '0x013d4a675fd02359c3c35abc514dafd97b127e34'
      - 0
      - 18
    - - '0x0d2730ad6d62a49907fb9273cd4a59d1092cb472'
      - 1
      - 18
    - - '0x124ba7e2188074335a0e9b12b449ad5781a73d60'
      - 2
      - 15
    - - '0x15c50aadc2ff201fa0545996528082c9fc551eb0'
      - 3
      - 21
    - - '0x1620e85235c124303d03671b5de5ca12249a16bf'
      - 4
      - 12
    - - '0x1a1981c347cd352cdf4882c343fc9c24c4796e94'
      - 5
      - 18
    - - '0x1bd478db8e202a887440b2f89e854927651ce142'
      - 6
      - 21
    - - '0x1e2cdb5fe0461c3688e090b879fd1156ed32a887'
      - 7
      - 21
    - - '0x266a433524af2a471d381d8ad4ad70ddaa5dc112'
      - 8
      - 7
    - - '0x29c5f7acfdea3f48486b282af0fa797b0f04d845'
      - 9
      - 20
    - - '0x2b73763722378ab2013cb0877946f69fc3727fd8'
      - 10
      - 8
    - - '0x2b88575011c5e11389ddb50d28d31c7d06b352a0'
      - 11
      - 14
    - - '0x2bbb172cd88dcad64cbe762dcc53e6f96a17d1d6'
      - 12
      - 10
    - - '0x3c6ce61b611e3b41289c2fafa5bc4e150dd88de3'
      - 13
      - 6
    - - '0x3ce065c714810e0b2a85ed71f1582038823c75d8'
      - 14
      - 20
    - - '0x4189a291cc7e497015b45d4bb046dc0a82580688'
      - 15
      - 16
    - - '0x41eadbc688797a02bfabe48472995833489ce69d'
      - 16
      - 20
    - - '0x43640f208956c7d49e04f40ff95df818643b76aa'
      - 17
      - 13
    - - '0x4833c0fce02c92ff8d92903bab14827ff1cbd4bf'
      - 18
      - 20
    - - '0x48a094f7a354d8fad7263ea2a82391d105df6628'
      - 19
      - 6
    - - '0x4c29a3a0ece46f27417953b925fa9cc01bf99253'
      - 20
      - 21
    - - '0x4d12e3bae007227ca63d55a8e3c4ddc3ebbfa2b6'
      - 21
      - 21
    - - '0x532657ddd472e9f9061963a44955acccee318b1c'
      - 22
      - 20
    - - '0x54081602645704ee2b76fee30e8b4d4f2d82d4e0'
      - 23
      - 21
    - - '0x568dcf31bee597cbca90f6063123f48df502532b'
      - 24
      - 21
    - - '0x570f41d83b1031d382f641b9a532a8d7cbd7a695'
      - 25
      - 7
    - - '0x5aa4d76f0cd8ea04fb3c4c4b771a0b9e03dc776c'
      - 26
      - 20
    - - '0x5bd3a90e94bb8aa6fe6ccf494e292f5f707b92d6'
      - 27
      - 4
    - - '0x5bf2821b248e85439b5d7c5a2bcb055eb54ad29f'
      - 28
      - 11
    - - '0x5c33bf560f29e04df8a666493aad8e47eea9b1c8'
      - 29
      - 4
    - - '0x615b9b28b754afd1fd03ebab2bae8b14a6dc94ee'
      - 30
      - 20
    - - '0x6924e54339c7f28730dbb4b842a7fe86ed01ecf7'
      - 31
      - 5
    - - '0x6b0f508b8cbef970faf9e8a28b9b4c6f1fd3afae'
      - 32
      - 15
    - - '0x6bfbf6bc4bc5cd20768daa6f58f0743baff2e5f4'
      - 33
      - 18
    - - '0x70c2ddc97c4faea760027d45e5de4d1e2ad2b9a5'
      - 34
      - 12
    - - '0x767edf33e430e14c6611cb1a9ea3108e2c6346c2'
      - 35
      - 21
    - - '0x7b404a74f7d78191f4359c6cc75f895b5a44bdb2'
      - 36
      - 21
    - - '0x7eff312905dedb38bf8f07befadff96376154374'
      - 37
      - 2
    - - '0x843742760078df85609690d85827173a1a96d14a'
      - 38
      - 20
    - - '0x89810cb91a5fe67ddf3483182f08e1559a5699de'
      - 39
      - 20
    - - '0x8abfc1005bee7ec7ddd4df69fac70399b9deff61'
      - 40
      - 21
    - - '0x9079410666ed02725ee9d148398cee26397c2a36'
      - 41
      - 3
    - - '0x925d7ea0ade586dbfd56a942bb297286ce428c79'
      - 42
      - 16
    - - '0x9453e18f03a36e2a2c70598de520bd24434d2d1d'
      - 43
      - 12
    - - '0x957913184d083731770a15e4d401e4a8310bb5f3'
      - 44
      - 20
    - - '0x9a2595b4482f463fc629fbf5900e6fab6d4d5fd0'
      - 45
      - 21
    - - '0xa3177f64efe98422e782bc17be7971f01187b7cf'
      - 46
      - 9
    - - '0xa35b7219521134caf52dccad44d604335b64a4fb'
      - 47
      - 8
    - - '0xa85936633588fc7a120061ca973e65ce83839f87'
      - 48
      - 15
    - - '0xade26816bb84a0c3cb8e468157eb4dc13b006c44'
      - 49
      - 21
    - - '0xb122347811e8e9c89cdbfd761fbc9929f52090b9'
      - 50
      - 3
    - - '0xb2675c40d0e3b7466cc419ccbdac289392618ce8'
      - 51
      - 20
    - - '0xc6fa4c71f42dd1881e29dde853fa5ccd18a59624'
      - 52
      - 8
    - - '0xd107276078c6605be0cec43d765733291b7102af'
      - 53
      - 20
    - - '0xd3094f770579afd66711847ce9e9c42d10ba2264'
      - 54
      - 8
    - - '0xd924a8a91c1406afaf55be2ad3ee24cc09d8814c'
      - 55
      - 21
    - - '0xe062e7d123ac8df480c56147f911144f55c10f88'
      - 56
      - 20
    - - '0xe3fe08c2ac10a690284edebf20a3820479277162'
      - 57
      - 20
    - - '0xea6247a8565de25e7d1e31f3055911566a2addc6'
      - 58
      - 21
    - - '0xf27805fd4416ce6cb433c5a63a39b2bcc47a4bf6'
      - 59
      - 20
    - - '0xf3c4a0c49234c6f08acf889522812d0647a8481b'
      - 60
      - 21
    - - '0xf721cefdbd939ba732e145817dca810e6064c4b7'
      - 61
      - 2
    - - '0xfb670b97d0a417d34b5123d1b6536a4c1bb5cb5b'
      - 62
      - 17
    - - '0xfbb1b9f0adfc8696e716cc8ad05a2febc1605028'
      - 63
      - 18
    - - '0xfc660abd73677bb4942f1bddd1054a975d228d29'
      - 64
      - 18
    - - '0xfccd1128fc823dd78e76240dc206a7a26494f271'
      - 65
      - 21
  - - 3
    - 3
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 2
    - 2
    - 2
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  - - 0
    - 0
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 1
    - 0
    - 0
    - 19
    - 19
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
    - 0
  says: the bypasser's quorum groups include this proposer's signers
  for:
  - what
  - evidence-3
  - notes
- id: opcount
  call: '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  fn: getOpCount()(uint40)
  is: '2605'
  says: the multisig has executed operations and is in use
  for:
  - what
- id: admin-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  is: 1
  says: the timelock's ADMIN_ROLE has one holder
  for:
  - justification
  - notes
- id: admin-self
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0'
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: that holder is the timelock itself, so no outside account schedules setConfig as admin
  for:
  - justification
  - notes
---

## What happens

This multisig is a proposer for CCIP's timelock. Relayers submit signer ECDSA signatures, so a signer with real code cannot vouch and the quorum can fail. The timelock replaces signers only on a batch from its proposers or its bypasser, which all need signers of this set.

## Evidence

- [setRoot](https://etherscan.io/address/0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e#code) recovers signer ECDSA signatures, and relayers submit them.
- [setConfig](https://etherscan.io/address/0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e#code) is onlyOwner; the owner is CCIP's RBACTimelock, whose proposers are this multisig and a sibling.
- The [sibling](https://etherscan.io/address/0xe53289f32c8e690b7173aa33affe9b6b0cb0012f#code) signer set holds all 39 of this one and 3 more, one in each of three groups, so it needs these signers too; so do the bypasser's quorum groups.

## Reviewer notes

### Mechanism

setRoot recovers each signature with ECDSA.recover and requires the root group quorum; execute runs operations proven against that root. setConfig replaces the signer set and is onlyOwner. The owner is RBACTimelock 0x44835bbb, which can call setConfig only in a batch scheduled by a proposer (or executed by its bypasser). The proposers are this multisig and 0xe53289f32c8e690b7173aa33affe9b6b0cb0012f; this multisig's 39 signers are all in the sibling's 42-signer set. The sibling's 3 other signers sit one in each of its groups 1, 2 and 3, and each group needs 2, so the sibling cannot act without this set's signers either. The bypasser 0x117ec8ad107976e1dbcc21717ff78407bc36aadc has 66 signers, but its root quorum needs groups 18, 20 and 21, whose members are all in this proposer's set, so it cannot act without this set's signers. A signer can therefore be replaced only with signatures from some of this set's signers, not by an independent manager.

### Checks

- setRoot: ECDSA.recover at src/ManyChainMultiSig.sol line 220; setConfig onlyOwner at lines 393-399.
- owner() = 0x44835bbba9d40deda9b64858095ecfb2693c9449; hasRole(PROPOSER_ROLE) true for this multisig and 0xe53289f32c8e690b7173aa33affe9b6b0cb0012f; hasRole(BYPASSER_ROLE) true for 0x117ec8ad107976e1dbcc21717ff78407bc36aadc.
- getConfig at block 26,660,000: this set 39 signers; sibling 42; bypasser 66 with the group structure in the checks.
- getOpCount at block 26,660,000: 2605; the multisig is in use.
- ADMIN_ROLE's only holder at block 26,660,000 is the timelock itself, so scheduling setConfig needs a proposer or the bypasser.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4277: copies 30: the addresses that run this code and hold ETH or were called between blocks 26,032,000 and 26,680,000 (Xatu); 29 other addresses on this code are in use; none passes both of this card's proposer checks, so none gets a copy card and all go to a hand reading. The same change corrects which of the two proposers' signer sets contains the other.
- 2026-12-27: #5761: copies 78: every address that runs this code at the block (Xatu's contract table, 81 addresses, 78 in use); the 48 not counted before fail this card's proposer checks and have a line of no-card.tsv each.
