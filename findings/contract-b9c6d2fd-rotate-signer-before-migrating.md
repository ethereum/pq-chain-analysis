---
id: contract-b9c6d2fd-rotate-signer-before-migrating
format: 2
title: Stored signing key must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key's account moves to real code; the devices can write a new key without that
  key's signature.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  code: bytecode
  code_url: https://etherscan.io/address/0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68#code
  copies: 23
  family: 845c32cdcd48dd96adf50458476c2203
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  has: 82805260015afa15610da057
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  has: 5b60035460081c6001600160a01b0390811691160361416557
  says: the recovered address is compared with the address stored in slot 3 (shifted by 8 bits); a mismatch reverts
  for:
  - evidence-1
  - justification
  - what
- id: slot3
  storage: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  slot: 3
  is: '0x0000000000000000000000ea2970db2b17330bf317b96acef2b35889404d5401'
  says: slot 3 holds the key 0xea2970db... and a set flag byte
  for:
  - evidence-1
  - what
- id: key
  call: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  fn: kmsSigner()(address)
  is: '0xea2970db2b17330bf317b96acef2b35889404d54'
  says: the getter returns the stored key
  for:
  - what
- id: keyeoa
  code: '0xea2970db2b17330bf317b96acef2b35889404d54'
  is: empty
  says: the stored key's account has no code at the block
  for:
  - what
- id: flag
  bytecode: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  has: 60ff60035416156105ab57
  says: signed functions revert unless byte 0 of slot 3 is set
  for:
  - what
- id: no1271
  bytecode: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in this code
  for:
  - what
- id: nolegacy
  bytecode: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in this code
  for:
  - what
- id: no1271-mod
  bytecode: '0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the first module
  for:
  - what
- id: no1271-mod2
  bytecode: '0xc434d3269317412cae5f7303ceb49b7e895f035d'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the second module
  for:
  - what
- id: module
  bytecode: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  has: 734bb6e10b1b37f1572af6329959d8b2d2b09d468d
  says: the code holds the module address as a constant
  for:
  - evidence-2
- id: dcall
  bytecode: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  has: 602081519101845af4
  says: the code forwards to the module by DELEGATECALL
  for:
  - evidence-2
- id: rot
  bytecode: '0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d'
  has: 610100600160a81b031990911660089190911b610100600160a81b031617600355
  says: the module writes a new address into slot 3 bits 8 to 167, where the key is kept
  for:
  - evidence-2
  - justification
- id: keynonce
  nonce: '0xea2970db2b17330bf317b96acef2b35889404d54'
  is: 0
  says: the stored key's account has never sent a transaction
  for:
  - what
- id: whitelist
  storage: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  slot: '0x2c280ffa4287c6a236433b43eebc1e87fc8ca74e66fef6dfe5e640a60f2fef11'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the borrower 0xc7f5 is an allowed target (slot 2 mapping)
  for:
  - what
- id: slot0
  storage: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  slot: 0
  is: '0x0000000000000000000000c7f5ac1d3a745222f3613496a787d34f2520f06c00'
  says: slot 0 holds the borrower and a clear low byte, which would otherwise restrict tier-2 calls
  for:
  - what
- id: frozen
  call: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  fn: frozen()(bool)
  is: false
  says: the account is not frozen
  for:
  - what
- id: devices
  call: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  fn: deviceCount()(uint256)
  is: 4
  says: four devices are registered
  for:
  - what
- id: init-closed
  bytecode: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  has: 3cb2ae7f976001600160a01b03163303612ca9576003549060ff8216612c9b57
  says: the initializer requires the caller to be factory 0xf68d and the slot 3 flag to be unset
  for:
  - what
- id: forward
  bytecode: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  has: 5b60ff16600d8110159081613526575b50156135095761350673c434d3269317412cae5f7303ceb49b7e895f035d
  says: kinds below 13 (and above 19) are forwarded to module 0x4bb6, kinds 13 to 19 to 0xc434
  for:
  - evidence-2
  - justification
- id: kind5
  bytecode: '0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d'
  has: 5b600460ff6101a05116149182801561137e575b1561126d575050156111a257
  says: action kinds 4 and 5 branch here, and kind 5 jumps to the slot 3 writer at 0x11a2
  for:
  - evidence-2
  - justification
