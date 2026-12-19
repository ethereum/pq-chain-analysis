---
id: contract-f2a487ff-rotate-signer-before-migrating
format: 2
title: Auth manager signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a listed signer's account takes real code; the governor can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b'
  code: bytecode
  code_url: https://etherscan.io/address/0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b#code
  proxy_of: '0x1cd10f5b654613d48410014e946946794e865ecc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8c5edf4e12945b3d4108470873af6c81b732bd6d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace a listed signer with addSigner and deleteSigner before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b'
  fn: name()(string)
  is: Eternal Token Auth Manager (ethereum)
  says: the proxy names itself Eternal Token Auth Manager (ethereum)
  for:
  - what
- id: ecrecover
  bytecode: '0x1cd10f5b654613d48410014e946946794e865ecc'
  has: 60015afa156109bf57516001600160a01b031660009081526038602052604090205460ff169056
  says: the recovery calls precompile 1 with all gas and looks the recovered address up in mapping slot 0x38
  for:
  - evidence-1
  - justification
  - what
- id: sel-toc
  bytecode: '0x1cd10f5b654613d48410014e946946794e865ecc'
  has: 626e10931461
  says: the dispatcher matches selector 0x006e1093, transferOrClaim(address,uint256,uint256,uint256,address,uint256,bytes)
  for:
  - what
- id: toc-site
  bytecode: '0x1cd10f5b654613d48410014e946946794e865ecc'
  has: 5b61233e565b61217a56
  says: transferOrClaim calls the recovery helper and then the signer require
  for:
  - evidence-1
  - justification
  - what
- id: second-site
  bytecode: '0x1cd10f5b654613d48410014e946946794e865ecc'
  has: 61233e565b6117209061217a56
  says: a second function calls the same recovery helper and signer require
  for:
  - what
- id: invalid-signer
  bytecode: '0x1cd10f5b654613d48410014e946946794e865ecc'
  has: 4e66744d616e616765723a20696e76616c6964207369676e6572
  says: 'the require reverts with NftManager: invalid signer'
  for:
  - what
- id: no-1271
  bytecode: '0x1cd10f5b654613d48410014e946946794e865ecc'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: add-signer
  bytecode: '0x1cd10f5b654613d48410014e946946794e865ecc'
  has: 5b6033546001600160a01b0390811633036101dc57
  says: addSigner reverts unless the caller is the governor in slot 0x33
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delete-signer
  bytecode: '0x1cd10f5b654613d48410014e946946794e865ecc'
  has: 5b808252603860205260408220805460ff19169055
  says: deleteSigner clears the signer's entry in mapping slot 0x38
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-add
  selector: '0x1cd10f5b654613d48410014e946946794e865ecc'
  fn: addSigner(address)
  says: addSigner's selector is in the code
  for:
  - action
- id: sel-delete
  selector: '0x1cd10f5b654613d48410014e946946794e865ecc'
  fn: deleteSigner(address)
  says: deleteSigner's selector is in the code
  for:
  - action
- id: governor
  call: '0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b'
  fn: governor()(address)
  is: '0x78dA352911b6Fdea29B12bd44Ff28f1d462DD925'
  says: the governor is 0x78da3529
  for:
  - action
  - justification
  - what
- id: governor-eoa
  code: '0x78da352911b6fdea29b12bd44ff28f1d462dd925'
  is: empty
  says: the governor account has no code
  for:
  - action
  - justification
  - what
- id: signer-listed
  storage: '0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b'
  slot: '0x00afa205fa5171172d40b28e95a5933bb740d056236cd3923d94aa791d49e9c0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer-list entry (mapping slot 0x38) of 0x269bc057 is set
  for:
  - evidence-2
  - justification
  - what
- id: signer-added
  logs: '0xf2a487ffb95bb9f3e316fb0cc6fc922aca0b587b'
  topic: '0x637c77a2d598a51d085d4a2413332c45a235a25ee855bf3dfcdc2c8fcf02860f'
  from: 20089003
  to: 20090002
  count: 1
  has: 269bc057d349f9cca452a115a7dc962a3f6ef427
  says: one AddSigner event names 0x269bc057
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x269bc057d349f9cca452a115a7dc962a3f6ef427'
  is: empty
  says: the listed signer has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x269bc057d349f9cca452a115a7dc962a3f6ef427'
  is: 0
  says: the listed signer has sent no transaction
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f2a487ff, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the one listed signer moves its account to code, and the
    governor can replace it with addSigner/deleteSigner; stays a candidate on unverified code; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show both signed paths require ecrecover to a slot-0x38 signer with no ERC-1271; 0x269bc057 is listed and codeless, and the EOA governor can rotate it"
  claims: "d7f3d296833db8e844eaa5d46d2df6eb23379af61776f939261162b66411247e"
related: []
---

## What happens

This auth manager accepts transferOrClaim and one other signed request only when the ECDSA signature recovers to a listed signer. Its one listed signer, 0x269bc057, has no code; if it takes real code it stops counting, while an EIP-7702 delegation keeps working. The governor can replace it.

## Evidence

- [Unverified bytecode](https://etherscan.io/address/0x1cd10f5b654613d48410014e946946794e865ecc#code) of the implementation: the ecrecover call, the signer-list lookup and the governor-only signer setters.
- [AddSigner](https://etherscan.io/tx/0x90b34438e8a7a3a10400615e2fa68d9f093a3a96e589e543f58013527d5707ac) lists 0x269bc057 as a signer; its entry is still set at the block.

## Reviewer notes

### Mechanism

No verified source for the implementation 0x1cd10f5b (EIP-1967 slot of this proxy); read from bytecode, with a decompiler output as a lead. A helper at 0x233e takes a calldata signature, requires 65 bytes, calls precompile 1 with all remaining gas (offset 0x23ad) and returns the byte of mapping slot 0x38 for the recovered address. transferOrClaim (selector 0x006e1093, entry 0x20e) builds an EIP-712 digest (typehash 0xc2cdcf18...), calls the helper at 0x2c1 and then requires the result at 0x217a, which reverts with 'NftManager: invalid signer'. Selector 0xf9ccb00c (entry 0x1629, name not resolved) checks the chain id, the caller and a height, then calls the same helper at 0x1713 and the same require. addSigner (0x14d9) and deleteSigner (0x9e2) require the caller to equal slot 0x33 (governor()) and set or clear mapping slot 0x38, emitting topics 0x637c77a2 and 0xe3dbd6ac. register and unregister (0xf9454f3f, 0xd741143b) do not reach the recovery helper. governor() through the proxy is 0x78da3529, an account with no code and nonce 7; it also owns the ProxyAdmin 0x8c5edf4e. The proxy's one AddSigner event (block 20,089,503) names 0x269bc057d349f9cca452a115a7dc962a3f6ef427; its entry in mapping slot 0x38 is 1 at the block, and the account has no code and nonce 0 (it signs off chain and has sent no transaction).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: a fixed gas amount: the recovery call passes GAS (all remaining gas), offset 0x23ad.
- Ruled out: the governor as a listed signer: mapping slot 0x38 for 0x78da3529 reads zero at the block.
- Ruled out: a signer that already has real code: the listed signer 0x269bc057 has no code at the block.

### Questions

- What do transferOrClaim and selector 0xf9ccb00c release or record, and is the proxy still called? Without verified source the effect of a refused signature is not shown.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
