---
id: contract-df011f5c-rotate-signer-before-migrating
format: 2
title: Bag owner must rotate each bag key before that key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: If a bag key's account takes real code, the bag's owner can't open the bag or rotate the key, or make it
  vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  code: bytecode
  code_url: https://etherscan.io/address/0xdf011f5cff95818ef48501a9b0757831756a1490#code
  copies: 2
  family: f03c51c0ec5f71e329fea3136d42b36c
  upgradeable: 'no'
  admin: '0xb305d06bb2c433143a44e908012f8749fc239418'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Rotate each bag key with rotateBvgsKey, as the bag owner with the current key's signature, before that key's
  account takes real code.
evidence_level: bytecode
checks:
- id: unbag-sim
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  data: '0x038592050000000000000000000000000000000000000000000000000000000000000000ea4778c212f22a7559be77cc66dd4b990d804e424ae2af10252946f843da742d000000000000000000000000000000000000000000000000000000000000010000000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000993bde7214f7428adce225b18709873f1b82a19f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000419a58b2c88b57e61f876f7975927a485cde21e7edd72461dd50c39003e3c7b74b57eff0fd5bba2704cf551adbea277998269ecf63f783bf6f7e72b03edfba29761b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  override:
    '0xdf011f5cff95818ef48501a9b0757831756a1490':
      stateDiff:
        '0xf4803e074bd026baaf6ed2e288c9515f68c72fb7216eebdd7cae1718a53ec376': '0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  is: 0x
  says: with bag 0's key replaced by a test key in the call's state, unbagERC20 from the bag owner signed by that
    test key succeeds
  for:
  - evidence-1
  - what
- id: unbag-real
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  data: '0x038592050000000000000000000000000000000000000000000000000000000000000000ea4778c212f22a7559be77cc66dd4b990d804e424ae2af10252946f843da742d000000000000000000000000000000000000000000000000000000000000010000000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000993bde7214f7428adce225b18709873f1b82a19f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000419a58b2c88b57e61f876f7975927a485cde21e7edd72461dd50c39003e3c7b74b57eff0fd5bba2704cf551adbea277998269ecf63f783bf6f7e72b03edfba29761b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  reverts_with: '0x8baa579f'
  says: the same unbagERC20 call against the real state reverts with InvalidSignature(), as the test key is not
    bag 0's key
  for:
  - evidence-1
  - what
- id: unbag-admin
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  data: '0x038592050000000000000000000000000000000000000000000000000000000000000000ea4778c212f22a7559be77cc66dd4b990d804e424ae2af10252946f843da742d000000000000000000000000000000000000000000000000000000000000010000000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000993bde7214f7428adce225b18709873f1b82a19f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000419a58b2c88b57e61f876f7975927a485cde21e7edd72461dd50c39003e3c7b74b57eff0fd5bba2704cf551adbea277998269ecf63f783bf6f7e72b03edfba29761b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb305d06bb2c433143a44e908012f8749fc239418'
  override:
    '0xdf011f5cff95818ef48501a9b0757831756a1490':
      stateDiff:
        '0xf4803e074bd026baaf6ed2e288c9515f68c72fb7216eebdd7cae1718a53ec376': '0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  reverts_with: '0x30cd7471'
  says: the same signed unbagERC20 call sent by the contract owner reverts with NotOwner()
  for:
  - what
- id: rot-sim
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  data: '0x14032cfe000000000000000000000000000000000000000000000000000000000000000018bef705a3814f311f1d91fa31ac831627cb0669ff313dab268598e18e9acd1300000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000004155b4fdfa285226a9287b1b95123db9b6b6cddc9788737cc7612740d9ba00129c2557c743f30e31a8fb06a8f456fab1fbf9f99b15f67ea6c8d0d9e53062121f161c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  override:
    '0xdf011f5cff95818ef48501a9b0757831756a1490':
      stateDiff:
        '0xf4803e074bd026baaf6ed2e288c9515f68c72fb7216eebdd7cae1718a53ec376': '0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  is: 0x
  says: with bag 0's key replaced by a test key in the call's state, rotateBvgsKey from the bag owner signed by
    that test key succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rot-real
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  data: '0x14032cfe000000000000000000000000000000000000000000000000000000000000000018bef705a3814f311f1d91fa31ac831627cb0669ff313dab268598e18e9acd1300000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000004155b4fdfa285226a9287b1b95123db9b6b6cddc9788737cc7612740d9ba00129c2557c743f30e31a8fb06a8f456fab1fbf9f99b15f67ea6c8d0d9e53062121f161c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  reverts_with: '0x8baa579f'
  says: the same rotateBvgsKey call against the real state reverts with InvalidSignature()
  for:
  - evidence-2
  - justification
  - what
