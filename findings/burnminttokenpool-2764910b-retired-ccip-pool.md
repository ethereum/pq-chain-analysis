---
id: burnminttokenpool-2764910b-retired-ccip-pool
format: 2
title: A retired XSWAP pool still mints on forged CCIP messages from Base
status: confirmed
severity: LOW
justification: Forged messages still mint through an old off-ramp; one router setting ends it, and a newer pool serves the chain.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x2764910b500689bbc9db16c7ad61c6dd32fde73b'
  name: BurnMintTokenPool
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2764910b500689bbc9db16c7ad61c6dd32fde73b#code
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
action: Take the old off-ramp off CCIP's router, or take away this pool's right to mint XSWAP.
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
  note: "tools/verify_card.py, another model, from --prepare: LOW fits: an old off-ramp still mints, but the router owner's one `close` call ends it (run; a stranger is refused) and the pool in use serves Base. Setter is Chainlink's timelock, read by roles."
  claims: "ffbe7cd721c67bd1c3900c9a05eb72be0e3c50d6af3dcbc5be89adf379a9553c"
related:
- commitstore-8dc27d62-ocr-don-ecdsa-signers
checks:
- id: token
  call: '0x2764910b500689bbc9db16c7ad61c6dd32fde73b'
  fn: getToken()(address)
  is: '0x8fe815417913a93ea99049fc0718ee1647a2a07c'
  says: the pool's token
  for:
  - what
  - notes
- id: token-symbol
  call: '0x8fe815417913a93ea99049fc0718ee1647a2a07c'
  fn: symbol()(string)
  is: XSWAP
  says: that token calls itself XSWAP
  for:
  - what
  - notes
- id: old-ramp-list
  call: '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  fn: getPoolByDestToken(address)(address)
  args:
  - '0x8fe815417913a93ea99049fc0718ee1647a2a07c'
  is: '0x2764910b500689bbc9db16c7ad61c6dd32fde73b'
  says: CCIP's old off-ramp 0xdf85c838 keeps a pool list of its own, which names this pool
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: old-ramp-listed
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '15971525489660198786'
  - '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  is: true
  says: CCIP's router still lists that off-ramp
  for:
  - what
  - evidence-1
  - notes
- id: ecrecover
  source: '0x8dc27d621c41a32140e22e2a4daf1259639bae04'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 253
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each commit report signature is recovered with ecrecover
  for:
  - what
  - evidence-2
  - notes
- id: limit
  call: '0x2764910b500689bbc9db16c7ad61c6dd32fde73b'
  data: '0xaf58d59f000000000000000000000000000000000000000000000000dda641cfe44aff82'
  is: '0x000000000000000000000000000000000000000000108b2a2c28029094000000000000000000000000000000000000000000000000000000000000006b3465b70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000108b2a2c28029094000000000000000000000000000000000000000000000000000019196a6eebbddc0000'
  says: its limit for Base lets in 20,000,000 XSWAP at once and refills 463 a second, 40 million a day
  for:
  - what
  - notes
- id: mints
  call: '0x2764910b500689bbc9db16c7ad61c6dd32fde73b'
  data: '0x8627fad600000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000108b2a2c28029094000000000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xdf85c8381954694e74abd07488f452b4c2cddfb3'
  is: 0x
  says: on the word of that off-ramp the pool mints 20,000,000 XSWAP to an account it names
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: stranger
  call: '0x2764910b500689bbc9db16c7ad61c6dd32fde73b'
  data: '0x8627fad600000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000108b2a2c28029094000000000000000000000000000000000000000000000000000000dda641cfe44aff8200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x728fe07b'
  says: the same call from any other account is refused
  for:
  - notes
- id: supply
  call: '0x8fe815417913a93ea99049fc0718ee1647a2a07c'
  fn: totalSupply()(uint256)
  is: 270218383123268947817010368
  says: 270,218,383 XSWAP exist here
  for:
  - what
  - notes
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0x8fe815417913a93ea99049fc0718ee1647a2a07c'
  is: '0x08bbd75ddee988090900e106ee248165a5416a65'
  says: CCIP's registry names another pool, which newer off-ramps use
  for:
  - evidence-3
  - justification
  - notes
- id: owner
  call: '0x2764910b500689bbc9db16c7ad61c6dd32fde73b'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner
  for:
  - admin
  - notes
- id: router-owner
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the owner of CCIP's router
  for:
  - justification
  - action
  - notes
