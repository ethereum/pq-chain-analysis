---
id: contract-bbda1d49-rotate-signer-before-migrating
format: 2
title: Signed same-chain swaps stop if the quote key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Dormant; breaks only if the premium-manager key moves to real code, and it can name a new key directly.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  code: bytecode
  code_url: https://etherscan.io/address/0xbbda1d4952e5e8a18f91e967298fb0c465af529c#code
  proxy_of: '0x8a868445615c036c6ac0c371c04c8013c78491d0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x730282ee4a12f71a9d7efbbe6866a84ad9d6e525'
value:
  usd: 23
  basis: held
activity: {}
impact: liveness
action: Name a new premium manager with transferPremiumManager before moving the current key's account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x8a868445615c036c6ac0c371c04c8013c78491d0'
  says: the proxy's EIP-1967 implementation slot points at 0x8a868445
  for:
  - what
- id: dswap
  bytecode: '0x8a868445615c036c6ac0c371c04c8013c78491d0'
  has: 5b519020610135546001600160a01b0316929061424856
  says: directSwap hashes the swap with the recipient, loads slot 0x135 and passes it to the signature checker at
    0x4248
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x8a868445615c036c6ac0c371c04c8013c78491d0'
  has: 5b838052039060015afa15612bfd57600051612fd7916001600160a01b0390911614613a6156
  says: the checker calls precompile 1 with all gas and requires the recovered address to equal the expected signer
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x8a868445615c036c6ac0c371c04c8013c78491d0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks an account through ERC-1271
  for:
  - what
- id: pm-slot
  storage: '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  slot: '0x135'
  is: '0x730282ee4a12f71a9d7efbbe6866a84ad9d6e525'
  says: the premium manager stored in slot 0x135 is 0x730282ee
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: pm-code
  code: '0x730282ee4a12f71a9d7efbbe6866a84ad9d6e525'
  is: empty
  says: the premium-manager key is an account with no code
  for:
  - evidence-2
  - justification
- id: pm-nonce
  nonce: '0x730282ee4a12f71a9d7efbbe6866a84ad9d6e525'
  is: 39
  says: the key's account has a nonce of 39
  for:
  - evidence-2
- id: rotate
  bytecode: '0x8a868445615c036c6ac0c371c04c8013c78491d0'
  has: 5b61013554611d43906001600160a01b03163314612c6d565b6140de56
  says: transferPremiumManager requires the caller to be the address in slot 0x135
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-write
  bytecode: '0x8a868445615c036c6ac0c371c04c8013c78491d0'
  has: 61013580546001600160a01b031981168317909155
  says: it then writes the new address into slot 0x135
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-slot
  storage: '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  slot: '0x134'
  is: '0x730282ee4a12f71a9d7efbbe6866a84ad9d6e525'
  says: the owner stored in slot 0x134 is 0x730282ee
  for:
  - admin
- id: upgrade-guard
  bytecode: '0x8a868445615c036c6ac0c371c04c8013c78491d0'
  has: 5b610a9460018060a01b036101345416331461330856
  says: upgradeTo requires the caller to be the owner in slot 0x134
  for:
  - admin
- id: init
  storage: '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  slot: '0x0'
  is: '0x1'
  says: the proxy is initialized
  for:
  - notes
- id: pool1-core
  storage: '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  slot: '0xf5cf845bb3fdaa6ec50016b9c1d313c498cacd1088cad1160e5bdf9ac4999916'
  is: '0x0'
  says: pool 1 holds none of the core token (index 49)
  for:
  - what
- id: pool1-wdoto
  storage: '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  slot: '0x2d9d339fcde834a1869584522b1ee1123ef2820810652a5dcc5afec715430102'
  is: '0x0'
  says: pool 1 holds none of WDOTO (index 35)
  for:
  - what
- id: coin
  call: '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  fn: getShortCoinType()(bytes2)
  is: '0x003c'
  says: the proxy's code is built for Ethereum (coin type 60)
  for:
  - notes
- id: twin-src
  source: '0x5af46ac3dc20142ef74338e23c6d5002cfb970f9'
  file: contracts/DotoneManager.sol
  line: 96
  has: _checkSignature(digest, r, yParityAndS, _premiumManager);
  says: the verified twin's source checks directSwap's signature against the premium manager
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  is: 12651000000000000
  says: the proxy holds 0.012651 ETH
  for:
  - notes