- id: rot-admin
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  data: '0x14032cfe000000000000000000000000000000000000000000000000000000000000000018bef705a3814f311f1d91fa31ac831627cb0669ff313dab268598e18e9acd1300000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000004155b4fdfa285226a9287b1b95123db9b6b6cddc9788737cc7612740d9ba00129c2557c743f30e31a8fb06a8f456fab1fbf9f99b15f67ea6c8d0d9e53062121f161c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb305d06bb2c433143a44e908012f8749fc239418'
  override:
    '0xdf011f5cff95818ef48501a9b0757831756a1490':
      stateDiff:
        '0xf4803e074bd026baaf6ed2e288c9515f68c72fb7216eebdd7cae1718a53ec376': '0x000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c'
  reverts_with: '0x30cd7471'
  says: the same signed rotateBvgsKey call sent by the contract owner reverts with NotOwner()
  for:
  - evidence-2
- id: rot-write
  bytecode: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  has: 60018201936001600160a01b038086541691160361072a57612716906139f4565b90558061274b575b50507f984cbcf5
  says: code that compares the recovered address with the stored key word, jumps to InvalidSignature on a mismatch,
    then adds 1 to the nonce
  for:
  - what
- id: rot-store
  bytecode: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  has: 5b7fffffffffffffffffffffffff0000000000000000000000000000000000000000825416179055828061271e
  says: the runtime code holds the sequence that writes a new address into the low 20 bytes of a stored word, then
    jumps back into rotateBvgsKey
  for:
  - action
  - what
- id: unbag-write
  bytecode: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  has: 5b6001600160a01b038060018501541691160361072a57613272906139f4565b9055
  says: code in unbagERC20 that compares the recovered address with stored key word 1, then adds 1 to the nonce
    and stores it
  for:
  - what
- id: mint-nonce
  bytecode: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  has: 5b9060016001600160a01b03809260405194614228
  says: the runtime code holds the sequence that pushes 1 before building a new bag's record
  for:
  - what
- id: key0
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  is: '0x0a82d47bf75e6a9efb3a43f90d0a1a7c3974cea8'
  says: bag 0's stored key
  for:
  - evidence-3
- id: key1
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 1
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  is: '0xc1b2e79ee667decbb715378a40e55bdc5a70cafb'
  says: bag 1's stored key
  for:
  - evidence-3
- id: key0-code
  code: '0x0a82d47bf75e6a9efb3a43f90d0a1a7c3974cea8'
  is: empty
  says: bag 0's key has no code
  for:
  - evidence-3
- id: key1-code
  code: '0xc1b2e79ee667decbb715378a40e55bdc5a70cafb'
  is: empty
  says: bag 1's key has no code
  for:
  - evidence-3
- id: key0-nonce
  nonce: '0x0a82d47bf75e6a9efb3a43f90d0a1a7c3974cea8'
  is: 0
  says: bag 0's key has sent no transaction
  for:
  - evidence-3
- id: key1-nonce
  nonce: '0xc1b2e79ee667decbb715378a40e55bdc5a70cafb'
  is: 0
  says: bag 1's key has sent no transaction
  for:
  - evidence-3
- id: nonce0
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: getNonce(uint256)(uint256)
  args:
  - 0
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  is: 1
  says: bag 0's nonce is 1
  for:
  - what
- id: nonce1
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: getNonce(uint256)(uint256)
  args:
  - 1
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  is: 1
  says: bag 1's nonce is 1
  for:
  - what
- id: owner0
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: ownerOf(uint256)(address)
  args:
  - 0
  is: '0x993bde7214f7428adce225b18709873f1b82a19f'
  says: the owner of bag 0
  for:
  - action
  - evidence-1
  - justification
  - whose
