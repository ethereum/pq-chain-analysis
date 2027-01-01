---
id: contract-dfdbe980-retired-ccip-pool
format: 2
title: CCIP no longer uses this FUSDLP pool, which forged signatures would open
status: confirmed
severity: LOW
justification: 'Shut: CCIP''s registry names another pool. Only the token''s administrator there can name this one again.'
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0xdfdbe980807a71a31e83ecb1621da12a3f513895'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xdfdbe980807a71a31e83ecb1621da12a3f513895#code
  proxy_of: null
  copies: 2
  family: '0x79635d0408337a0624ef51ae731afcbd8425a429ce3181432a34683e6656c2f2'
  upgradeable: 'no'
  admin: '0x914d7fec6aac8cd542e72bca78b30650d45643d7'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Never name this pool in CCIP's registry again, and take away any right it has to mint FUSDLP.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LOW fits: registry names another pool (checked), no chain is set on this one (no-chain), and the token's administrator, a plain key (code empty), alone can rename it (run ok, stranger refused)."
  claims: "2abe63013857e427d080062e60c75aae32e5a632129f7d9d32357b7671e6d794"
related:
- fusdlplockreleasetokenpool-b5a00cda-ccip-commit-signers
checks:
- id: token
  call: '0xdfdbe980807a71a31e83ecb1621da12a3f513895'
  fn: getToken()(address)
  is: '0x3fea1cb36d2c5523c062d0e060eac253608b4daf'
  says: the pool's token
  for:
  - what
  - notes
- id: token-symbol
  call: '0x3fea1cb36d2c5523c062d0e060eac253608b4daf'
  fn: symbol()(string)
  is: FUSDLP
  says: that token calls itself FUSDLP
  for:
  - what
  - notes
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x3fea1cb36d2c5523c062d0e060eac253608b4daf'
  is: '0xb5a00cdabd39b843ebdf3f64b3a2529c0e1067d1'
  says: CCIP's token registry names another pool for it, 0xb5a00cda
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
- id: no-chain
  call: '0xdfdbe980807a71a31e83ecb1621da12a3f513895'
  fn: getSupportedChains()(uint64[])
  is: []
  says: the pool has no chain set up
  for:
  - what
  - justification
  - notes
- id: chains-in-use
  call: '0xb5a00cdabd39b843ebdf3f64b3a2529c0e1067d1'
  fn: getSupportedChains()(uint64[])
  is:
  - 1673871237479749969
  - 6433500567565415381
  - 8481857512324358265
  - 124615329519749607
  says: the pool in use serves 4 chains
  for:
  - notes
  - justification
  - evidence-3
- id: registry-admin
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getTokenConfig(address)(address,address,address)
  args:
  - '0x3fea1cb36d2c5523c062d0e060eac253608b4daf'
  is:
  - '0xc61f22aa3a6469f4f90994421f4570459217c215'
  - '0x0000000000000000000000000000000000000000'
  - '0xb5a00cdabd39b843ebdf3f64b3a2529c0e1067d1'
  says: the token's administrator in the registry comes first
  for:
  - justification
  - action
  - notes
- id: rename
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  data: '0x4e847fc70000000000000000000000003fea1cb36d2c5523c062d0e060eac253608b4daf000000000000000000000000dfdbe980807a71a31e83ecb1621da12a3f513895'
  from: '0xc61f22aa3a6469f4f90994421f4570459217c215'
  is: 0x
  says: that administrator can name this pool again
  for:
  - justification
  - action
  - notes
- id: rename-stranger
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  data: '0x4e847fc70000000000000000000000003fea1cb36d2c5523c062d0e060eac253608b4daf000000000000000000000000dfdbe980807a71a31e83ecb1621da12a3f513895'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0xed5d85b5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000003fea1cb36d2c5523c062d0e060eac253608b4daf'
  says: anyone else is refused
  for:
  - justification
  - notes
- id: owner
  call: '0xdfdbe980807a71a31e83ecb1621da12a3f513895'
  fn: owner()(address)
  is: '0x914d7fec6aac8cd542e72bca78b30650d45643d7'
  says: the pool's owner
  for:
  - notes
  - admin
- id: admin-plain
  code: '0xc61f22aa3a6469f4f90994421f4570459217c215'
  is: empty
  says: that account is a plain key
  for:
  - notes
  - action
---

## What happens

This pool was made to mint FUSDLP when CCIP delivers a message, and six forged signer keys are enough to fake one. No chain is set up on it, and CCIP uses another pool, so no message reaches it. The token's administrator could name it again.

## Evidence

- [CCIP's registry](https://etherscan.io/address/0xb22764f98dd05c789929716d677382df22c05cb6#readContract) names [another pool](https://etherscan.io/address/0xb5a00cdabd39b843ebdf3f64b3a2529c0e1067d1) for FUSDLP, and [an off-ramp](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) pays only through the pool it names.
- [The off-ramp](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code) accepts messages on ECDSA signatures from 6 of 16 signers, which a quantum attacker can forge.
- [The pool in use](https://etherscan.io/address/0xb5a00cdabd39b843ebdf3f64b3a2529c0e1067d1) serves every chain that this one served.

## Reviewer notes

### Mechanism

The off-ramp turns a message into a call of releaseOrMint on the pool that the registry names for the token. This pool isn't named any more, and no chain is set up on it any more. None of the oldest off-ramps, which keep a list of their own, names it. To open it again, the registry must name it, a chain must be set up on it.

### Checks

- eth_getCode at block 26,740,000: 15,619 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x914d7fec6aac8cd542e72bca78b30650d45643d7
- Sourcify and Etherscan (a Similar Match only) for 0xdfdbe980807a71a31e83ecb1621da12a3f513895: not verified; Etherscan shows only a Similar Match of 0x578b5ab9a75cb37cc0f25108417cfd489b5b16e1, a lead
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated LOW by the closed-path rule (#5908; the census, 2026-12-30): the registry shuts it, only the token's administrator can name it again, and the pool in use serves its chains, so nobody is stranded.
- Who can name it again: a plain key, 0xc61f22aa3a6469f4f90994421f4570459217c215.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant pool (#209), after the census asked for a card per closed bridge.
