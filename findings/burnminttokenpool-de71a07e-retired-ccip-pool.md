---
id: burnminttokenpool-de71a07e-retired-ccip-pool
format: 2
title: CCIP no longer uses this uniBTC pool, which forged signatures would open
status: confirmed
severity: MEDIUM
justification: Shut today, but its users on 6 chains have no pool in its place, so it's rated as if it were open.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0xde71a07e0619eeadd7e6a3aecf4e57e5d5e86f12'
  name: BurnMintTokenPool
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xde71a07e0619eeadd7e6a3aecf4e57e5d5e86f12#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Serve the chains left behind from the pool in use, never name this one again, and take away its right to mint uniBTC.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: the registry names another pool and the token refuses this one, but six chains it served have no pool in its place (condition 3). Setter: the registry admin Safe, 3 of 5."
  claims: "40c6a48c0ef322e9dd4c10375ab2eadef8f03a2300c2eb58d8377d2d739f9f01"
related:
- burnminttokenpool-1689c22e-ccip-commit-signers
checks:
- id: token
  call: '0xde71a07e0619eeadd7e6a3aecf4e57e5d5e86f12'
  fn: getToken()(address)
  is: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  says: the pool's token
  for:
  - what
  - notes
- id: token-symbol
  call: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  fn: symbol()(string)
  is: uniBTC
  says: that token calls itself uniBTC
  for:
  - what
  - notes
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  is: '0x1689c22ed5435e49071cfc208d1ac6f2a2274490'
  says: CCIP's token registry names another pool for it, 0x1689c22e
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: asks-registry
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/offRamp/OffRamp.sol
  line: 671
  has: address localPoolAddress = ITokenAdminRegistry(i_tokenAdminRegistry).getPool(localToken);
  says: an off-ramp pays through the pool that the registry names, and no other
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: recover
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 318
  has: address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: that off-ramp recovers each commit signature with ECDSA
  for:
  - what
  - evidence-2
  - notes
- id: quorum
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 288
  has: if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();
  says: a report carries exactly F+1 signatures; the next read gives F = 5
  for:
  - what
  - evidence-2
  - notes
- id: config
  call: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  data: '0xc673e5840000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000a4629e22851b5fc99f512c204ca08926586e4596b20309d2044cc6caab70b00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008c8167acfa0dc624e88054f5f4f92853ff0300cb000000000000000000000000d33e2ea7f20e734617db6261105fb392dfe5e3ef0000000000000000000000008c027d245d800f9887adb0a0bf23fb0816fc3d83000000000000000000000000376038c76d067eae5cefa1042dd7fd382f9ebc61000000000000000000000000d7956c40e387ea45a0b28df568353436e869b4a7000000000000000000000000c3cfa4ff2a4b4fe39cf7ffdcdd44584ce57d244b0000000000000000000000000fab8d0907d1349bb9e21af4c42bdfb52ca03ce00000000000000000000000002d2251fac6871df405450337e327683822bafc5200000000000000000000000021e0fd5bc82a8760abfb9faa3ceedc5e7a77b6bf0000000000000000000000007502128af7a58e9906696ea6b60434f75d0026e00000000000000000000000000de127a00242d8b7b477df58656ffbb12783546800000000000000000000000064ef6a50875b1d9824e8e51ec1cad93c559e8e260000000000000000000000001e78d24845a94dd27cc2c746fc920a3958eca29f0000000000000000000000006ec3b0c8604043f78f8fc425a5ca47fcf4b3404d000000000000000000000000a761c71063cbdd6bce3d83b6da19bbac10aa23f7000000000000000000000000c4940a913488e924820a66dabcd0cf33830b8c1d0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ccad6836e9e3c05f737573c4a4ca8b311a684df2000000000000000000000000be004180112433deb2f9ccb3ed17920bd13ca2ba000000000000000000000000802d353c5d8b1865f73f6669e48e7c4b752853eb000000000000000000000000ceeb4c3b08a10b4ee3dbb83996c14454d425e37f00000000000000000000000019d5d543878ce0163874faf3b5a8f8aa12bea03e00000000000000000000000069a0720c66a1f9c8893b9982ba1578ddf6137546000000000000000000000000564a5b77edc6e66b32f108b9b8df63a4e6b7ab440000000000000000000000006b0f53dadc2ce610b963788f8014ffed1b818fb4000000000000000000000000796dbe6593e339d76ad5d59ad5845951560718490000000000000000000000006d955d32713abaa10c34f27d9f5608bb737119840000000000000000000000000ee05ab47c2d68dbc821d205d876955b2289d9fb0000000000000000000000007ca4321170ede03dacf21cd2d57945226c93839a0000000000000000000000002ed0c5eedc30985feecbaa446fbc80e34742d217000000000000000000000000b0a0a0d9f00813c5e1ccd5f677263c0bc156093f00000000000000000000000066ed924143d3a20382cd70bf73813070fffe7d8c0000000000000000000000001374fe931e49b15e397a15244eb2d3dc86219bd1'
  says: 'the commit plugin: F = 5, 16 signers, 16 accounts that may send reports'
  for:
  - what
  - evidence-2
  - notes
