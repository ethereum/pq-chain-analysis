---
id: sequencerinbox-5fd4f8c1-da-committee-bls
format: 2
title: GEN chain's batch data rests on a one-member BLS committee quantum can forge
status: confirmed
severity: LOW
justification: "A forged committee key hides the chain's data; the rollup's owner can end the committee path with one setting."
category: classical-exposure
pattern: PQ-6
study: null
as_of: 2026-12-24
block: 26700000
contract:
  address: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  name: SequencerInbox
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4#code
  proxy_of: '0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324'
  copies: 20
  family: "0x7a8f768a25771016f8e5bc7388d36d171213387007da63f1e43bfe3eb691f2f8"
  upgradeable: 'yes'
  admin: '0xf159ebfbdb7248c21a49e91f049df841f2519575'
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: "Invalidate the keyset with invalidateKeysetHash before any attack, and make the batch poster send its data in calldata."
evidence_level: executed
checks:
- id: keyset-live
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  fn: isValidKeysetHash(bytes32)(bool)
  args:
  - '0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf'
  is: true
  says: the committee keyset is registered at the block
  for:
  - what
  - evidence-1
- id: keyset-log
  logs: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  topic: '0xabca9b7986bc22ad0160eb0cb88ae75411eacfba4052af0b457a9335ef655722'
  from: 26237106
  to: 26237197
  count: 1
  has: '0x000000000000000100000000000000010121'
  says: the registered keyset has one member and needs one signature
  for:
  - what
  - evidence-1
  - justification
- id: batch
  tx: '0x978a559ba3626847fecbc0ed6dfa3f3287c02c47e578bc273161038005d6c452'
  to: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  ok: true
  says: a batch 32 blocks before the block that carries only a committee vote naming this keyset
  for:
  - what
  - evidence-1
- id: vote-real
  call: '0x000000000000000000000000000000000000000f'
  data: '0x000000000000000000000000000000000dd6cb6f28706026530566e368bd446ce894b501e4a96983f87f034459e3640474d268e64339db1fbd6d89f97a11346200000000000000000000000000000000108ea2cd1f3ff347d7240bd022c358755dba1df076426018d3281561c09e1c160ef92a2ed09f7beb3d0e0c8d4834f15200000000000000000000000000000000024aa2b2f08f0a91260805272dc51051c6e47ad4fa403b02b4510b647ae3d1770bac0326a805bbefd48056c8c121bdb80000000000000000000000000000000013e02b6052719f607dacd3a088274f65596bd0d09920b61ab5da61bbdc7f5049334cf11213945d57e5ac7d055d042b7e000000000000000000000000000000000ce5d527727d6e118cc9cdc6da2e351aadfd9baa8cbdd3a76d429a695160d12c923ac9cc3baca289e193548608b82801000000000000000000000000000000000606c4a02ea734cc32acd2b02bc28b99cb3e287e85a763af267492ab572e99ab3f370d275cec1da1aaa9075ff05f79be0000000000000000000000000000000018040293618291231f48bbc246b50b4d5a1366b2d994074b2ac4094125b057127da799119ec2e89fdeac888a9978eeb90000000000000000000000000000000010da0b2fd5f156b1d775a135abd4ea7b38dcbff8903a1f6e132cb1c222a490fa485485930aee7c180f1d3c2ef0be0359000000000000000000000000000000000f24d90efa7db34f42cefa18ae1ab1e08f780e613e0baf8e28c322a0d52b915fcff3e143a9daa7c2ba525029066f82300000000000000000000000000000000006aa6ff965bfff2e8d3e6ade9e038412d767778850c717b388fb17e40c359c8ef3b99b4e7aee94b88f7d96c09e8d522a00000000000000000000000000000000196fbec9942400b7772ce371c8ccc8ed0cd3926398cd62f1b900758b82591174295eb7ac00555d40051ad280ceb2cfa700000000000000000000000000000000120e9803fd21d332015b3ec22ae180cbd1f3cf89561a0c5bd914dc5f746d692cefcb4762a012af0fe55c1148f138221a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that batch's vote verifies against the committee's key with Ethereum's own BLS12-381 pairing precompile
  for:
  - what
  - evidence-2
  - notes