- id: close
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  data: '0xda5fcac80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000df85c8381954694e74abd07488f452b4c2cddfb30000000000000000000000000000000000000000000000000000000000000000'
  from: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: 0x
  says: one call by the router's owner takes that off-ramp off the router
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: close-stranger
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  data: '0xda5fcac80000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000dda641cfe44aff82000000000000000000000000df85c8381954694e74abd07488f452b4c2cddfb30000000000000000000000000000000000000000000000000000000000000000'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a0'
  says: anyone else is refused
  for:
  - notes
- id: newer-serves
  call: '0x08bbd75ddee988090900e106ee248165a5416a65'
  fn: isSupportedChain(uint64)(bool)
  args:
  - 15971525489660198786
  is: true
  says: the pool in use serves the same chain, Base
  for:
  - justification
  - notes
  - evidence-3
- id: tl-delay
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getMinDelay()(uint256)
  is: 10800
  says: the timelock holds every change for three hours
  for:
  - notes
- id: tl-admin-self
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  is: true
  says: the timelock holds its own admin role
  for:
  - notes
- id: tl-proposer-a
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xe53289f32c8e690b7173aa33affe9b6b0cb0012f'
  is: true
  says: 0xe53289f3 holds the timelock's proposer role
  for:
  - notes
- id: tl-proposer-b
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xd9757aa52907798d1af2fda7a6c0cc733e5acf7e'
  is: true
  says: 0xd9757aa5 holds the timelock's proposer role
  for:
  - notes
- id: tl-proposer-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  is: 2
  says: the timelock has exactly two proposers
  for:
  - notes
- id: tl-executor
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb'
  is: true
  says: the call proxy 0xf3e54a1f holds the executor role
  for:
  - notes
- id: tl-executor-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  is: 1
  says: the timelock has exactly one executor
  for:
  - notes
- id: tl-executor-target
  bytecode: '0xf3e54a1fda3d4351c8bd5065678c0f5ddd0d7bcb'
  has: 44835bbba9d40deda9b64858095ecfb2693c9449
  says: the executor's code names the timelock as the target it forwards to
  for:
  - notes
- id: tl-bypasser
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  - '0x117ec8ad107976e1dbcc21717ff78407bc36aadc'
  is: true
  says: 0x117ec8ad holds the timelock's bypasser role
  for:
  - notes
- id: tl-bypasser-count
  call: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xa1b2b8005de234c4b8ce8cd0be058239056e0d54f6097825b5117101469d5a8d'
  is: 1
  says: the timelock has exactly one bypasser
  for:
  - notes
---

## What happens

XSWAP moved to a newer CCIP pool, but this one still works. One of CCIP's oldest off-ramps, for messages from Base, still calls it, and it can mint. A quantum attacker who forges six signer keys fakes such messages and mints 20,000,000 XSWAP at once and 40 million more a day; 270 million exist.

## Evidence

- In a simulation, [the old off-ramp](https://etherscan.io/address/0xdf85c8381954694e74abd07488f452b4c2cddfb3) makes [this pool](https://etherscan.io/address/0x2764910b500689bbc9db16c7ad61c6dd32fde73b) mint 20,000,000 XSWAP; it keeps a pool list of its own, which still names this pool.
- That off-ramp trusts [a commit store](https://etherscan.io/address/0x8dc27d621c41a32140e22e2a4daf1259639bae04#code) that recovers its signers with ecrecover and needs six of 16.
- CCIP's registry already names [another pool](https://etherscan.io/address/0x08bbd75ddee988090900e106ee248165a5416a65), which serves Base, and [the router's](https://etherscan.io/address/0x80226fc0ee2b096224eeac085bb9a8cba1146f7d) owner can drop the old off-ramp in one call.

## Reviewer notes

### Mechanism

An off-ramp of version 1.2.0 doesn't ask CCIP's token registry. It calls the pool that its own list names for the token, with the older releaseOrMint(bytes,address,uint256,uint64,bytes). Messages count once their root is in its commit store, which takes six ECDSA signatures and one listed sender; the card commitstore-8dc27d62-ocr-don-ecdsa-signers tells how. This pool then mints, since the token still lets it.

### Checks

- eth_getCode at block 26,740,000: 11,543 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x2764910b500689bbc9db16c7ad61c6dd32fde73b: verified, name BurnMintTokenPool
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated LOW like the commit store behind it (#5421): one setting by a known operator ends it, and nobody needs this pool, because the newer one serves Base.
- Who can make the fix: Chainlink's timelock 0x44835bbb: two many-signer contracts propose, with three hours' delay, and a third skips it. The token's owner could also take the minting right away; not simulated.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed (#209): found while the closed bridges were read; the registry names another pool, but an old off-ramp does not ask it.
