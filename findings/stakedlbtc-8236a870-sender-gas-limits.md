---
id: stakedlbtc-8236a870-sender-gas-limits
format: 2
title: LBTC proof mints sent with gas limits set before EIP-8151 can run out of gas
status: candidate
severity: LOW
justification: A real mint left at most 35,640 gas; EIP-8151 adds 3,100 to each of its 15 recoveries. The sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8236a87084f8b84306f72007f36f2618a5634494'
  name: StakedLBTC
  project: lombard-finance
  code: verified
  code_url: https://etherscan.io/address/0xe15382bc6968a50c5ff5af193d03de6be4d0270f#code
  proxy_of: '0xe15382bc6968a50c5ff5af193d03de6be4d0270f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbae061c73876952aa2c5e483b74dfa785425f879'
value:
  usd: 1305
  basis: held
activity: {}
impact: liveness
action: Re-estimate gas limits for LBTC proof mints after EIP-8151 activates; each validator signature can cost
  two recoveries.
evidence_level: source
checks:
- id: tx
  tx: '0x14f852a842ea010319cb0e734934fa1966e8efff989a1143f25ae7440f607200'
  to: '0x8236a87084f8b84306f72007f36f2618a5634494'
  ok: true
  says: 'a proof mint to LBTC from 0xab79f230 in block 26,372,686: limit 417,762, empty access list, used 382,122,
    succeeded'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0xab79f230f580367195d7712338bae98e1b8c5515'
  is: empty
  says: the mint's sender is a plain account that sets its own gas limit
  for:
  - action
  - justification
- id: implpre
  storage: '0x8236a87084f8b84306f72007f36f2618a5634494'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e15382bc6968a50c5ff5af193d03de6be4d0270f'
  at: 26372685
  says: LBTC ran the same implementation just before the mint
  for:
  - notes
- id: mint
  source: '0xe15382bc6968a50c5ff5af193d03de6be4d0270f'
  file: contracts/LBTC/StakedLBTC.sol
  lines:
  - 319
  - 328
  has: return $.assetRouter.mint(rawPayload, proof);
  says: mint(bytes,bytes) hands the payload and proof to the asset router with all remaining gas
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guards
  source: '0xe15382bc6968a50c5ff5af193d03de6be4d0270f'
  file: contracts/LBTC/StakedLBTC.sol
  lines:
  - 319
  - 322
  has: external nonReentrant whenMintBurnAllowed returns (address recipient)
  says: the proof mint has no role check; its only guards are reentrancy and the mint/burn pause
  for:
  - action
  - evidence-3
- id: mbp
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: mintBurnPaused()(bool)
  is: false
  says: mint and burn are not paused at the block
  for:
  - notes
- id: tp
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - notes
- id: router
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: getAssetRouter()(address)
  is: '0x9ece5fb1ab62d9075c4ec814b321e24d8ea021ac'
  says: LBTC's asset router at the block
  for:
  - evidence-3
  - what
- id: routerpre
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: getAssetRouter()(address)
  is: '0x9ece5fb1ab62d9075c4ec814b321e24d8ea021ac'
  at: 26372685
  says: the same asset router just before the mint
  for:
  - notes
- id: role
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x9ece5fb1ab62d9075c4ec814b321e24d8ea021ac'
  is: true
  says: the asset router holds LBTC's MINTER_ROLE
  for:
  - notes
- id: bucket
  call: '0x8236a87084f8b84306f72007f36f2618a5634494'
  fn: getMinterLimit(address)(uint256,uint256,uint256,uint256)
  args:
  - '0x9ece5fb1ab62d9075c4ec814b321e24d8ea021ac'
  is:
  - 40000000000
  - 21600
  - 0
  - 40000000000
  says: the router's mint limit is 400 LBTC per 6 hours, with all 400 available at the block
  for:
  - notes
- id: mbox
  call: '0x9ece5fb1ab62d9075c4ec814b321e24d8ea021ac'
  fn: mailbox()(address)
  is: '0x964677f337d6528d659b1892d0045b8b27183fc0'
  says: the asset router's mailbox
  for:
  - what
