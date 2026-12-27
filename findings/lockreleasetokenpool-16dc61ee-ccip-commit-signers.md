---
id: lockreleasetokenpool-16dc61ee-ccip-commit-signers
format: 2
title: "Forged CCIP signatures release any RichKidsOf TAO (110) this pool locks"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures release any tokens it locks; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  name: "LockReleaseTokenPool"
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the pool at a router whose off-ramps check post-quantum signatures, once one exists; until then keep its limits low."
evidence_level: executed
checks:
- id: "router"
  call: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["15971525489660198786", "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"]
  is: true
  says: "the router lists off-ramp 0x26d3681d for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 318
  has: "address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);"
  says: "that off-ramp recovers each commit signature with ECDSA"
  for: [what, evidence-1, notes, justification]
- id: "quorum"
  source: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  file: "src/v0.8/ccip/ocr/MultiOCR3Base.sol"
  line: 288
  has: "if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();"
  says: "a report carries exactly F+1 signatures; the next read gives F = 5"
  for: [what, evidence-1, notes]
- id: "config"
  call: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  data: "0xc673e5840000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000a4629e22851b5fc99f512c204ca08926586e4596b20309d2044cc6caab70b00000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000008c8167acfa0dc624e88054f5f4f92853ff0300cb000000000000000000000000d33e2ea7f20e734617db6261105fb392dfe5e3ef0000000000000000000000008c027d245d800f9887adb0a0bf23fb0816fc3d83000000000000000000000000376038c76d067eae5cefa1042dd7fd382f9ebc61000000000000000000000000d7956c40e387ea45a0b28df568353436e869b4a7000000000000000000000000c3cfa4ff2a4b4fe39cf7ffdcdd44584ce57d244b0000000000000000000000000fab8d0907d1349bb9e21af4c42bdfb52ca03ce00000000000000000000000002d2251fac6871df405450337e327683822bafc5200000000000000000000000021e0fd5bc82a8760abfb9faa3ceedc5e7a77b6bf0000000000000000000000007502128af7a58e9906696ea6b60434f75d0026e00000000000000000000000000de127a00242d8b7b477df58656ffbb12783546800000000000000000000000064ef6a50875b1d9824e8e51ec1cad93c559e8e260000000000000000000000001e78d24845a94dd27cc2c746fc920a3958eca29f0000000000000000000000006ec3b0c8604043f78f8fc425a5ca47fcf4b3404d000000000000000000000000a761c71063cbdd6bce3d83b6da19bbac10aa23f7000000000000000000000000c4940a913488e924820a66dabcd0cf33830b8c1d0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000ccad6836e9e3c05f737573c4a4ca8b311a684df2000000000000000000000000be004180112433deb2f9ccb3ed17920bd13ca2ba000000000000000000000000802d353c5d8b1865f73f6669e48e7c4b752853eb000000000000000000000000ceeb4c3b08a10b4ee3dbb83996c14454d425e37f00000000000000000000000019d5d543878ce0163874faf3b5a8f8aa12bea03e00000000000000000000000069a0720c66a1f9c8893b9982ba1578ddf6137546000000000000000000000000564a5b77edc6e66b32f108b9b8df63a4e6b7ab440000000000000000000000006b0f53dadc2ce610b963788f8014ffed1b818fb4000000000000000000000000796dbe6593e339d76ad5d59ad5845951560718490000000000000000000000006d955d32713abaa10c34f27d9f5608bb737119840000000000000000000000000ee05ab47c2d68dbc821d205d876955b2289d9fb0000000000000000000000007ca4321170ede03dacf21cd2d57945226c93839a0000000000000000000000002ed0c5eedc30985feecbaa446fbc80e34742d217000000000000000000000000b0a0a0d9f00813c5e1ccd5f677263c0bc156093f00000000000000000000000066ed924143d3a20382cd70bf73813070fffe7d8c0000000000000000000000001374fe931e49b15e397a15244eb2d3dc86219bd1"
  says: "the commit plugin: F = 5, 16 signers, 16 accounts that may send reports"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  fn: "getToken()(address)"
  is: "0x3bbbd74a1ca0e824d06cb7a326f6f6a3bc68169c"
  says: "the token of the pool is 0x3bbbd74a"
  for: [what, whose, notes]
- id: "name"
  call: "0x3bbbd74a1ca0e824d06cb7a326f6f6a3bc68169c"
  fn: "name()(string)"
  is: "RichKidsOf TAO (110)"
  says: "that token calls itself RichKidsOf TAO (110)"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x3bbbd74a1ca0e824d06cb7a326f6f6a3bc68169c"]
  is: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "held"
  call: "0x3bbbd74a1ca0e824d06cb7a326f6f6a3bc68169c"
  fn: "balanceOf(address)(uint256)"
  args: ["0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"]
  is: 0
  says: "the pool holds 0 wSN110"
  for: [what, evidence-2, whose, justification, notes]