- id: owner1
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0x993bde7214f7428adce225b18709873f1b82a19f'
  says: the owner of bag 1
  for:
  - action
  - justification
- id: supply
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: totalSupply()(uint256)
  is: 2
  says: two bags exist
  for:
  - what
- id: notransfer
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0x993bde7214f7428adce225b18709873f1b82a19f'
  - '0xb305d06bb2c433143a44e908012f8749fc239418'
  - 0
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  reverts_with: '0x8574adcf'
  says: a transfer of bag 0 by its owner reverts with TransfersDisabled()
  for:
  - what
- id: admin
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: owner()(address)
  is: '0xb305d06bb2c433143a44e908012f8749fc239418'
  says: the contract owner
  for:
  - evidence-2
  - whose
- id: no1271
  selector: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no isValidSignature selector
  for:
  - what
- id: allgas
  bytecode: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  has: 60015afa
  says: the runtime code calls precompile 1 with all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - notes
- id: bag0
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  data: '0x34b250290000000000000000000000000000000000000000000000000000000000000000'
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000005f5e1000000000000000000000000000000000000000000000000000000000000000000'
  says: getFullBag(0) returns one ERC-20 entry, SHIB 0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce, amount 100,000,000
  for:
  - whose
- id: shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf011f5cff95818ef48501a9b0757831756a1490'
  is: 100000000
  says: the contract's SHIB balance
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf011f5cff95818ef48501a9b0757831756a1490'
  is: 1
  says: the contract's USDT balance
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdf011f5cff95818ef48501a9b0757831756a1490'
  is: 0
  says: the contract's ETH balance
  for:
  - notes
- id: tx1
  tx: '0x855dd2dc915522e1d2955ae02c128459a0b65f155196ffb9e60efade0467c0ad'
  to: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  ok: true
  says: a successful bagERC20 transaction to the contract
  for:
  - notes
- id: tx2
  tx: '0x25d82631477551266d5eb8e3b6ea8b0952812aca3a7d2e0faf6ad466cc1e771e'
  to: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  ok: true
  says: a successful bagERC20 transaction to the contract
  for:
  - notes
- id: bagging0
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  data: '0x4126614d000000000000000000000000993bde7214f7428adce225b18709873f1b82a19f0000000000000000000000000a82d47bf75e6a9efb3a43f90d0a1a7c3974cea800000000000000000000000095ad61b0a150d79219dcf64e1e6cc01f0b64c4ce0000000000000000000000000000000000000000000000000000000005f5e100b9e8661f23080e49a19e29ce017b8ecb7571be97a6dfaa7a897f7aa3845646f7'
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  at: 22448178
  is: 0x
  says: one block before bag 0 was made, the owner's bagERC20 call, which names 0x0a82d47b as the bag's key, succeeds
  for:
  - notes
- id: bagged0
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 0
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  at: 22448179
  is: '0x0a82d47bf75e6a9efb3a43f90d0a1a7c3974cea8'
  says: right after it, bag 0's stored key is the one that call named
  for:
  - notes
- id: bagging1
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  data: '0x4126614d000000000000000000000000993bde7214f7428adce225b18709873f1b82a19f000000000000000000000000c1b2e79ee667decbb715378a40e55bdc5a70cafb000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001f956a0fa0fe38c9afd0355005b7521fd3ce3750e1841c3851c426fa59198bf59'
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  at: 22491442
  is: 0x
  says: one block before bag 1 was made, the owner's bagERC20 call, which names 0xc1b2e79e as the bag's key, succeeds
  for:
  - notes