- id: mboxp
  call: '0x964677f337d6528d659b1892d0045b8b27183fc0'
  fn: paused()(bool)
  is: false
  says: the mailbox is not paused at the block
  for:
  - notes
- id: mcons
  call: '0x964677f337d6528d659b1892d0045b8b27183fc0'
  fn: consortium()(address)
  is: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  says: the mailbox names the Lombard Consortium as its consortium
  for:
  - what
- id: mimpl
  storage: '0x964677f337d6528d659b1892d0045b8b27183fc0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000052359563d104867a42c48cb7e688b1af22f0080'
  says: the mailbox proxy's implementation
  for:
  - notes
- id: msel
  selector: '0x052359563d104867a42c48cb7e688b1af22f0080'
  fn: checkProof(bytes32,bytes)
  says: the mailbox code calls checkProof
  for:
  - what
- id: cimpl
  storage: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ed43b662a6a69d3b2cdd651763435507e920ebe5'
  at: 26372685
  says: the Consortium proxy ran its verified implementation just before the mint
  for:
  - evidence-1
  - justification
  - what
- id: epoch
  call: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  fn: curEpoch()(uint256)
  is: 22
  at: 26372685
  says: the Consortium's epoch just before the mint was 22
  for:
  - evidence-1
  - justification
  - what
- id: vset
  call: '0xdad58dfa5c1a7a34419afdbe1f0d610efeea95e4'
  data: '0xa04e82930000000000000000000000000000000000000000000000000000000000000016'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000f44925c34508ecd28605a41970f992907e12bce600000000000000000000000068f830fb84b7d10f130561d7decf22d00d0edb1a0000000000000000000000004076832c496fbc4f2576f497ff9b697d114174d9000000000000000000000000c7b87516f0d029f70b2027e3845a55eb8fdf0058000000000000000000000000299ecf4b514e78313aa362794559e8ab1ae24f9d000000000000000000000000725c9e107bc3696dd65e43fd8247ebc590dd8dea000000000000000000000000e6dbf636a3233f065ba9fa0fe153a5ad4ce3b3b30000000000000000000000008770bedc9faeff7f08681f66108d2ed5f1f19fe0000000000000000000000000f75896276f13fd92e3f824bf49d3cf90034e777b0000000000000000000000003163dae4376e93d9caf227e4e2a56494ab16e8cd000000000000000000000000484f56e434c91a5fae0273ba697564bb038a247800000000000000000000000035cb24c2d047763876d1e9c985041e5fb606b1f90000000000000000000000003b0f3c1f61171428cba9210b31b4f169ebce649f000000000000000000000000fd2de0eb5801d343335ad89cd777b3ae1a1b96f5000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  at: 26372685
  says: epoch 22 has 14 validators of weight 1 and a threshold of 10 (getValidatorSet(22), raw answer)
  for:
  - evidence-1
  - justification
  - what
