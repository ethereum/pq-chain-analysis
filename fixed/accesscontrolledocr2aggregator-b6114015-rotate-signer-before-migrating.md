---
id: accesscontrolledocr2aggregator-b6114015-rotate-signer-before-migrating
format: 2
title: Price feed oracle signer keys must be replaced before they take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer key's account takes real code; the live owner Safe can replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb611401574061947abac7d2406711f115be22a6e'
  name: AccessControlledOCR2Aggregator
  project:
  code: verified
  code_url: https://etherscan.io/address/0xb611401574061947abac7d2406711f115be22a6e#code
  copies: 382
  family: 094a5af90fa2fcbca2ead3fb7d8a74ac
  upgradeable: 'no'
  admin: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 148
impact: liveness
action: Replace an oracle's signer key with setConfig from the owner Safe before that key's account takes real code.
evidence_level: source
checks:
- id: src-transmitter
  source: '0xb611401574061947abac7d2406711f115be22a6e'
  file: src/OCR2Aggregator.sol
  line: 659
  has: require(s_transmitters[msg.sender].active, "unauthorized transmitter");
  says: only a registered transmitter can send a report
  for:
  - what
- id: src-count
  source: '0xb611401574061947abac7d2406711f115be22a6e'
  file: src/OCR2Aggregator.sol
  line: 665
  has: require(rs.length == hotVars.f + 1, "wrong number of signatures");
  says: a report carries exactly f+1 signatures
  for:
  - evidence-1
  - what
- id: src-ecdsa
  source: '0xb611401574061947abac7d2406711f115be22a6e'
  file: src/OCR2Aggregator.sol
  lines:
  - 677
  - 679
  has: address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);
  says: each signature is recovered with ecrecover and must map to an active signer
  for:
  - evidence-1
  - what
- id: src-active
  source: '0xb611401574061947abac7d2406711f115be22a6e'
  file: src/OCR2Aggregator.sol
  line: 679
  has: require(signer.active, "signature error");
  says: a recovery that is not an active signer, such as zero, reverts the whole report
  for:
  - evidence-1
  - justification
  - what
- id: src-dup
  source: '0xb611401574061947abac7d2406711f115be22a6e'
  file: src/OCR2Aggregator.sol
  line: 686
  has: '"duplicate signer"'
  says: the signers must be distinct
  for:
  - evidence-1
  - what
- id: src-setconfig
  source: '0xb611401574061947abac7d2406711f115be22a6e'
  file: src/OCR2Aggregator.sol
  lines:
  - 204
  - 215
  has: onlyOwner()
  says: setConfig is owner-only
  for:
  - action
  - evidence-2