- id: vote-test
  call: '0x000000000000000000000000000000000000000f'
  data: '0x0000000000000000000000000000000016915ca1ccf6651a5dd5614296afdfb1078a62ae146202c398035f118ba3837da29bcc0a19fbc951f2b5642f524e33c1000000000000000000000000000000000f5d181360775c9a7b8c35e7858ff8b3cd55b996e62e990f8d1d0ddee84d3990b8381360f793100c0e1cde0ed3e0b7c800000000000000000000000000000000024aa2b2f08f0a91260805272dc51051c6e47ad4fa403b02b4510b647ae3d1770bac0326a805bbefd48056c8c121bdb80000000000000000000000000000000013e02b6052719f607dacd3a088274f65596bd0d09920b61ab5da61bbdc7f5049334cf11213945d57e5ac7d055d042b7e000000000000000000000000000000000ce5d527727d6e118cc9cdc6da2e351aadfd9baa8cbdd3a76d429a695160d12c923ac9cc3baca289e193548608b82801000000000000000000000000000000000606c4a02ea734cc32acd2b02bc28b99cb3e287e85a763af267492ab572e99ab3f370d275cec1da1aaa9075ff05f79be000000000000000000000000000000000af6cbb96bb0212969aef9c3f649d39da4e0e0fa07bb5a3f012cd65fa77a8effee123297ce1e9932b47c591eada43b320000000000000000000000000000000007c838cfec92cb84dbf5f1886e5b5bcd2827b875c5106479d037ab3c5589a2b346288433b9cdedba53075546370afd7f00000000000000000000000000000000076f675ee11b014419164c8267779329c77183f893027fd41b8d21e162ecd023b4cbeafe5f711be78b7d78d3ff851ce50000000000000000000000000000000010d012c955f66560037610e01e11f0f239daa9d7528975da1ffd467955f97da144580b266dc96c68991188aae6e229e50000000000000000000000000000000016111dd92994246f782f28808c21571babd0f99571c1194c086ab14166e2bedb7ab17b6bf9a48adcbeadfba1e1652f8c0000000000000000000000000000000012c199fe50c671cb68f772ce1191fb33ea1c7c59342156d34d33fdf41f2f7fefdd73f44f3d047faae83d152ee2c1a11a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a vote made with a test key verifies the same way against that test key
  for:
  - evidence-2
  - notes
- id: vote-wrong
  call: '0x000000000000000000000000000000000000000f'
  data: '0x0000000000000000000000000000000016915ca1ccf6651a5dd5614296afdfb1078a62ae146202c398035f118ba3837da29bcc0a19fbc951f2b5642f524e33c1000000000000000000000000000000000f5d181360775c9a7b8c35e7858ff8b3cd55b996e62e990f8d1d0ddee84d3990b8381360f793100c0e1cde0ed3e0b7c800000000000000000000000000000000024aa2b2f08f0a91260805272dc51051c6e47ad4fa403b02b4510b647ae3d1770bac0326a805bbefd48056c8c121bdb80000000000000000000000000000000013e02b6052719f607dacd3a088274f65596bd0d09920b61ab5da61bbdc7f5049334cf11213945d57e5ac7d055d042b7e000000000000000000000000000000000ce5d527727d6e118cc9cdc6da2e351aadfd9baa8cbdd3a76d429a695160d12c923ac9cc3baca289e193548608b82801000000000000000000000000000000000606c4a02ea734cc32acd2b02bc28b99cb3e287e85a763af267492ab572e99ab3f370d275cec1da1aaa9075ff05f79be000000000000000000000000000000000af6cbb96bb0212969aef9c3f649d39da4e0e0fa07bb5a3f012cd65fa77a8effee123297ce1e9932b47c591eada43b320000000000000000000000000000000007c838cfec92cb84dbf5f1886e5b5bcd2827b875c5106479d037ab3c5589a2b346288433b9cdedba53075546370afd7f000000000000000000000000000000000f24d90efa7db34f42cefa18ae1ab1e08f780e613e0baf8e28c322a0d52b915fcff3e143a9daa7c2ba525029066f82300000000000000000000000000000000006aa6ff965bfff2e8d3e6ade9e038412d767778850c717b388fb17e40c359c8ef3b99b4e7aee94b88f7d96c09e8d522a00000000000000000000000000000000196fbec9942400b7772ce371c8ccc8ed0cd3926398cd62f1b900758b82591174295eb7ac00555d40051ad280ceb2cfa700000000000000000000000000000000120e9803fd21d332015b3ec22ae180cbd1f3cf89561a0c5bd914dc5f746d692cefcb4762a012af0fe55c1148f138221a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the test key's vote does not verify against the committee's key
  for:
  - notes