- id: check
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  lines:
  - 205
  - 229
  has: if (signer != validators[i]) {
  says: each signature is recovered with v=27 and, when that is not the validator, again with v=28
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: thr
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: contracts/consortium/Consortium.sol
  line: 239
  has: if (weight < $.validatorSet[$.epoch].weightThreshold) {
  says: the proof needs the set's weight threshold
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: tryRecover calls the ecrecover precompile
  for:
  - evidence-2
  - what
- id: ecgas
  bytecode: '0xed43b662a6a69d3b2cdd651763435507e920ebe5'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sha
  call: '0x0000000000000000000000000000000000000002'
  data: '0xe288fb4a67636e97dfe9e0a5f7c0ab17636a921dc777c6aa9d6665e810ce50d61feb6d12000000000000000000000000000000000000000000000000000000000000167b00000000000000000000000089e3e4e7a699d6f131d893aeef7ee143706ac23a0000000000000000000000009ece5fb1ab62d9075c4ec814b321e24d8ea021ac000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000064155b6b130000000000000000000000008236a87084f8b84306f72007f36f2618a5634494000000000000000000000000ab79f230f580367195d7712338bae98e1b8c551500000000000000000000000000000000000000000000000000000000000197ed00000000000000000000000000000000000000000000000000000000'
  is: 9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943
  says: the SHA-256 hash of the mint's payload, which the signatures sign
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - justification
  - what
- id: ec0v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001bf76a1a998397419ee9d570e6004198c477e8c4395e4f19e795c13f900d5720d05b9128cdd961febfcd9f36a3fbdb4162738addb9b4dedb0847dc0c1ba9fd8999'
  is: 000000000000000000000000f44925c34508ecd28605a41970f992907e12bce6
  says: the mint's signature 0 with v=27 recovers 0xf44925c34508ecd28605a41970f992907e12bce6, validator 0 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code0v27
  code: '0xf44925c34508ecd28605a41970f992907e12bce6'
  is: empty
  at: 26372685
  says: 0xf44925c34508ecd28605a41970f992907e12bce6, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec1v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001b8f81653ab109155cf26bac148594ed1688eab9ecb4276d44e33073d96c9c48030b9ed065b9b2e4ebacda4d705d550c0519bd5c6ac9ab82a279525acf0524f6b9'
  is: 00000000000000000000000085dff877eeec7cfa328181d545412280c86d6c55
  says: the mint's signature 1 with v=27 recovers 0x85dff877eeec7cfa328181d545412280c86d6c55, not validator 1, so
    v=28 is tried
  for:
  - evidence-1
  - justification
  - what
- id: code1v27
  code: '0x85dff877eeec7cfa328181d545412280c86d6c55'
  is: empty
  at: 26372685
  says: 0x85dff877eeec7cfa328181d545412280c86d6c55, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec1v28
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001c8f81653ab109155cf26bac148594ed1688eab9ecb4276d44e33073d96c9c48030b9ed065b9b2e4ebacda4d705d550c0519bd5c6ac9ab82a279525acf0524f6b9'
  is: 00000000000000000000000068f830fb84b7d10f130561d7decf22d00d0edb1a
  says: the mint's signature 1 with v=28 recovers 0x68f830fb84b7d10f130561d7decf22d00d0edb1a, validator 1 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code1v28
  code: '0x68f830fb84b7d10f130561d7decf22d00d0edb1a'
  is: empty
  at: 26372685
  says: 0x68f830fb84b7d10f130561d7decf22d00d0edb1a, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec2v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001bdaf17aab7913f6d2b70bbdfd103469703760d39963e7abb2742f7382b55091110b766331b98608a2757742da8a1cce64c97a08749642ab643f0aa3d19f189634'
  is: 000000000000000000000000db4c6bb89d2a70823b2170ad6402fc84d62e8d26
  says: the mint's signature 2 with v=27 recovers 0xdb4c6bb89d2a70823b2170ad6402fc84d62e8d26, not validator 2, so
    v=28 is tried
  for:
  - evidence-1
  - justification
  - what
- id: code2v27
  code: '0xdb4c6bb89d2a70823b2170ad6402fc84d62e8d26'
  is: empty
  at: 26372685
  says: 0xdb4c6bb89d2a70823b2170ad6402fc84d62e8d26, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec2v28
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001cdaf17aab7913f6d2b70bbdfd103469703760d39963e7abb2742f7382b55091110b766331b98608a2757742da8a1cce64c97a08749642ab643f0aa3d19f189634'
  is: 0000000000000000000000004076832c496fbc4f2576f497ff9b697d114174d9
  says: the mint's signature 2 with v=28 recovers 0x4076832c496fbc4f2576f497ff9b697d114174d9, validator 2 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code2v28
  code: '0x4076832c496fbc4f2576f497ff9b697d114174d9'
  is: empty
  at: 26372685
  says: 0x4076832c496fbc4f2576f497ff9b697d114174d9, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec3v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001b25ec1ad356db0fb24e9ba3705648aed0fb24100fded154707756c088d916c83b59e6f777e1332dd7eaf374149f14e74738481ca34ba2a5dbb88c3d74950fd317'
  is: 000000000000000000000000c7b87516f0d029f70b2027e3845a55eb8fdf0058
  says: the mint's signature 3 with v=27 recovers 0xc7b87516f0d029f70b2027e3845a55eb8fdf0058, validator 3 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code3v27
  code: '0xc7b87516f0d029f70b2027e3845a55eb8fdf0058'
  is: empty
  at: 26372685
  says: 0xc7b87516f0d029f70b2027e3845a55eb8fdf0058, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec4v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001b43ff4b61ce60920051497ee430ab885023df19971d02ab4e8dfdc5f2c3c60ddb6092273237d419e6bd90eaa3731002b3bc296e70cf24d5d826b26763aa1d5581'
  is: 0000000000000000000000008f53426fb7ff0bb435d1500061fff5e0fbaf9f33
  says: the mint's signature 4 with v=27 recovers 0x8f53426fb7ff0bb435d1500061fff5e0fbaf9f33, not validator 4, so
    v=28 is tried
  for:
  - evidence-1
  - justification
  - what
- id: code4v27
  code: '0x8f53426fb7ff0bb435d1500061fff5e0fbaf9f33'
  is: empty
  at: 26372685
  says: 0x8f53426fb7ff0bb435d1500061fff5e0fbaf9f33, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec4v28
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001c43ff4b61ce60920051497ee430ab885023df19971d02ab4e8dfdc5f2c3c60ddb6092273237d419e6bd90eaa3731002b3bc296e70cf24d5d826b26763aa1d5581'
  is: 000000000000000000000000299ecf4b514e78313aa362794559e8ab1ae24f9d
  says: the mint's signature 4 with v=28 recovers 0x299ecf4b514e78313aa362794559e8ab1ae24f9d, validator 4 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code4v28
  code: '0x299ecf4b514e78313aa362794559e8ab1ae24f9d'
  is: empty
  at: 26372685
  says: 0x299ecf4b514e78313aa362794559e8ab1ae24f9d, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec5v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001b19baf2cf52c428d266e4a2b576610b41b3adf17ac94deb9d2dfb3c8fec9fc4580a33ec7a1d184f61ea8824dbebfd0910f6b3a3594bc6c7b46c2f15ee2b257262'
  is: 000000000000000000000000725c9e107bc3696dd65e43fd8247ebc590dd8dea
  says: the mint's signature 5 with v=27 recovers 0x725c9e107bc3696dd65e43fd8247ebc590dd8dea, validator 5 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code5v27
  code: '0x725c9e107bc3696dd65e43fd8247ebc590dd8dea'
  is: empty
  at: 26372685
  says: 0x725c9e107bc3696dd65e43fd8247ebc590dd8dea, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec6v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001b3c8968e370e6e9c10b14ab7e45287a4029588317f791e8d26100363ab5d7735b725a0e41bf8906541ba7175792190d1968ab5cb6967e1bc1fdd91d391a01fe2d'
  is: 000000000000000000000000399c0096596eed50a5b604eb82832203dc94290d
  says: the mint's signature 6 with v=27 recovers 0x399c0096596eed50a5b604eb82832203dc94290d, not validator 6, so
    v=28 is tried
  for:
  - evidence-1
  - justification
  - what
- id: code6v27
  code: '0x399c0096596eed50a5b604eb82832203dc94290d'
  is: empty
  at: 26372685
  says: 0x399c0096596eed50a5b604eb82832203dc94290d, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec6v28
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001c3c8968e370e6e9c10b14ab7e45287a4029588317f791e8d26100363ab5d7735b725a0e41bf8906541ba7175792190d1968ab5cb6967e1bc1fdd91d391a01fe2d'
  is: 000000000000000000000000e6dbf636a3233f065ba9fa0fe153a5ad4ce3b3b3
  says: the mint's signature 6 with v=28 recovers 0xe6dbf636a3233f065ba9fa0fe153a5ad4ce3b3b3, validator 6 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code6v28
  code: '0xe6dbf636a3233f065ba9fa0fe153a5ad4ce3b3b3'
  is: empty
  at: 26372685
  says: 0xe6dbf636a3233f065ba9fa0fe153a5ad4ce3b3b3, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec7v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001bfb2d04e497b91e7ceb1237bc5999b27b8c7e1b6061ab1f1d98860102348dffdb3189472c5cb084beff74dd6b111f9d66b5c7b361260543d0bbde4e8c5f48338e'
  is: 000000000000000000000000d18fb94c29da14971ad13a5f327ad1de9aaca857
  says: the mint's signature 7 with v=27 recovers 0xd18fb94c29da14971ad13a5f327ad1de9aaca857, not validator 7, so
    v=28 is tried
  for:
  - evidence-1
  - justification
  - what
- id: code7v27
  code: '0xd18fb94c29da14971ad13a5f327ad1de9aaca857'
  is: empty
  at: 26372685
  says: 0xd18fb94c29da14971ad13a5f327ad1de9aaca857, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec7v28
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001cfb2d04e497b91e7ceb1237bc5999b27b8c7e1b6061ab1f1d98860102348dffdb3189472c5cb084beff74dd6b111f9d66b5c7b361260543d0bbde4e8c5f48338e'
  is: 0000000000000000000000008770bedc9faeff7f08681f66108d2ed5f1f19fe0
  says: the mint's signature 7 with v=28 recovers 0x8770bedc9faeff7f08681f66108d2ed5f1f19fe0, validator 7 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code7v28
  code: '0x8770bedc9faeff7f08681f66108d2ed5f1f19fe0'
  is: empty
  at: 26372685
  says: 0x8770bedc9faeff7f08681f66108d2ed5f1f19fe0, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec8v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001b01f86cc884aa663074586fba04ebb490d21377a82b5d44f305c90153357b1a7b1d2febfe5d6d3a545523ded6a9e658b08af3f04d16765c49835645d146a88818'
  is: 000000000000000000000000f75896276f13fd92e3f824bf49d3cf90034e777b
  says: the mint's signature 8 with v=27 recovers 0xf75896276f13fd92e3f824bf49d3cf90034e777b, validator 8 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code8v27
  code: '0xf75896276f13fd92e3f824bf49d3cf90034e777b'
  is: empty
  at: 26372685
  says: 0xf75896276f13fd92e3f824bf49d3cf90034e777b, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: ec10v27
  call: '0x0000000000000000000000000000000000000001'
  data: '0x9e0ab773af1a3fb9116e21b48e990e2ef46b5e62583911ed9f6e1950db65e943000000000000000000000000000000000000000000000000000000000000001beb46a7a1e916a49bf524160ae9e0a641cc3150be18c57e4118f770de0cf2cab655d614dc3f6e536756c51a46051e920e1005897a3d5af892b5ae86c3e7fd3e0e'
  is: 000000000000000000000000484f56e434c91a5fae0273ba697564bb038a2478
  says: the mint's signature 10 with v=27 recovers 0x484f56e434c91a5fae0273ba697564bb038a2478, validator 10 of epoch
    22
  for:
  - evidence-1
  - justification
  - what
- id: code10v27
  code: '0x484f56e434c91a5fae0273ba697564bb038a2478'
  is: empty
  at: 26372685
  says: 0x484f56e434c91a5fae0273ba697564bb038a2478, recovered by the mint, had no code before it
  for:
  - justification
  - what
- id: team
  source: '0xe15382bc6968a50c5ff5af193d03de6be4d0270f'
  file: contracts/LBTC/StakedLBTC.sol
  line: 13
  has: '@custom:security-contact security@lombard.finance'
  says: the LBTC source's security contact is at Lombard
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r57g-8236a870, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: LBTC: the open mint(bytes,bytes) passes the proof on with all gas and the Consortium recovers each
    signature with all remaining gas. Real mint 0x14f852a8 made 15 recoveries (10 validators, 5 v=28 retries; recounted
    through the ecrecover and SHA-256 precompiles) and left at most 35,640 of 417,762 gas spare, against 46,500
    more under EIP-8151, so it runs out as sent. Path live: mint and mailbox unpaused, epoch 22 unchanged, anyone
    can submit a proof. No fixed gas, no ERC-1271. LOW, PQ-18, kept; candidate (no replay of 0x14f852a8 on record;
    router and mailbox sources not in the dossier). Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint passes proof with all gas, Consortium recovers each signature with all remaining gas; 15 recoveries x 3,100 exceeds 35,640 spare; different issue from the permit card; live path"
  claims: "61e4b29ea09034daa86b364bc0110100419969a6c69f67b3ccfea90a6c34abd1"
related: []
---

## What happens

LBTC mints against a proof that the Lombard Consortium's validators sign; each signature is recovered with all remaining gas. A real mint made 15 recoveries and left at most 35,640 gas. Under EIP-8151 each costs 3,100 more, so a limit set this tight before activation runs out.

## Evidence

- A [real mint](https://etherscan.io/tx/0x14f852a842ea010319cb0e734934fa1966e8efff989a1143f25ae7440f607200) used 382,122 of its 417,762 gas and recovered ten validator signatures, five of them twice.
- The [Consortium](https://etherscan.io/address/0xed43b662a6a69d3b2cdd651763435507e920ebe5#code) tries v=27, then v=28, for each signature with all remaining gas; no gas amount is fixed in code.
- [LBTC](https://etherscan.io/address/0xe15382bc6968a50c5ff5af193d03de6be4d0270f#code) passes the payload and proof of a mint to its asset router; anyone can submit one.

## Reviewer notes

### Mechanism

mint(bytes,bytes) on LBTC (StakedLBTC.sol 319-328) has no role check, only nonReentrant and whenMintBurnAllowed, and calls assetRouter.mint with all gas. The router 0x9ece5fb1 holds MINTER_ROLE; its mailbox 0x964677f3 names the Consortium 0xdad58dfa and its code calls checkProof. _checkProof (Consortium.sol 165-242) recovers each 64-byte signature with v=27 and, if that is not the stored validator, again with v=28 (lines 205-229), by STATICCALL to address 1 with all gas. Tx 0x14f852a8 (block 26,372,686) carried 10 signatures of epoch 22's 14 validators over sha256(payload); 5 needed v=28, so it made 15 successful recoveries of 15 distinct accounts without code, none in its empty access list. It used 382,122 of 417,762 (at most 35,640 spare; refunds only lower gas used). Under EIP-8151 each cold successful recovery costs 3,100 more, 46,500 in all, so this transaction as sent runs out. State at block 26,438,999: mint and transfers unpaused, the mailbox unpaused, the router's mint bucket 400 LBTC per 6 hours with all of it available: the path is live as far as read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: LBTC calls the router with all gas and the Consortium's recovery forwards all remaining gas (bytecode); the router's and mailbox's own calls were not read from source (see Questions).
- Ruled out: a bundled signed step: the transaction is one direct proof mint; the recovered accounts had no code.
- Ruled out: the Consortium's own gas row: its code fixes no gas, and the failing transaction is sent to LBTC, whose sender sets the limit; its rotation notice and LBTC's permit notice are separate cards.
- Ruled out: a closed path: LBTC's mint/burn pause and transfer pause are off, the router holds MINTER_ROLE with its whole 400 LBTC bucket available, and the mailbox is not paused at the block.
- Ruled out: copies: the dossier lists no other address running this code.

### Questions

- No replay of 0x14f852a842ea010319cb0e734934fa1966e8efff989a1143f25ae7440f607200 is in this dossier (scan is empty; the study's replays.tsv has no line for it). The reader reports that under EIP-8151 it reverted at 391,320 of 417,762; please add its today, eip8151 and eip8151_more_gas runs. Until then, that it fails rests on 35,640 spare against 15 cold recoveries, and that more gas fixes it rests on the code forwarding all gas.
- The source of the asset router 0x9ece5fb1ab62d9075c4ec814b321e24d8ea021ac (implementation 0x8c5f13792788d07735bc33a04a696841cb2579c1) and of the mailbox 0x964677f337d6528d659b1892d0045b8b27183fc0 (implementation 0x052359563d104867a42c48cb7e688b1af22f0080) is not in the dossier: do they forward all gas to the Consortium's checkProof, and do they add guards (a route, a used-payload check) that could close the proof mint?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