- id: pool1-owner
  call: '0xbbda1d4952e5e8a18f91e967298fb0c465af529c'
  fn: ownerOfPool(uint40)(address)
  args:
  - 1
  is: '0x0000000000000000000000000000000000000000'
  says: pool 1, which directSwap pays from, is not registered
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-bbda1d49, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/justification: directSwap cannot pay out today (pool 1 unregistered, zero balance of both
    tokens); the card should say the path is dormant until someone registers and funds pool 1, instead of ''works
    until'' (the card was edited after this answer)'
- who: reader-45, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap proxy (implementation 0x8a868445): directSwap pays only when ecrecover returns
    the premium manager stored in slot 0x135, no ERC-1271; that key can name a new one with transferPremiumManager.
    LOW to INFORMATIONAL migration notice (PQ-17), candidate (bytecode). Correction on the refuter''s objection:
    pool 1, which directSwap pays from, is unregistered and empty, so the card now says the path is dormant. Lead
    for a second issue, not judged: executeSwap rechecks the initiator''s release signature.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: directSwap requires ecrecover to return the premium manager in slot 0x135, no ERC-1271 (dswap, ecrec, pm-slot, no1271); the key can rotate itself (rotate); pool 1 empty (pool1-owner)"
  claims: "3c06da45dee4c18f68bd15dbfb5287ee14910b64aceb45c8ab375fbbfdc0693b"
related: []
---

## What happens

This swap proxy pays direct swaps only on a quote ECDSA-signed by its stored premium-manager key. Pool 1, which it pays from, is unregistered and empty, so it is dormant. If the key takes real code, swaps stop until it names a new key; 7702 delegation keeps working.

## Evidence

- [directSwap](https://etherscan.io/address/0x8a868445615c036c6ac0c371c04c8013c78491d0#code) hashes the swap and recipient and requires ecrecover to return the stored premium manager.
- [transferPremiumManager](https://etherscan.io/address/0x8a868445615c036c6ac0c371c04c8013c78491d0#code) lets the current key, by a direct call, set a new one; at the block that key is an account with no code.

## Reviewer notes

### Mechanism

The proxy delegates to 0x8a868445. There, directSwap (0x741c8e2d) hashes the swap with the recipient, loads slot 0x135 (the premium manager) and jumps to a checker at 0x4248 that requires a non-zero signer and a low s, calls precompile 1 with all gas and requires the result to equal that slot. No ERC-1271 call is on the path, and no function does the same swap without this signature. transferPremiumManager (0xb805f321) requires CALLER == slot 0x135 and writes a new non-zero address there; a call works from an account with real code, so the holder can rotate before or after migrating. At the block slots 0x135 and 0x134 (owner) both hold 0x730282ee, an account with no code and a nonce of 39; upgradeTo requires CALLER == slot 0x134. No pause guards directSwap; pool 1, which it credits and debits, holds none of either supported token, so a swap whose out token differs from its in token reverts until pool 1 is funded. The reading follows the Dotone files Blockscout matched to this proxy from its bytecode database (not verified); the verified twin proxy 0x5af46ac3 has the same files, and its implementation 0xbf61bd76 has this runtime but for the coin type and its own address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a premium manager with code: the checker only calls precompile 1; isValidSignature(bytes32,bytes) is absent from the code.
- Ruled out: Fixed gas: all three calls to precompile 1 pass GAS, so nothing breaks with nobody migrating.
- Ruled out: A direct call beside the signed path: no function does a directSwap without the premium manager's signature.
- Ruled out: Implementation-only code: the proxy is initialized and its owner and premium manager are set.
- Ruled out: Initiator signatures: postSwapWithSignature, lock, release, directRelease, executeSwap and directExecuteSwap recover the swap initiator, not a stored key. executeSwap rechecks a release signature an LP may already have acted on elsewhere: a possible separate rated issue for the reader.
- Ruled out: Verified source: Sourcify and Blockscout have none for 0x8a868445; Blockscout's proxy files are from its bytecode database, marked not verified.

### Questions

- Whose are the 0.0127 ETH and the WDOTO tokens this proxy holds: LP pool balances, users' posted swaps, or the team's? Pools other than 0 and 1 cannot be listed without logs; pool 0 (service fees) holds 2,500 units of the core token and 7,500 of WDOTO.
- Has directSwap been called on this proxy, and when last? That needs its SwapReleased logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