- id: real-batch
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  data: '0x8f111f3c000000000000000000000000000000000000000000000000000000000000012a00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ea8e000000000000000000000000000000000000000000000000000000000000eb8100000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfb8c80f275325fd57101a14ee34383176648e8edd9cc676fd271f5a5b179a29f8000000006b40c9b80100000000000000010dd6cb6f28706026530566e368bd446ce894b501e4a96983f87f034459e3640474d268e64339db1fbd6d89f97a11346209726f1d1a3ff35273f79be62088546206bd2d947d42b2a69408bd3f3612da0e0fb2d5cfe0b484147cf0f372b7cab9590000000000000000000000000000'
  from: '0xa341190e685b5cf170317443774c8f3c94ed45ba'
  at: 26699967
  is: 0x
  says: the real batch, run again just before its block, is accepted
  for:
  - notes
- id: forged-batch
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  data: '0x8f111f3c000000000000000000000000000000000000000000000000000000000000012a00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ea8e000000000000000000000000000000000000000000000000000000000000eb8100000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf95a1b39f18d35d3bbc7a89a004d29dc86a5a1764b65497d0e38f9213e2e3b1b7000000006b40c9b801000000000000000116915ca1ccf6651a5dd5614296afdfb1078a62ae146202c398035f118ba3837da29bcc0a19fbc951f2b5642f524e33c10aa3f9d6d90889ffcf8f71cebdbbb423972191ee0d5679afda13c4c20e63bc936673ec9db9c0eff3abe221f12c1ef2e30000000000000000000000000000'
  from: '0xa341190e685b5cf170317443774c8f3c94ed45ba'
  at: 26699967
  is: 0x
  says: 'the same call with a vote for made-up data is accepted: the inbox does not check the signature'
  for:
  - what
  - evidence-3
- id: wrong-keyset
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  data: '0x8f111f3c000000000000000000000000000000000000000000000000000000000000012a00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ea8e000000000000000000000000000000000000000000000000000000000000eb8100000000000000000000000000000000000000000000000000000000000000b2887521d1cadbcfa91eec65aa16715b94ffc1c9654ba57ea2ef1a2127bca1127a83b8c80f275325fd57101a14ee34383176648e8edd9cc676fd271f5a5b179a29f8000000006b40c9b80100000000000000010dd6cb6f28706026530566e368bd446ce894b501e4a96983f87f034459e3640474d268e64339db1fbd6d89f97a11346209726f1d1a3ff35273f79be62088546206bd2d947d42b2a69408bd3f3612da0e0fb2d5cfe0b484147cf0f372b7cab9590000000000000000000000000000'
  from: '0xa341190e685b5cf170317443774c8f3c94ed45ba'
  at: 26699967
  reverts_with: '0x00f20c5d7521d1cadbcfa91eec65aa16715b94ffc1c9654ba57ea2ef1a2127bca1127a83'
  says: a batch that names another keyset is refused
  for:
  - evidence-3
  - notes
- id: other-sender
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  data: '0x8f111f3c000000000000000000000000000000000000000000000000000000000000012a00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ea8e000000000000000000000000000000000000000000000000000000000000eb8100000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf95a1b39f18d35d3bbc7a89a004d29dc86a5a1764b65497d0e38f9213e2e3b1b7000000006b40c9b801000000000000000116915ca1ccf6651a5dd5614296afdfb1078a62ae146202c398035f118ba3837da29bcc0a19fbc951f2b5642f524e33c10aa3f9d6d90889ffcf8f71cebdbbb423972191ee0d5679afda13c4c20e63bc936673ec9db9c0eff3abe221f12c1ef2e30000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  at: 26699967
  reverts_with: '0x2dd9fc97'
  says: the forged batch is refused from an account that is not the batch poster
  for:
  - what
  - evidence-3
  - justification
- id: gate
  source: '0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324'
  file: src/bridge/SequencerInbox.sol
  line: 634
  has: if (!dasKeySetInfo[dasKeysetHash].isValidKeyset) revert NoSuchKeyset(dasKeysetHash);
  says: the inbox checks only that the keyset is registered
  for:
  - evidence-3
  - what
- id: node
  ref: https://github.com/OffchainLabs/nitro/blob/89cef87e409a5f2a8366db3c81593ed5b5e57df2/daprovider/das/dasutil/dasutil.go#L167
  says: Nitro's node software checks the vote's BLS signature against the keyset
  for:
  - what
  - justification
  - notes
- id: invalidate
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  data: '0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf'
  from: '0xa08998dec8a01fc8ea41463b921d54496ef8212b'
  is: 0x
  says: the rollup owner can invalidate the keyset
  for:
  - action
  - justification
