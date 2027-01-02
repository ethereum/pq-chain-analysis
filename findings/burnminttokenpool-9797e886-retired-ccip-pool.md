---
id: burnminttokenpool-9797e886-retired-ccip-pool
format: 2
title: An old WMTX pool is shut, but one key could open it to forged messages
status: confirmed
severity: MEDIUM
justification: Shut today, but no CCIP pool brings WMTX back here, so it's rated as if open; one plain key could open it.
category: quantum-exposure
pattern: PQ-5
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x9797e886ede987aef6a62885dfd6cca885d828e6'
  name: BurnMintTokenPool
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x9797e886ede987aef6a62885dfd6cca885d828e6#code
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
action: Never give this pool the right to mint again; 0xf4e55757, the key that could, should hand the token to a safer owner.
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
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM as if open: the token took this pool's mint right away (guard), but the newer pool can't mint either, so WMTX can't return and condition 3 fails. One plain key can give it back."
  claims: "073408bf2ee9b476d3d6b0da98656f0eefd1510734e43d5c7d4d24b00a2f8107"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card names the admin 0xf4e55757, a plain key, as able to give the mint right to a PQ bridge; the grant passes from it and reverts from a stranger; other chains match the record."
  claims: "d5dc80d805608e3ea566745febd109489c9cbcbfb106cce5915e52c9bc84ac08"
related:
- commitstore-9b2eed6a-ocr-don-ecdsa-signers
checks:
- id: give-right
  call: "0xdbb5cf12408a3ac17d668037ce289f9ea75439d7"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001111111111111111111111111111111111111111"
  from: "0xf4e55757cae99b8be73f345b7353c34f2c5dc161"
  is: "0x"
  says: "the token's admin may give the mint right to another contract"
  for: [notes]
- id: give-right-other
  call: "0xdbb5cf12408a3ac17d668037ce289f9ea75439d7"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001111111111111111111111111111111111111111"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: other-chains
  ref: https://github.com/ethereum/pq-chain-analysis/blob/6a31d2ca3be444fb1f0c39dff51b3589ea855673/shared-infrastructure/other-chains.md
  says: "who owns the pools and tokens on the other chains, read once on 2027-01-02"
  for: [notes]
- id: token
  call: '0x9797e886ede987aef6a62885dfd6cca885d828e6'
  fn: getToken()(address)
  is: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  says: the pool's token
  for:
  - what
  - notes
- id: token-symbol
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  fn: symbol()(string)
  is: WMTX
  says: that token calls itself WMTX
  for:
  - what
  - notes
- id: no-mint-right
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x9797e886ede987aef6a62885dfd6cca885d828e6'
  is: false
  says: the token doesn't let this pool mint
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: token-admin
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf4e55757cae99b8be73f345b7353c34f2c5dc161'
  is: true
  says: 0xf4e55757 administers the token
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: give-back
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000009797e886ede987aef6a62885dfd6cca885d828e6'
  from: '0xf4e55757cae99b8be73f345b7353c34f2c5dc161'
  is: 0x
  says: that account can give the right back in one call
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: give-back-stranger
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000009797e886ede987aef6a62885dfd6cca885d828e6'
  from: '0xbebebebebebebebebebebebebebebebebebebebe'
  reverts_with: '0x08c379a0'
  says: anyone else is refused
  for:
  - notes
- id: token-admin-plain
  code: '0xf4e55757cae99b8be73f345b7353c34f2c5dc161'
  is: empty
  says: that account is a plain key
  for:
  - action
  - notes
  - evidence-3
- id: old-ramp-list
  call: '0xefc4a18af59398ff23bfe7325f2401ad44286f4d'
  fn: getPoolByDestToken(address)(address)
  args:
  - '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  is: '0x9797e886ede987aef6a62885dfd6cca885d828e6'
  says: CCIP's old off-ramp 0xefc4a18a keeps a pool list of its own, which names this pool
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: old-ramp-listed
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '4949039107694359620'
  - '0xefc4a18af59398ff23bfe7325f2401ad44286f4d'
  is: true
  says: CCIP's router still lists that off-ramp
  for:
  - what
  - evidence-1
  - notes