- id: bagged1
  call: '0xdf011f5cff95818ef48501a9b0757831756a1490'
  fn: getActiveBvgsPublicKeyForToken(uint256)(address)
  args:
  - 1
  from: '0x993bde7214f7428adce225b18709873f1b82a19f'
  at: 22491443
  is: '0xc1b2e79ee667decbb715378a40e55bdc5a70cafb'
  says: right after it, bag 1's stored key is the one that call named
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df011f5c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: two bags each need the owner''s call plus one stored
    ECDSA key, rotatable with the current key''s signature; funds-locked. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "f95a49843688bd953d09fb4eb0874f1ba09437d815d494b59cd728d244ba75ce"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Holds as a candidate: each unbag and rotate needs the stored key's signature in the owner's own call; the owner loses and nothing shows it holds the key. The bagging calls now re-run."
  claims: "f2067e72a25181fda058b7d0e101316c3607ff9bf408737a7abe67f973164cd6"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims backed: unbag/rotate need the stored key (unbag-real, rot-real, sims), contract owner refused NotOwner, keys codeless with nonce 0, bags at nonce 1; who holds the keys is an open Question"
  claims: "133a36aed9431d7e2b23570919e9d326eac00948f312e34ff7f02cd01fe303b5"
related: []
---

## What happens

A bag's owner gets its tokens out only with an ECDSA signature of the bag's stored key. If that key's account takes real code, the owner can neither open the bag nor change the key, and can't make the key vouch. The owner can rotate it first. Dormant: both bags keep their first nonce.

## Evidence

- [unbagERC20](https://etherscan.io/address/0xdf011f5cff95818ef48501a9b0757831756a1490#code) from the bag owner 0x993bde7214f7428adce225b18709873f1b82a19f fails with InvalidSignature unless the bag's stored key signs.
- [rotateBvgsKey](https://etherscan.io/address/0xdf011f5cff95818ef48501a9b0757831756a1490#code) works for the bag owner with the current key's signature, and fails for the contract owner 0xb305d06bb2c433143a44e908012f8749fc239418.
- The bag keys [0x0a82d47bf75e6a9efb3a43f90d0a1a7c3974cea8](https://etherscan.io/address/0x0a82d47bf75e6a9efb3a43f90d0a1a7c3974cea8) and 0xc1b2e79ee667decbb715378a40e55bdc5a70cafb have no code and have sent no transaction.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. Each bag (token id) keeps a record at keccak(id, 15): word 0 a nonce (1 at mint), word 1 the bag key. unbagERC20 and rotateBvgsKey (read and simulated; other functions also take a signature and were not simulated) first require msg.sender == ownerOf(id), checks the deadline, rebuilds an EIP-712 digest (typehash 0x5fd4fde1..., id, nonce, an action number, a hash of the call's arguments and the caller), requires it to equal the digest passed in (else 0x8b56642d), recovers the signer with OpenZeppelin ECDSA (precompile 1, all gas forwarded) and requires it to equal word 1 (else InvalidSignature), then increments the nonce. rotateBvgsKey (action 0) then writes the new key into word 1 when it is not zero. Simulated with eth_call state overrides: with word 1 of bag 0 set to a test key, signed unbagERC20 and rotateBvgsKey calls from the bag owner succeed; from the contract owner they revert NotOwner. Transfers are disabled, so the bag owner cannot change. Each signed path needs the bag key's signature and the owner's own call. The owner sends that call and loses if the key's account takes real code, and nothing shows that the owner holds the key, so its vouch can't be counted on: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a bag key with code: the code has no isValidSignature selector and one recovery site, compared with word 1 only.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a contract-owner override: owner() 0xb305d06bb2c433143a44e908012f8749fc239418 gets NotOwner on the signed functions; its functions are setDefaultMetadataURI, transferOwnership and renounceOwnership.
- Ruled out: a signature another party relies on later: each signature is used in the call that checks it.
- Ruled out: the copy 0xe37dee3e1e3a18982e0f1dc3d83cb92b7f08bc0c runs the same family with its own state (three bags); it is its own row.
- Ruled out: isValidSignature dependents: it answers no isValidSignature, so no contract relies on such an answer.

### Questions

- Who holds each bag key: the bag owner itself, or a service that signs for it off chain? The chain shows that the owner's bagging call named the key (`bagging0`, `bagging1`), not who holds it. If the owner holds both, it can vouch, and `unfixed` goes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: #4609: `unfixed: third-party` after casparschwa's reading on #4280: naming a key does not show that the owner holds it. The claim that the owner named each key now has checks that re-run it.
- 2026-12-26: #5535: Part B: no check shows who holds each bag key, so it stays a candidate with that question.
