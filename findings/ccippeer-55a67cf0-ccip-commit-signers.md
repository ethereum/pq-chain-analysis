---
id: ccippeer-55a67cf0-ccip-commit-signers
format: 2
title: A paused uniBTC bridge would mint on forged CCIP messages if opened again
status: confirmed
severity: MEDIUM
justification: 'Shut twice: paused, and without the right to mint. BOB, which it served, has no pool in its place, so it is rated open.'
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  name: CCIPPeer
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc#code
  proxy_of: '0xd498e4aee5585ff8099158e641c025a761acc656'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x029e4fbdaa31de075dd74b2238222a08233978f6'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Leave this bridge paused, never give it the minting right again, and serve BOB from the pool in use.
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
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: paused and without the mint right, but BOB has no pool in its place (`no-bob`), so condition 3 fails. Both guards must open: the pause contract and the token admin Safe (3 of 5)."
  claims: "c44099e5e83004e1d8223cfb684d3f48bac3f959e8e9297a760440e5b54de56c"
related:
- burnminttokenpool-1689c22e-ccip-commit-signers
- ccippeer-55a67cf0-rotate-signer-before-migrating
- commitstore-9b9ec8e2-ocr-don-ecdsa-signers
checks:
- id: token
  call: '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  fn: uniBTC()(address)
  is: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  says: the token it mints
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
- id: router
  call: '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  fn: getRouter()(address)
  is: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  says: it takes messages from the CCIP router
  for:
  - what
  - notes
- id: paused
  call: '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  fn: paused()(bool)
  is: true
  says: the bridge is paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-mint-right
  call: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  is: false
  says: and the token doesn't let it mint
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: source-bnb
  call: '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  fn: allowlistedSourceChains(uint64)(address)
  args:
  - 11344663589394136015
  is: '0x5e3787fd0bf2178eb15dc03eef893dac0258d2f9'
  says: it still trusts one contract on BNB Chain
  for:
  - notes
  - what
  - evidence-3
- id: source-bob
  call: '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  fn: allowlistedSourceChains(uint64)(address)
  args:
  - 3849287863852499584
  is: '0xcb28dab5e89f6bf2feb2de200564baff77d59957'
  says: it still trusts one contract on BOB
  for:
  - notes
  - what
  - evidence-3
- id: refused
  call: '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  data: '0x85572ffb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009d70576d8e253bcf00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000200000000000000000000000005e3787fd0bf2178eb15dc03eef893dac0258d2f900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  reverts_with: '0x08c379a0'
  says: a message delivered by the router is refused
  for:
  - what
  - evidence-1
  - notes
- id: unpause
  call: '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  data: '0x3f4ba83a'
  from: '0x9251fd3d79522bb2243a58fff1db43e25a495aab'
  is: 0x
  says: this account can lift the pause
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: unpause-stranger
  call: '0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  data: '0x3f4ba83a'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a0'
  says: anyone else is refused
  for:
  - notes
- id: token-admin
  call: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc9da980ffabbe2bbe15d4734fdae5761b86b5fc3'
  is: true
  says: this account administers the token
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: give-back
  call: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a600000000000000000000000055a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  from: '0xc9da980ffabbe2bbe15d4734fdae5761b86b5fc3'
  is: 0x
  says: it can give the minting right back
  for:
  - justification
  - action
  - notes
- id: give-back-stranger
  call: '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a600000000000000000000000055a67cf07b8a9a09fb6d565279287cfe4ab60edc'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a0'
  says: anyone else is refused
  for:
  - notes
- id: tadm-threshold
  call: '0xc9da980ffabbe2bbe15d4734fdae5761b86b5fc3'
  fn: getThreshold()(uint256)
  is: 3
  says: that account is a Safe; so many owners must sign
  for:
  - notes
- id: tadm-owners
  call: '0xc9da980ffabbe2bbe15d4734fdae5761b86b5fc3'
  fn: getOwners()(address[])
  is:
  - '0x3ef94316b19e3bbe00f3363e76ca445c065d31dc'
  - '0xbed4c1c8d266e9b5841f7f0409d936e2fe58ee68'
  - '0x720c505aa281e6b41c2f3f5c82afd6a518bbcfe1'
  - '0x9582fb0bde9cb910bc14c1f45ae9a34e7e67791c'
  - '0x47a1eb4b3e2f3294599aaa4cc4452f1faba8c019'
  says: that Safe's owners
  for:
  - notes