- id: kms-flag
  bytecode: '0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d'
  has: 6107516101a051612fc9565b1591
  says: the module sets a flag to the negation of the kind test at 0x2fc9
  for:
  - evidence-2
  - justification
- id: kms-kinds
  bytecode: '0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d'
  has: 5b60ff1660078114908115613032575b8115613027575b811561301c575b8115613011575b8115613006575b8115612ffe575090565b601391501490565b601281149150612ff4565b600e81149150612fed565b600d81149150612fe6565b600981149150612fdf565b600881149150612fd856
  says: the kind test at 0x2fc9 is true only for kinds 7, 8, 9, 13, 18 and 19
  for:
  - evidence-2
  - justification
- id: kms-branch
  bytecode: '0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d'
  has: 156113e457610b0b9150466001036113d95761ffff6103845b16906129b4565b42116113ca57
  says: 'flag clear: jump to the stored-key co-signature at 0x13e4; flag set: latest approval within 900 s (0x384)
    on mainnet'
  for:
  - evidence-2
  - justification
- id: kms-cosign
  bytecode: '0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d'
  has: 5b60035460081c6001600160a01b03908116911614610b1257
  says: the co-signature branch compares the recovered address with the key in slot 3
  for:
  - notes
- id: key-before
  storage: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  slot: 3
  at: 26364964
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: slot 3 was empty the block before the deployment
  for:
  - notes
- id: key-set
  storage: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  slot: 3
  at: 26364965
  is: '0x0000000000000000000000ea2970db2b17330bf317b96acef2b35889404d5401'
  says: slot 3 holds the key from the deployment block on
  for:
  - notes
- id: deploy-tx
  tx: '0x6c9a863561f11ae990b8d1674c93705aa19f325c5959e4b471221e590f2be911'
  to: '0xf68d7fad010c7e7d9ba134943c67243cb2ae7f97'
  ok: true
  says: the deployment transaction through the factory, the only one in that block range to call this account
  for:
  - notes
- id: no-rotation
  logs: '0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68'
  topic: '0xfd1d2a24365a53ea9151ca088ac18cb7a6f1efaed4cb455d48f3c2fa73974ef1'
  from: 26364965
  count: 0
  says: this address emitted no key-change event from its deployment to the block
  for:
  - notes
- id: rotate-event
  bytecode: '0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d'
  has: 7ffd1d2a24365a53ea9151ca088ac18cb7a6f1efaed4cb455d48f3c2fa73974ef15f80a3
  says: the module emits this event right before writing a new key into slot 3
  for:
  - notes
- id: rebal-check
  bytecode: '0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d'
  has: 6301d22ccd60e01b
  says: the key change reads the borrower's rebalancer() to compare with the new key
  for:
  - notes
- id: br-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc7f5ac1d3a745222f3613496a787d34f2520f06c'
  is: 0
  says: the borrower holds no ETH
  for:
  - notes
- id: br-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7f5ac1d3a745222f3613496a787d34f2520f06c'
  is: 0
  says: the borrower holds no wstETH
  for:
  - notes
- id: br-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7f5ac1d3a745222f3613496a787d34f2520f06c'
  is: 0
  says: the borrower holds no WETH
  for:
  - notes
- id: br-aethwsteth
  call: '0x0b925ed163218f6662a35e0f0371ac234f9e9371'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7f5ac1d3a745222f3613496a787d34f2520f06c'
  is: 0
  says: the borrower holds no aEthwstETH
  for:
  - notes
- id: br-aethweth
  call: '0x4d5f47fa6a74757f35c14fd3a6ef8e3c9bc514e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7f5ac1d3a745222f3613496a787d34f2520f06c'
  is: 0
  says: the borrower holds no aEthWETH
  for:
  - notes
- id: br-spwsteth
  call: '0x12b54025c112aa61face2cdb7118740875a566e9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7f5ac1d3a745222f3613496a787d34f2520f06c'
  is: 0
  says: the borrower holds no spwstETH
  for:
  - notes