- id: invalidate-other
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  data: '0x84420860c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x23295f0e0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a08998dec8a01fc8ea41463b921d54496ef8212b'
  says: another account cannot
  for:
  - notes
- id: vote-after
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  data: '0x8f111f3c000000000000000000000000000000000000000000000000000000000000012b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eb81000000000000000000000000000000000000000000000000000000000000eb8200000000000000000000000000000000000000000000000000000000000000b288c2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadfb8c80f275325fd57101a14ee34383176648e8edd9cc676fd271f5a5b179a29f8000000006b40c9b80100000000000000010dd6cb6f28706026530566e368bd446ce894b501e4a96983f87f034459e3640474d268e64339db1fbd6d89f97a11346209726f1d1a3ff35273f79be62088546206bd2d947d42b2a69408bd3f3612da0e0fb2d5cfe0b484147cf0f372b7cab9590000000000000000000000000000'
  from: '0xa341190e685b5cf170317443774c8f3c94ed45ba'
  override:
    '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4':
      stateDiff:
        '0xc3f6df2ba8bdb4518e92dac047d09c8b66381255c718596aa37f59d787ff5714': '0x0000000000000000000000000000000000000000000000000000000190590d00'
  reverts_with: '0x00f20c5dc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf'
  says: with the keyset marked invalid, a new batch with the real vote is refused
  for:
  - notes
  - action
- id: data-after
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  data: '0x8f111f3c000000000000000000000000000000000000000000000000000000000000012b00000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eb81000000000000000000000000000000000000000000000000000000000000eb82000000000000000000000000000000000000000000000000000000000000003300010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000'
  from: '0xa341190e685b5cf170317443774c8f3c94ed45ba'
  override:
    '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4':
      stateDiff:
        '0xc3f6df2ba8bdb4518e92dac047d09c8b66381255c718596aa37f59d787ff5714': '0x0000000000000000000000000000000000000000000000000000000190590d00'
  is: 0x
  says: with the keyset marked invalid, a new batch that carries its data is accepted
  for:
  - notes
  - action
- id: sx-data
  tx: '0x7389f49165c1c867920695c1a25d2d0686cb124ee59b32b2b8cd5f67c4fb635e'
  to: '0xd80a805c86c14c879420ec6acb366d04d318fc0c'
  ok: true
  says: one of SX Network's batches that carried its data
  for:
  - notes
- id: set-keyset
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  data: '0xd1ce8da8000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000036e65770000000000000000000000000000000000000000000000000000000000'
  from: '0xa08998dec8a01fc8ea41463b921d54496ef8212b'
  is: 0x
  says: the owner can register another keyset
  for:
  - action
  - justification
- id: bridge
  call: '0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4'
  fn: bridge()(address)
  is: '0xeeffe30979047e99e9473bf4d75c7ffb63d0ac3a'
  says: the bridge that holds the chain's GEN
  for:
  - whose
  - notes
- id: escrow
  call: '0x4242424228c275c5b44e24c53f081e9246025a2f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeeffe30979047e99e9473bf4d75c7ffb63d0ac3a'
  is: 3504751995042626683603783209
  says: the bridge holds 3,504,751,995 GEN
  for:
  - whose
  - notes
- id: poster
  call: "0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4"
  fn: "isBatchPoster(address)(bool)"
  args: ["0xa341190e685b5cf170317443774c8f3c94ed45ba"]
  is: true
  says: "this account posts the batches"
  for: [what, notes]
- id: poster-key
  code: "0xa341190e685b5cf170317443774c8f3c94ed45ba"
  is: "empty"
  says: "the batch poster is an account without code, so an ECDSA key"
  for: [what, notes]
- id: shared-plume
  call: "0x85ec1b9138a8b9659a51e2b51bb0861901040b59"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
  is: true
  says: "Plume's inbox accepts the same committee's keyset"
  for: [notes]
- id: shared-reya
  call: "0x6ca2a628fb690bd431f4aa608655ce37c66aff9d"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
  is: true
  says: "Reya's inbox accepts the same committee's keyset"
  for: [notes]
- id: shared-lasernet
  call: "0x661b39a5eb200dfcbb436d98453bdbf88da02aa1"
  fn: "isValidKeysetHash(bytes32)(bool)"
  args: ["0xc2c008db9d0d25ca30d60080f5ebd3d114dbccd95f2bd2df05446eae6b1acadf"]
  is: true
  says: "LaserNet's inbox accepts the same committee's keyset"
  for: [notes]