- id: pool-in-use
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568'
  is: '0x1689c22ed5435e49071cfc208d1ac6f2a2274490'
  says: CCIP's registry names a token pool for uniBTC
  for:
  - notes
- id: no-bob
  call: '0x1689c22ed5435e49071cfc208d1ac6f2a2274490'
  fn: isSupportedChain(uint64)(bool)
  args:
  - 3849287863852499584
  is: false
  says: that pool doesn't serve BOB
  for:
  - justification
  - notes
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '11344663589394136015'
  - '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  is: true
  says: the router lists off-ramp 0x66d84fed for BNB Chain
  for:
  - what
  - evidence-2
  - notes
- id: ramp-store
  call: '0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'
  data: '0x06285c69'
  is: '0x0000000000000000000000009b9ec8e26955c034828bbd78e22ab258d983dcdb00000000000000000000000000000000000000000000000045849994fc9c7b150000000000000000000000000000000000000000000000009d70576d8e253bcf00000000000000000000000035c724666ba31632a56bad4390eb69f206ab60c70000000000000000000000007afe7088aff57173565f4b034167643aa8b9171c000000000000000000000000411de17f12d1a34ecc7f45f49844626267c75e81000000000000000000000000b22764f98dd05c789929716d677382df22c05cb6'
  says: that off-ramp takes messages whose root the commit store 0x9b9ec8e2 holds
  for:
  - what
  - evidence-2
  - notes
- id: recover
  source: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  file: ccip/ocr/OCR2Base.sol
  line: 256
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: that commit store recovers each signature with ecrecover
  for:
  - what
  - evidence-2
  - notes
- id: f-n
  storage: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000001005'
  says: the config holds f = 5 and n = 16, so 6 of 16 signers sign a report
  for:
  - what
  - evidence-2
  - notes
- id: signers
  storage: '0x9b9ec8e26955c034828bbd78e22ab258d983dcdb'
  slot: '0x6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000010'
  says: 16 signers are configured
  for:
  - what
  - evidence-2
  - notes
---

## What happens

This contract minted uniBTC when CCIP delivered a message from its partner on BNB Chain or BOB. Six forged signer keys are enough to fake one. It is paused, and the token no longer lets it mint, so every message fails. Its pauser and the token's administrator could open it together.

## Evidence

- [The bridge](https://etherscan.io/address/0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc#readProxyContract) is paused, and [the token](https://etherscan.io/address/0x004e9c3ef86bc1ca1f0bb5c7662861ee93350568#readProxyContract) doesn't let it mint; a message delivered to it is refused.
- For BNB Chain, [an off-ramp](https://etherscan.io/address/0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12#code) trusts [a commit store](https://etherscan.io/address/0x9b9ec8e26955c034828bbd78e22ab258d983dcdb#code) that recovers its signers with ecrecover and needs six of 16.
- [Its pauser](https://etherscan.io/address/0x9251fd3d79522bb2243a58fff1db43e25a495aab) can lift the pause, and [the token's administrator](https://etherscan.io/address/0xc9da980ffabbe2bbe15d4734fdae5761b86b5fc3) can give the minting right back.

## Reviewer notes

### Mechanism

CCIP's router calls ccipReceive with a message. The contract runs only while it isn't paused, wants the sender to be the one contract it trusts on that chain, and then makes whatever call the message names, to any contract. The calls it was built for mint uniBTC, so a forged message mints once both guards are open. With only the pause lifted it could still make calls in this contract's name.

### Checks

- eth_getCode at block 26,740,000: 2,188 bytes
- EIP-1967 implementation slot at block 26,740,000: 0xd498e4aee5585ff8099158e641c025a761acc656
- EIP-1967 admin slot at block 26,740,000: 0x029e4fbdaa31de075dd74b2238222a08233978f6
- Sourcify for 0x55a67cf07b8a9a09fb6d565279287cfe4ab60edc: verified, name TransparentUpgradeableProxy
- Sourcify for 0xd498e4aee5585ff8099158e641c025a761acc656: verified, name CCIPPeer
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated as if open (#5908; the census, 2026-12-30), because the third condition isn't shown: it served BNB Chain and BOB, and the token pool in use serves only the first; about 1.4 uniBTC were on BOB on 2026-12-30, read once on its public node.
- Who can open it: the pause, the contract 0x9251fd3d; the minting right, the Safe 0xc9da980f, 3 of 5 owners. Both must act.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant bridge (#209), after the census asked for a card per closed bridge.