- id: src-setsigners
  source: '0xb611401574061947abac7d2406711f115be22a6e'
  file: src/OCR2Aggregator.sol
  lines:
  - 234
  - 252
  has: s_signers[args.signers[i]] = Signer({
  says: setConfig deletes the old signers and installs a new list
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xb611401574061947abac7d2406711f115be22a6e'
  fn: owner()(address)
  args: []
  is: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  says: the owner is the Safe 0x21f7...73ca
  for:
  - action
  - evidence-2
- id: safe-threshold
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: getThreshold()(uint256)
  args: []
  is: '4'
  says: the Safe needs 4 owner signatures
  for:
  - notes
- id: safe-nonce
  call: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  fn: nonce()(uint256)
  args: []
  is: '2252'
  says: the Safe has executed 2,252 transactions, a live owner
  for:
  - evidence-2
  - justification
- id: set-owner
  call: '0xb611401574061947abac7d2406711f115be22a6e'
  data: '0xe3d0e71200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000340000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000005c000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000620000000000000000000000000000000000000000000000000000000000000001300000000000000000000000088e66a3d292d4b7b4913a28333658a9f437729910000000000000000000000006755f3df25f4c1a6c3e768e286eabc3413499d1b000000000000000000000000f4b2220effc3955b627e52389673418324f5d1ca000000000000000000000000e808269b80f9ab230d95e088e6d6d9ca7f59c811000000000000000000000000c9e37628e76f02f84091d8e5a8db1053c6cac1cb0000000000000000000000007714a555e35fc3af77e272835e0c31b1afef8813000000000000000000000000f18939ede35203f5361ff19c2ba65b5aefc985c200000000000000000000000005fd2a0ce04700375e475a12d2708f1632992d32000000000000000000000000207dcc7519600f6459227168abe8e102cb99eb3e000000000000000000000000fc78e810375ec72e9d3d194f3acab896c793761100000000000000000000000037939aaa3e06f59c68c4002e98972b55ce9313ff000000000000000000000000845e553567c9f2221a238605db7c044c672455e400000000000000000000000011111111111111111111111111111111111111110000000000000000000000009630a8fea21c69de3790fde207c4465e67966f2c000000000000000000000000d953b28486a4cd2668dbafddbc4a3806a1b6ae4500000000000000000000000052b6d55a50118914bf8b7dbe0225258f92c89c0b000000000000000000000000fc81fe4fbf6b4db2589131d0d22c127f90ebadc000000000000000000000000048b59195a00b4e2870a649945c8b526fffecff0c00000000000000000000000084456a715540d627dbc588b73f33b1246cfcfd7c0000000000000000000000000000000000000000000000000000000000000013000000000000000000000000990cfbbdc5aeb794b657b4309017f84479e8eb7d0000000000000000000000005c026b7107f1f92a9768cf64f8b2a22252b0788d000000000000000000000000f38326579519377178725a741c35999e8051e90700000000000000000000000087b331d3bb9cf70dd85c3dc606b684a0bd61c772000000000000000000000000585b3e95eedd03af221f724557d03384864da3ca00000000000000000000000035a06994a99b335b700bb3c875408489a9f8bbef000000000000000000000000e9dcbacc91db0e37562a8455c80d0734d7cf3bd10000000000000000000000007b740d24396b09f992b655a590139d7fbb5c73c800000000000000000000000030b18f1c425123314c82b0236d7a34943375538600000000000000000000000065a43936d7e1295cca6f30f6a0b25fe49cab32c800000000000000000000000097360a89b5adb7d82dbde6c66a49de8a48d550e6000000000000000000000000e9e4d87b0e7f97dd622439c26605b3b038c276c40000000000000000000000001d5804ae896c64ecc88e15379061ce6230f118950000000000000000000000004cb67cfee180b6b73b70c7b3fc162e5fcf6532f1000000000000000000000000db0f470c2e87a645b1d7f8900b9a8f5ade9af259000000000000000000000000e62efa5462961055757c63931a15601545e4d273000000000000000000000000ba4555a80e47477bbf23b721563d38b10eb65dfa000000000000000000000000522bb49be4fb6e3cec18df911c2a66457e6fc3e20000000000000000000000001d36a4c2ab15ccd29b312991176d85622299cc110000000000000000000000000000000000000000000000000000000000000031010000000000000000000000000000000000000000000000010000ffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca'
  is: 0x
  says: the owner can install a signer list with one key replaced
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0xb611401574061947abac7d2406711f115be22a6e'
  data: '0xe3d0e71200000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000340000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000005c000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000620000000000000000000000000000000000000000000000000000000000000001300000000000000000000000088e66a3d292d4b7b4913a28333658a9f437729910000000000000000000000006755f3df25f4c1a6c3e768e286eabc3413499d1b000000000000000000000000f4b2220effc3955b627e52389673418324f5d1ca000000000000000000000000e808269b80f9ab230d95e088e6d6d9ca7f59c811000000000000000000000000c9e37628e76f02f84091d8e5a8db1053c6cac1cb0000000000000000000000007714a555e35fc3af77e272835e0c31b1afef8813000000000000000000000000f18939ede35203f5361ff19c2ba65b5aefc985c200000000000000000000000005fd2a0ce04700375e475a12d2708f1632992d32000000000000000000000000207dcc7519600f6459227168abe8e102cb99eb3e000000000000000000000000fc78e810375ec72e9d3d194f3acab896c793761100000000000000000000000037939aaa3e06f59c68c4002e98972b55ce9313ff000000000000000000000000845e553567c9f2221a238605db7c044c672455e400000000000000000000000011111111111111111111111111111111111111110000000000000000000000009630a8fea21c69de3790fde207c4465e67966f2c000000000000000000000000d953b28486a4cd2668dbafddbc4a3806a1b6ae4500000000000000000000000052b6d55a50118914bf8b7dbe0225258f92c89c0b000000000000000000000000fc81fe4fbf6b4db2589131d0d22c127f90ebadc000000000000000000000000048b59195a00b4e2870a649945c8b526fffecff0c00000000000000000000000084456a715540d627dbc588b73f33b1246cfcfd7c0000000000000000000000000000000000000000000000000000000000000013000000000000000000000000990cfbbdc5aeb794b657b4309017f84479e8eb7d0000000000000000000000005c026b7107f1f92a9768cf64f8b2a22252b0788d000000000000000000000000f38326579519377178725a741c35999e8051e90700000000000000000000000087b331d3bb9cf70dd85c3dc606b684a0bd61c772000000000000000000000000585b3e95eedd03af221f724557d03384864da3ca00000000000000000000000035a06994a99b335b700bb3c875408489a9f8bbef000000000000000000000000e9dcbacc91db0e37562a8455c80d0734d7cf3bd10000000000000000000000007b740d24396b09f992b655a590139d7fbb5c73c800000000000000000000000030b18f1c425123314c82b0236d7a34943375538600000000000000000000000065a43936d7e1295cca6f30f6a0b25fe49cab32c800000000000000000000000097360a89b5adb7d82dbde6c66a49de8a48d550e6000000000000000000000000e9e4d87b0e7f97dd622439c26605b3b038c276c40000000000000000000000001d5804ae896c64ecc88e15379061ce6230f118950000000000000000000000004cb67cfee180b6b73b70c7b3fc162e5fcf6532f1000000000000000000000000db0f470c2e87a645b1d7f8900b9a8f5ade9af259000000000000000000000000e62efa5462961055757c63931a15601545e4d273000000000000000000000000ba4555a80e47477bbf23b721563d38b10eb65dfa000000000000000000000000522bb49be4fb6e3cec18df911c2a66457e6fc3e20000000000000000000000001d36a4c2ab15ccd29b312991176d85622299cc110000000000000000000000000000000000000000000000000000000000000031010000000000000000000000000000000000000000000000010000ffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: Only callable by owner
  says: no other address can
  for:
  - action
- id: hotvars
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000001d220000e4fd0206'
  says: the low byte of the hot variables is f = 6, so a report needs 7 signatures
  for:
  - evidence-1
  - what
- id: list-len
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000013'
  says: 19 signers are set
  for:
  - evidence-2
  - what
- id: signer-active
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x064e326df961d0abb19fa5a3e7372c0f3ec919ca9477fb51022cadf04f178ff8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000c01'
  says: signer 0xc83f...fbc9 is active at index 12
  for:
  - evidence-3
- id: desc
  call: '0xb611401574061947abac7d2406711f115be22a6e'
  fn: description()(string)
  args: []
  is: USDP / USD
  says: the feed is USDP / USD
  for:
  - what
- id: proxy
  call: '0x09023c0da49aaf8fc3fa3adf34c6a7016d38d5e3'
  fn: aggregator()(address)
  args: []
  is: '0xb611401574061947abac7d2406711f115be22a6e'
  says: the USDP / USD proxy reads its answers from this aggregator
  for:
  - what
- id: latest
  call: '0xb611401574061947abac7d2406711f115be22a6e'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  args: []
  is:
  - '7458'
  - '99685132'
  - '1794896305'
  - '1794896327'
  - '7458'
  says: the latest answer was written on 2026-11-17
  for:
  - evidence-3
- id: tx-transmit
  tx: '0x074a9026dbaabf380d2a515de3adf4dc893e2387f4b2fb022df62661f14bc1f3'
  to: '0x97360a89b5adb7d82dbde6c66a49de8a48d550e6'
  ok: true
  says: a node's transmitter forwarded a report to this aggregator, which recovered signer 0xc83f...fbc9
  for:
  - evidence-3
- id: sl-0
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19b'
  is: '0x00000000000000000000000088e66a3d292d4b7b4913a28333658a9f43772991'
  says: signer 0 is 0x88e6...2991
  for:
  - evidence-2
- id: nc-0
  code: '0x88e66a3d292d4b7b4913a28333658a9f43772991'
  is: empty
  says: signer 0x88e6...2991 has no code
  for:
  - evidence-2
- id: sl-1
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19c'
  is: '0x0000000000000000000000006755f3df25f4c1a6c3e768e286eabc3413499d1b'
  says: signer 1 is 0x6755...9d1b
  for:
  - evidence-2
- id: nc-1
  code: '0x6755f3df25f4c1a6c3e768e286eabc3413499d1b'
  is: empty
  says: signer 0x6755...9d1b has no code
  for:
  - evidence-2
- id: sl-2
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19d'
  is: '0x000000000000000000000000f4b2220effc3955b627e52389673418324f5d1ca'
  says: signer 2 is 0xf4b2...d1ca
  for:
  - evidence-2
- id: nc-2
  code: '0xf4b2220effc3955b627e52389673418324f5d1ca'
  is: empty
  says: signer 0xf4b2...d1ca has no code
  for:
  - evidence-2
- id: sl-3
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19e'
  is: '0x000000000000000000000000e808269b80f9ab230d95e088e6d6d9ca7f59c811'
  says: signer 3 is 0xe808...c811
  for:
  - evidence-2
- id: nc-3
  code: '0xe808269b80f9ab230d95e088e6d6d9ca7f59c811'
  is: empty
  says: signer 0xe808...c811 has no code
  for:
  - evidence-2
- id: sl-4
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd19f'
  is: '0x000000000000000000000000c9e37628e76f02f84091d8e5a8db1053c6cac1cb'
  says: signer 4 is 0xc9e3...c1cb
  for:
  - evidence-2
- id: nc-4
  code: '0xc9e37628e76f02f84091d8e5a8db1053c6cac1cb'
  is: empty
  says: signer 0xc9e3...c1cb has no code
  for:
  - evidence-2
- id: sl-5
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a0'
  is: '0x0000000000000000000000007714a555e35fc3af77e272835e0c31b1afef8813'
  says: signer 5 is 0x7714...8813
  for:
  - evidence-2
- id: nc-5
  code: '0x7714a555e35fc3af77e272835e0c31b1afef8813'
  is: empty
  says: signer 0x7714...8813 has no code
  for:
  - evidence-2
- id: sl-6
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a1'
  is: '0x000000000000000000000000f18939ede35203f5361ff19c2ba65b5aefc985c2'
  says: signer 6 is 0xf189...85c2
  for:
  - evidence-2
- id: nc-6
  code: '0xf18939ede35203f5361ff19c2ba65b5aefc985c2'
  is: empty
  says: signer 0xf189...85c2 has no code
  for:
  - evidence-2
- id: sl-7
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a2'
  is: '0x00000000000000000000000005fd2a0ce04700375e475a12d2708f1632992d32'
  says: signer 7 is 0x05fd...2d32
  for:
  - evidence-2
- id: nc-7
  code: '0x05fd2a0ce04700375e475a12d2708f1632992d32'
  is: empty
  says: signer 0x05fd...2d32 has no code
  for:
  - evidence-2
- id: sl-8
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a3'
  is: '0x000000000000000000000000207dcc7519600f6459227168abe8e102cb99eb3e'
  says: signer 8 is 0x207d...eb3e
  for:
  - evidence-2
- id: nc-8
  code: '0x207dcc7519600f6459227168abe8e102cb99eb3e'
  is: empty
  says: signer 0x207d...eb3e has no code
  for:
  - evidence-2
- id: sl-9
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a4'
  is: '0x000000000000000000000000fc78e810375ec72e9d3d194f3acab896c7937611'
  says: signer 9 is 0xfc78...7611
  for:
  - evidence-2
- id: nc-9
  code: '0xfc78e810375ec72e9d3d194f3acab896c7937611'
  is: empty
  says: signer 0xfc78...7611 has no code
  for:
  - evidence-2
- id: sl-10
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a5'
  is: '0x00000000000000000000000037939aaa3e06f59c68c4002e98972b55ce9313ff'
  says: signer 10 is 0x3793...13ff
  for:
  - evidence-2
- id: nc-10
  code: '0x37939aaa3e06f59c68c4002e98972b55ce9313ff'
  is: empty
  says: signer 0x3793...13ff has no code
  for:
  - evidence-2
- id: sl-11
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a6'
  is: '0x000000000000000000000000845e553567c9f2221a238605db7c044c672455e4'
  says: signer 11 is 0x845e...55e4
  for:
  - evidence-2
- id: nc-11
  code: '0x845e553567c9f2221a238605db7c044c672455e4'
  is: empty
  says: signer 0x845e...55e4 has no code
  for:
  - evidence-2
- id: sl-12
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a7'
  is: '0x000000000000000000000000c83ffb4282e3c4deef834a10b82800e7b484fbc9'
  says: signer 12 is 0xc83f...fbc9
  for:
  - evidence-2
- id: nc-12
  code: '0xc83ffb4282e3c4deef834a10b82800e7b484fbc9'
  is: empty
  says: signer 0xc83f...fbc9 has no code
  for:
  - evidence-2
- id: sl-13
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a8'
  is: '0x0000000000000000000000009630a8fea21c69de3790fde207c4465e67966f2c'
  says: signer 13 is 0x9630...6f2c
  for:
  - evidence-2
- id: nc-13
  code: '0x9630a8fea21c69de3790fde207c4465e67966f2c'
  is: empty
  says: signer 0x9630...6f2c has no code
  for:
  - evidence-2
- id: sl-14
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1a9'
  is: '0x000000000000000000000000d953b28486a4cd2668dbafddbc4a3806a1b6ae45'
  says: signer 14 is 0xd953...ae45
  for:
  - evidence-2
- id: nc-14
  code: '0xd953b28486a4cd2668dbafddbc4a3806a1b6ae45'
  is: empty
  says: signer 0xd953...ae45 has no code
  for:
  - evidence-2
- id: sl-15
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1aa'
  is: '0x00000000000000000000000052b6d55a50118914bf8b7dbe0225258f92c89c0b'
  says: signer 15 is 0x52b6...9c0b
  for:
  - evidence-2
- id: nc-15
  code: '0x52b6d55a50118914bf8b7dbe0225258f92c89c0b'
  is: empty
  says: signer 0x52b6...9c0b has no code
  for:
  - evidence-2
- id: sl-16
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1ab'
  is: '0x000000000000000000000000fc81fe4fbf6b4db2589131d0d22c127f90ebadc0'
  says: signer 16 is 0xfc81...adc0
  for:
  - evidence-2
- id: nc-16
  code: '0xfc81fe4fbf6b4db2589131d0d22c127f90ebadc0'
  is: empty
  says: signer 0xfc81...adc0 has no code
  for:
  - evidence-2
- id: sl-17
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1ac'
  is: '0x00000000000000000000000048b59195a00b4e2870a649945c8b526fffecff0c'
  says: signer 17 is 0x48b5...ff0c
  for:
  - evidence-2
- id: nc-17
  code: '0x48b59195a00b4e2870a649945c8b526fffecff0c'
  is: empty
  says: signer 0x48b5...ff0c has no code
  for:
  - evidence-2
- id: sl-18
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x8a35acfbc15ff81a39ae7d344fd709f28e8600b4aa8c65c6b64bfe7fe36bd1ad'
  is: '0x00000000000000000000000084456a715540d627dbc588b73f33b1246cfcfd7c'
  says: signer 18 is 0x8445...fd7c
  for:
  - evidence-2
- id: nc-18
  code: '0x84456a715540d627dbc588b73f33b1246cfcfd7c'
  is: empty
  says: signer 0x8445...fd7c has no code
  for:
  - evidence-2
- id: zero-inactive
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0x3617319a054d772f909f7c479a2cebe5066e836a939412e32403c99029b92eff'
  is: '0x0'
  says: the zero address, what a recovery returns for an account with real code, is not a signer
  for:
  - what
- id: transmitter-active
  storage: '0xb611401574061947abac7d2406711f115be22a6e'
  slot: '0xe3ddbcb5818c21ff5b268fe289a37b44c0cd3a390dce3a27122a620ef9868301'
  is: '0x0000000000000000000000000000000000000000000000000000000000000a01'
  says: forwarder 0x9736...50e6 is an active transmitter at index 10
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b6114015, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chainlink OCR2 aggregator for USDP/USD (382 addresses): transmit needs f+1 = 7 ECDSA signatures
    from 19 stored oracle signers (no ERC-1271); no owner path writes an answer, so not the automation ruling; the
    owner Safe can replace a key with setConfig; the feed still updates. Holds nothing (whose unset). LOW -> INFORMATIONAL
    PQ-17, liveness. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; the team field is empty, as no verified line or call names one"
  claims: "082ab1aa65079900b6a3e8f506a990ada38681e7081d138a10ea2f8595c5f964"
related: []
---

## What happens

This aggregator writes the USDP / USD price only when a report carries 7 signatures from its 19 stored oracle signer keys. A signer whose account takes real code no longer counts: reports with its signature revert until the owner replaces it; an EIP-7702 delegation still works.

## Evidence

- [transmit](https://etherscan.io/address/0xb611401574061947abac7d2406711f115be22a6e#code) recovers each of f+1 signatures with ecrecover and reverts unless each is a distinct active signer; f is 6.
- [setConfig](https://etherscan.io/address/0xb611401574061947abac7d2406711f115be22a6e#code) lets the owner, a Safe with 2,252 transactions, install a new signer list; none of the 19 signers has code.
- [A real report](https://etherscan.io/tx/0x074a9026dbaabf380d2a515de3adf4dc893e2387f4b2fb022df62661f14bc1f3) went through a registered transmitter; the feed's latest answer is from 2026-11-17.

## Reviewer notes

### Mechanism

transmit (OCR2Aggregator.sol lines 633-700) requires an active transmitter (659), the current config digest, and exactly f+1 signatures (665). Each is recovered with ecrecover (677) and looked up in s_signers; an inactive result, including the zero address a recovery returns once the signer's account has real code, reverts 'signature error' (679), and the bitmask check rejects duplicates (686). f is 6 (slot 11 low byte), so 7 of the 19 signers (s_signersList, slot 4) sign each report. setConfig (204-300, onlyOwner) deletes the old signers and transmitters and installs new lists; an eth_call from the owner Safe 0x21f7...73ca with signer 12 replaced by 0x1111...1111 succeeds, and the same call from another address reverts. Transmitters are forwarder contracts: the cited transaction is a node's call to forwarder 0x9736...50e6, forward(this aggregator, transmit(...)); the study's trace recovered signer 0xc83f...fbc9 in it. The USDP / USD proxy 0x0902...d5e3 returns this address from aggregator().

### Checks

- Header facts: this address alone, at block 26,438,999; 382 addresses run this code.
- Ruled out: An ERC-1271 route: transmit calls ecrecover directly and looks the result up; there is none.
- Ruled out: Operator automation: no owner function writes an answer; only transmit with the signers' signatures does, so the signer keys are not an automation of an act the owner can do directly.
- Ruled out: A signature another party relies on later (rated): a report is checked once, when it is sent; the signers sign each new round again.
- Ruled out: Feed stops for one key: 18 other signers remain and 7 are needed; reports that include a migrated signer's signature revert, wasting the transmitter's gas.
- Ruled out: A gas fault: Solidity ecrecover is given no fixed gas amount; the family's replay 0xa99c8ffb...3f succeeds under EIP-8151; replay 0x3823d872...5d (another copy) fails only with code at the signer.
- Ruled out: Holdings: this address holds nothing priced; the 382-address family is one card per feed in use.
- Ruled out: Signer keys: all 19 have no code and nonce 0, keys that sign off chain and never send transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: project chainlink emptied: the verified source only mentions Chainlink in a comment; no import path, copyright, SPDX or author line names who wrote it.