- id: "limit"
  call: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  data: "0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82"
  is: "0x00000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000038d7ea4c68000"
  says: "its limit for that chain lets out 1,000,000 wSN110 now and refills 86,400,000,000 a day"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000003bbbd74a1ca0e824d06cb7a326f6f6a3bc68169c0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a79389719181f8c4230cfe93440708fbd84927ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "on the word of the off-ramp the pool accepts a release of zero, all it holds"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  data: "0x3907753700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000c0ffee0100000000000000000000000000000000000000000000000000000000000000000000000000000000000000003bbbd74a1ca0e824d06cb7a326f6f6a3bc68169c0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000002011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a79389719181f8c4230cfe93440708fbd84927ee00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  fn: "owner()(address)"
  is: "0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7"
  says: "the owner of the pool is 0x730682cb"
  for: [evidence-3, action, justification, notes]
- id: "contract"
  code: "0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7"
  is: "contract"
  says: "the owner is a contract"
  for: [evidence-3, notes]
- id: "setrouter"
  call: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  data: "0xc0d78655000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7"
  is: "0x"
  says: "called by the owner, a change of router succeeds"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
- id: "ownimpl"
  storage: "0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000f431a9155a180a649a79c2888a5784fe06d000e"
  says: "the owner runs the pool factory code at 0x0f431a91"
  for: [evidence-3, action, justification, notes]
- id: "viaadmin1"
  call: "0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7"
  data: "0x1824d43900000000000000000000000016dc61ee780acf1fd5276e77a1d00b5232b29f2b000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6"
  from: "0x6b79b50b415d5a7bf9754b2d6fc623382a3d30e7"
  is: "0x"
  says: "called by 0x6b79b50b, the factory changes the router of the pool"
  for: [evidence-3, action, justification, notes]
- id: "viaadmin2"
  call: "0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7"
  data: "0x1824d43900000000000000000000000016dc61ee780acf1fd5276e77a1d00b5232b29f2b000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6"
  from: "0x5486cc5251459b0aad010dd016d1f6c5c3c3e4e6"
  is: "0x"
  says: "called by 0x5486cc52 it does too"
  for: [evidence-3, action, justification, notes]
- id: "viaother"
  call: "0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7"
  data: "0x1824d43900000000000000000000000016dc61ee780acf1fd5276e77a1d00b5232b29f2b000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "called by anyone else it refuses"
  for: [evidence-3, action, justification, notes]
- id: "admin1"
  code: "0x6b79b50b415d5a7bf9754b2d6fc623382a3d30e7"
  is: "empty"
  says: "0x6b79b50b is a plain account"
  for: [evidence-3, action, justification, notes]
- id: "admin2"
  code: "0x5486cc5251459b0aad010dd016d1f6c5c3c3e4e6"
  is: "empty"
  says: "0x5486cc52 is a plain account"
  for: [evidence-3, action, justification, notes]
- id: "version"
  call: "0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b"
  fn: "typeAndVersion()(string)"
  is: "LockReleaseTokenPool 1.6.x-dev"
  says: "the contract calls itself LockReleaseTokenPool 1.6.x-dev"
  for: [name, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pool factory owner 0x730682cb: two plain accounts can set the router (strangers refused); pool empty (0 held, supply 0), off-ramp listed, 6-of-16 ecrecover: a verifier-kind setting, MEDIUM."
  claims: "dca92a1499c53367ddd811bd37846df9a8694f2981f9aaf9c885e5e2e5db59b3"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool releases RichKidsOf TAO (110) when a CCIP off-ramp delivers a message; it holds none at the block. With six forged signer keys and one sender key of Chainlink's, a quantum attacker invents such messages and takes whatever users lock here next.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which accepts messages on ECDSA signatures from 6 of 16 signers.
- The [pool](https://etherscan.io/address/0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b) holds no wSN110 at the block. A message for zero tokens passes from that off-ramp, so the path is open.
- The pool's [owner](https://etherscan.io/address/0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7) is a pool factory. Either of two plain accounts, such as [this one](https://etherscan.io/address/0x6b79b50b415d5a7bf9754b2d6fc623382a3d30e7), can have it point the pool at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then pays the amount to the receiver. Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too. The release was simulated from that off-ramp for zero tokens, as the pool is empty; from another account the same call reverts.

Rated MEDIUM: two plain accounts hold the pool admin role of the owner, a pool factory, and either can have it point the pool at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 13,765 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7
- Sourcify and Etherscan (a Similar Match only) for 0x16dc61ee780acf1fd5276e77a1d00b5232b29f2b: not verified; Etherscan shows only a Similar Match of 0x8e9de3499bac5530226993bef08119fcba3f376c, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): 1,000,000, 86,400,000,000.
- Who sets the limits: the owner. The same two accounts set them, through the factory.
- No verified source: the behaviour rests on the reads and simulations above.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-26: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the router, limits and owner were first read by a second script, which also sent a forged message through the off-ramp.