- id: keyset-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/f92b59b28ca29f79a7ebf16bc7ccb555b6c09e3b/keyset-switch/README.md"
  says: "the record of the fork run, with its script and output"
  for: [justification, action, evidence-3, what, notes]
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Keyset 0xc2c008db is live with one member and one signature (log); inbox gate checks only the registered keyset (line 634); forged vote accepted from the poster only; real vote verifies via 0x0f."
  claims: "10c55f139fbd81d38589518ae8b9ccdc8a42d6391135b459ed98ef92a192e9fb"
- who: "CPerezz:census-01a28342, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: keyset-live and keyset-log show a registered one-member, one-vote keyset; batch and vote-real show a real committee vote passing EIP-2537; invalidate and set-keyset back the owner's one setting that ends the path, and the fork run record shows votes refused after it with calldata batches and withdrawals still working: LOW by the rubric's one-known-operator setting"
  claims: "f15d763cab0cc238c97905186754ee554cb20cd7bd013a7faea7b044eacea2a9"
related:
- sequencerinbox-85ec1b91-da-committee-bls
- onestepproverhostio-ddad5e59-fault-proof-blob-opening
---

## What happens

This rollup, which uses GEN as its currency, posts its data as votes of a one-member BLS committee. A quantum attacker with that member's key and the batch poster's can post a vote for data nobody has, and withdrawals would then stop. The owner can end this with one call, if it comes first.

## Evidence

- The [keyset](https://etherscan.io/address/0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4#events) has one member and needs one vote; a [recent batch](https://etherscan.io/tx/0x978a559ba3626847fecbc0ed6dfa3f3287c02c47e578bc273161038005d6c452) carries only such a vote.
- That batch's vote passes [Ethereum's BLS12-381 check](https://eips.ethereum.org/EIPS/eip-2537) for the member's key, and a test key can make one the same way.
- In a [fork run](https://github.com/ethereum/pq-chain-analysis/blob/f92b59b28ca29f79a7ebf16bc7ccb555b6c09e3b/keyset-switch/README.md), the [inbox](https://etherscan.io/address/0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4#code) took a vote for invented data. After the owner's call it refused every vote, still took data in calldata, and withdrawals still paid.

## Reviewer notes

### Mechanism

The batch header 0x88 marks a data-availability certificate: keyset hash, data hash, timeout, version, signers and a BLS12-381 signature. SequencerInbox requires a batch poster and a registered keyset hash (line 634); the nodes verify the signature against the keyset (nitro dasutil.go line 167) and then fetch the data by its hash. A forged certificate names a hash whose data was never published, so honest nodes cannot compute the state after it and validators cannot confirm withdrawals.

### Checks

- eth_getCode at block 26,700,000: 2,242 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324
- EIP-1967 admin slot at block 26,700,000: 0xf159ebfbdb7248c21a49e91f049df841f2519575
- Sourcify and Etherscan (a Similar Match only) for 0x5fd4f8c159162d31aebdc4c2ebe190246585d4c4: not verified; Etherscan shows only a Similar Match of 0xa5565d266c3c3ee90b16be8a5b13d587ef559fb0, a lead
- Sourcify for 0x6f2e7f9b5db5e4e9b5b1181d2eb0e4972500c324: verified, name SequencerInbox
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- The message (data hash, timeout, version) is hashed to the curve as Nitro does: keccak-256 as a field element through precompile 0x10; the pairing check is precompile 0x0f.
- Plume, Reya and LaserNet registered the same keyset hash (their own cards): one forged committee key serves all four chains.
- Ruled out: taking the escrow by the vote alone. The batch poster 0xa341190e, a plain ECDSA account, has to send the batch, and validators are on an allow-list.
- Value: 3,504,751,995 GEN in the bridge; GEN has no price in tools/tokens.json, so value.usd is 0.
- The chain's fault proofs use the HostIo prover 0xddad5e59, which has its own card.
- Fork run at block 26,700,000: before the owner's invalidateKeysetHash the inbox took a vote for invented data from the batch poster 0xa341190e; after it, NoSuchKeyset. Data in calldata still landed, and a withdrawal under a root written into the Outbox for the test still paid.
- The guards: a forger also needs the batch poster's key, a plain ECDSA account. The owner's call must come before an attack: a vote already accepted stays in the chain's history.
- The fallback step: the operator then has its poster send data in calldata, its own configuration. Withdrawals wait for the next such batch; nothing is stranded for good. How its node software does this was not tested.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment and checks written; the vote checked with the BLS precompiles and a forged batch simulated.
- 2026-12-26: MEDIUM to LOW (the owner's census session, 2026-12-26): one operator's setting, invalidateKeysetHash, ends the committee path and strands nothing for good.