- id: ecrecover
  source: '0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749'
  file: src/v0.8/ccip/ocr/OCR2Base.sol
  line: 253
  has: address signer = ecrecover(h, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: each commit report signature is recovered with ecrecover
  for:
  - what
  - evidence-2
  - notes
- id: refused
  call: '0x9797e886ede987aef6a62885dfd6cca885d828e6'
  data: '0x8627fad600000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000044ae84d8e9a3744400000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xefc4a18af59398ff23bfe7325f2401ad44286f4d'
  reverts_with: '0x08c379a0'
  says: its call is refused today
  for:
  - what
  - evidence-1
  - notes
- id: registry
  call: '0xb22764f98dd05c789929716d677382df22c05cb6'
  fn: getPool(address)(address)
  args:
  - '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  is: '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  says: CCIP's registry names a newer pool
  for:
  - notes
  - evidence-2
- id: newer-shut
  call: '0xdbb5cf12408a3ac17d668037ce289f9ea75439d7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x229a1956929489870a31b01854a80ef9b0fd27c9'
  is: false
  says: the token doesn't let the newer pool mint either
  for:
  - justification
  - notes
  - what
---

## What happens

This pool minted WMTX when CCIP delivered a message, and 3 of CCIP's oldest off-ramps still call it. Six forged signer keys are enough to fake such a message. The token has taken away the pool's right to mint, so the calls fail. One plain key could give it back.

## Evidence

- [The token](https://etherscan.io/address/0xdbb5cf12408a3ac17d668037ce289f9ea75439d7#readContract) doesn't let this pool mint, and a call by [an old off-ramp](https://etherscan.io/address/0xefc4a18af59398ff23bfe7325f2401ad44286f4d) that still names it is refused.
- That off-ramp trusts [a commit store](https://etherscan.io/address/0x9b2eed6a1e16cb50ed4c876d2dd69468b21b7749#code) that recovers its signers with ecrecover and needs six of 16.
- [The token's administrator](https://etherscan.io/address/0xf4e55757cae99b8be73f345b7353c34f2c5dc161) is a plain key, and it can give the right back in one call.

## Reviewer notes

### Mechanism

An off-ramp of version 1.2.0 doesn't ask CCIP's token registry; it calls the pool that its own list names. 0xefc4a18a, 0x7afe7088, 0xdf85c838 name this one. Their messages count once a commit store holds the root, on six ECDSA signatures; the card commitstore-9b2eed6a-ocr-don-ecdsa-signers tells how. The mint then fails at the token, for want of its MINTER_ROLE.

Who can fix it: WMTX's admin, 0xf4e55757, a plain key. It can move the mint right to a bridge with its own post-quantum check, by giving it to the new contract (give-right); this pool does not hold it today. Taking the right away alone is no fix: it strands the tokens on the other chains. Their sides, on BNB Chain, Base, Arbitrum and Solana, can follow: CCIP's own accounts own the pools there (other-chains). So MEDIUM holds.

### Checks

- eth_getCode at block 26,740,000: 10,301 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify for 0x9797e886ede987aef6a62885dfd6cca885d828e6: verified, name BurnMintTokenPool
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Rated as if open (#5908; the census, 2026-12-30), because the third condition isn't shown: the newer pool 0x229a1956 can't mint either, so WMTX on the other chains can't come back through CCIP. Whether another bridge takes it isn't read.
- Who can open it: 0xf4e55757cae99b8be73f345b7353c34f2c5dc161, a plain key, alone.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26740000.
- 2026-12-30: filed as a dormant bridge (#209), after the census asked for a card per closed bridge.
- 2027-01-02: #7479: the card names the token's own admin and the move of the mint right as the fix. MEDIUM stays (the census).