- id: br-spweth
  call: '0x59cd1c87501baa753d0b5b5ab5d8416a45cd71db'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7f5ac1d3a745222f3613496a787d34f2520f06c'
  is: 0
  says: the borrower holds no spWETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b9c6d2fd, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the card must say in words that the signed path is live. Flag set, borrower whitelisted,
    slot 0 low byte clear, not frozen, 4 devices, initializer closed; no signed call has run since the account''s
    deployment.; setter (open): whether the kind-5 key change needs the current key''s co-signature is not settled;
    the module chooses the key check or a 900-second window inside its device loop. It does not change the pattern.
    (the card was edited after this answer)'
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified account: it checks an ECDSA signature against the key in slot 3, with no ERC-1271 path;
    its module''s kind-5 action writes a new key with device approvals and no co-signature from the old key (bytecode
    at 0x0746, 0x0aec, 0x13e4). Candidate INFORMATIONAL PQ-17, live: key and flag set, borrower allowed, not frozen,
    four devices. Refuter objection (live not stated) resolved; key history from XATU storage diffs and a 10,000-block-window
    log scan (no rotation since deployment); borrower 0xc7f5 holds nothing at the block. Open: who holds the key,
    and whose money will be at stake.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passed at the block: ecrecover compared with the key in slot 3, no 1271 selector, module kind 5 rewrites slot 3 without the key; path live (flag set, not frozen, 4 devices)"
  claims: "9880b725095d05f7cab9c7658d347f7e66fc05a2afccec053fcf59de5dd77ab5"
related: []
---

## What happens

This account checks one stored key's ECDSA signature before several signed calls, with no ERC-1271 path. At the block that path is live: key and flag set, borrower allowed, not frozen, four devices. If the key's account takes real code, those calls fail; an EIP-7702 delegation still works.

## Evidence

- [Its bytecode](https://etherscan.io/address/0xb9c6d2fd321a899de14e71ae8abeb0da0fef5f68#code) calls the ECDSA precompile and compares the result with the key kept in storage slot 3.
- [Its module](https://etherscan.io/address/0x4bb6e10b1b37f1572af6329959d8b2d2b09d468d#code), run by delegate call, writes a new key into that slot on device approvals and a queued delay, without the old key.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly. A routine (0x412a) splits a 65-byte signature, calls the ecrecover precompile with all gas (0x425e) and requires the result to equal the address in slot 3 shifted by 8 bits (0x414b), else it reverts. It is reached from 0xa2c3ef36 (tier-2 selectors, then a CALL to an allowed target) and 0xb0b40b51. Byte 0 of slot 3 is a flag the signed functions require. Selector 0x58bfed8f is forwarded by DELEGATECALL to module 0x4bb6e10b for kinds below 13. There it records device approvals checked by the external verifier and counts approving devices against the threshold. A flag set at 0x0746 is ISZERO of the test at 0x2fc9, true only for kinds 7, 8, 9, 13, 18 and 19. At 0x0aec, with the flag clear the stored key must co-sign (0x13e4 to 0x1487, else error 0xde689150); with it set, as for kind 5, the latest device approval must be at most 900 seconds old (0x0afe to 0x0b11). Kind 5 then needs a queued entry past its delay and within 7 days and a new key other than the borrower's rebalancer(), emits an event with the old and new key and writes slot 3 bits 8 to 167 (0x11a2 to 0x1234). Slot 3 was written once, in deployment transaction 0x6c9a8635 (sent by 0x1ad0583c through factory 0xf68d7fad, the key an argument of the call).

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent from this code and both modules, and 0x20c13b0b from this code.
- Ruled out: the key already having code: it has no code and nonce 0 at the block.
- Ruled out: a fixed gas amount: the precompile call passes GAS.
- Ruled out: the stored key co-signing its own replacement: that branch runs only for kinds 7, 8, 9, 13, 18 and 19, not kind 5.
- Ruled out: a closed path: flag set, borrower allowed, slot 0 low byte clear, not frozen, four devices, initializer closed.
- Ruled out: a key already rotated: slot 3 was empty before the deployment block and holds the same key at the block, with no key-change event in between.

### Questions

- Who holds the key 0xea2970db2b17330bf317b96acef2b35889404d54 (the getter matches the name kmsSigner(), a lead only), and so whom the action should address? It was written once, in the deployment transaction, from an argument of the factory call; the holder is not established.
- Whose money the signed calls move: at the block the borrower 0xc7f5ac1d3a745222f3613496a787d34f2520f06c holds no ETH, wstETH, WETH, aEthwstETH, aEthWETH, spwstETH or spWETH, and who will deposit into it is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