- id: refused
  call: '0xde71a07e0619eeadd7e6a3aecf4e57e5d5e86f12'
  data: '0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee933505680000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000030b4481a6e51216db57fc9439ec23b3aba5e045000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x408428bca0e24a25ac8baac1b70f64af257717c3'
  reverts_with: '0x08c379a0'
  says: a call by an off-ramp of today is refused as well
  for:
  - what
  - notes
- id: chains-in-use
  call: '0x1689c22ed5435e49071cfc208d1ac6f2a2274490'
  fn: getSupportedChains()(uint64[])
  is:
  - 4949039107694359620
  - 11344663589394136015
  - 15971525489660198786
  - 3734403246176062136
  - 4741433654826277614
  - 1294465214383781161
  says: the pool in use serves 6 chains
  for:
  - notes
  - justification
  - evidence-3
- id: chains-here
  call: '0xde71a07e0619eeadd7e6a3aecf4e57e5d5e86f12'
  fn: getSupportedChains()(uint64[])
  is:
  - 11344663589394136015
  - 4949039107694359620
  - 9043146809313071210
  - 1556008542357238666
  - 3734403246176062136
  - 5406759801798337480
  - 3849287863852499584
  - 7937294810946806131
  - 1673871237479749969
  - 1294465214383781161
  says: this pool still lists 10
  for:
  - notes
  - justification
  - evidence-3
- id: registry-admin
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getTokenConfig(address)(address,address,address)
  args:
  - '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  is:
  - '0xaee017052df6ac002647229d58b786e380b9721a'
  - '0x0000000000000000000000000000000000000000'
  - '0x1689c22ed5435e49071cfc208d1ac6f2a2274490'
  says: the token's administrator in the registry comes first
  for:
  - justification
  - action
  - notes
- id: rename
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  data: '0x4e847fc7000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee93350568000000000000000000000000de71a07e0619eeadd7e6a3aecf4e57e5d5e86f12'
  from: '0xaee017052df6ac002647229d58b786e380b9721a'
  is: 0x
  says: that administrator can name this pool again
  for:
  - justification
  - action
  - notes
- id: rename-stranger
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  data: '0x4e847fc7000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee93350568000000000000000000000000de71a07e0619eeadd7e6a3aecf4e57e5d5e86f12'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0xed5d85b5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  says: anyone else is refused
  for:
  - justification
  - notes
- id: owner
  call: '0xde71a07e0619eeadd7e6a3aecf4e57e5d5e86f12'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner
  for:
  - notes
  - admin
- id: admin-threshold
  call: '0xaee017052df6ac002647229d58b786e380b9721a'
  fn: getThreshold()(uint256)
  is: 3
  says: that account is a Safe; so many owners must sign
  for:
  - notes
- id: admin-owners
  call: '0xaee017052df6ac002647229d58b786e380b9721a'
  fn: getOwners()(address[])
  is:
  - '0xbed4c1c8d266e9b5841f7f0409d936e2fe58ee68'
  - '0xdd77c787f2f89c71791d6630b926701f98f2e735'
  - '0xb585db3d8142a9dfb864dcaacf33dff300bf15f8'
  - '0x9582fb0bde9cb910bc14c1f45ae9a34e7e67791c'
  - '0xed707d4458b4e7e746051034cae06c7367a09537'
  says: that Safe's owners
  for:
  - notes
---

## What happens

This pool minted uniBTC when CCIP delivered a message, and six forged signer keys are enough to fake one. CCIP now sends uniBTC through another pool, so no message reaches this one. But 6 chains it served aren't served by the new pool.

## Evidence

- [CCIP's registry](https://etherscan.io/address/0xb22764f98dd05c789929716d677382df22c05cb6#readContract) names [another pool](https://etherscan.io/address/0x1689c22ed5435e49071cfc208d1ac6f2a2274490) for uniBTC, and [an off-ramp](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) pays only through the pool it names.
- [The off-ramp](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) accepts messages on ECDSA signatures from 6 of 16 signers, which a quantum attacker can forge.
- [The pool in use](https://etherscan.io/address/0x1689c22ed5435e49071cfc208d1ac6f2a2274490) serves 6 chains; 6 that this one served are not among them.

## Reviewer notes

### Mechanism

The off-ramp turns a message into a call of releaseOrMint on the pool that the registry names for the token. This pool isn't named any more, and its own call is refused too (0x08c379a0). None of the oldest off-ramps, which keep a list of their own, names it. To open it again, the registry must name it.

### Checks

- eth_getCode at block 26,740,000: 14,732 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0xde71a07e0619eeadd7e6a3aecf4e57e5d5e86f12: verified, name BurnMintTokenPool
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated as if open (#5908; the census, 2026-12-30), because the third condition isn't shown: selectors 1556008542357238666, 1673871237479749969, 3849287863852499584, 5406759801798337480, 7937294810946806131, 9043146809313071210 have no pool in its place here.
- Who can name it again: the Safe 0xaee01705, 3 of 5 owners.
- uniBTC left on those chains, read once on their public nodes on 2026-12-30: 5.7 on BSquared, 3.3 on Mantle, 1.4 on Bitlayer, 1.4 on BOB, almost none on Sonic; Corn did not answer.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant pool (#209), after the census asked for a card per closed bridge.
