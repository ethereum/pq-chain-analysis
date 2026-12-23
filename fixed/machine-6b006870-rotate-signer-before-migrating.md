---
id: machine-6b006870-rotate-signer-before-migrating
format: 2
title: A vault's share accounting stalls if a report signer's key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: the forwarder''s owner can replace the signer set by a plain call.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b006870c83b1cd49e766ac9209f8d68763df721'
  name: Machine
  code: verified
  code_url: https://etherscan.io/address/0x6a759cae19aa25b41237089eb0bbbc4473bfb996#code
  proxy_of: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0fcefa3f1047f35521a49cd8b06fabd588665d7f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Rotate any oracle-network signer key whose account will take real code before it does, with setConfig on
  the forwarder.
evidence_level: executed
checks:
- id: fwd-ecrecover-bytes
  bytecode: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  has: '0x6000600186848460408181106105f7'
  says: the forwarder's report() builds (hash, v, r, s) and calls the ecrecover precompile
  for:
  - evidence-2
- id: fwd-signer-eoa
  code: '0x4d7d71c7e584cfa1f5c06275e5d283b9d3176924'
  is: empty
  says: a configured signer of that set has no code — an EOA key, the kind whose account can take real code
  for:
  - what
- id: fwd-not-proxy
  storage: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: 'the forwarder''s EIP-1967 implementation slot is empty: the deployed code itself runs, so its report()
    logic is what executes'
  for:
  - notes
- id: sib-selector
  bytecode: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  has: '0x5ffdf691'
  says: the row's claimed selector is present in the sibling implementation's code — the mis-scan target, not the
    code this proxy runs
  for:
  - notes
- id: sib-wormhole
  bytecode: '0xebcf4e782f06f36a1568867ad6951addc72ce060'
  has: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  says: the Wormhole core's address is present in the sibling implementation's code
  for:
  - notes
- id: impl-code
  code: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  is: contract
  bytes: 22597
  says: the implementation the proxy runs is a 22,597-byte contract
  for:
  - notes
- id: lib-code
  code: '0x9913685acda266d44a32ec1d9262435a0f891ea3'
  is: contract
  bytes: 6910
  says: the library all six of the implementation's DELEGATECALLs target is a 6,910-byte contract
  for:
  - notes
- id: owner-contract
  code: '0x4044a864754760c37200e3a76d1953512ee18da8'
  is: contract
  says: the forwarder's owner is a contract with code, able to call setConfig
  for:
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x4044a864754760c37200e3a76d1953512ee18da8'
  min: 1
  says: the forwarder's owner has sent a transaction
  for:
  - notes
- id: beacon-slot
  storage: '0x6b006870c83b1cd49e766ac9209f8d68763df721'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x5c680ec39bafe8524f3c2fa9d5f6d65f09bd7333'
  says: the proxy's ERC-1967 beacon slot names beacon 0x5c680ec3 at the block
  for:
  - notes
- id: beacon-impl
  call: '0x5c680ec39bafe8524f3c2fa9d5f6d65f09bd7333'
  fn: implementation()(address)
  is: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  says: the beacon serves Machine implementation 0x6a759cae at the block
  for:
  - notes
- id: impl-no-row-selector
  selector: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  fn: updateSpokeCaliberAccountingData(bytes,(bytes32,bytes32,uint8,uint8)[])
  absent: true
  says: the function the row claims, selector 0x5ffdf691, is not in the deployed code
  for:
  - notes
- id: impl-no-wormhole
  bytecode: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  has: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  absent: true
  says: the Wormhole core's address appears nowhere in the implementation's code
  for:
  - notes
- id: impl-no-ecrecover-shape
  bytecode: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  has: '0x60015afa'
  absent: true
  says: no PUSH1 0x01, GAS, STATICCALL sequence — the shape a compiled ecrecover call takes — sits anywhere in the
    implementation
  for:
  - notes
- id: impl-no-precompile-push
  bytecode: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  has: '0x730000000000000000000000000000000000000001'
  absent: true
  says: no PUSH20 of the ecrecover precompile's address sits anywhere in the implementation
  for:
  - notes
- id: lib-no-ecrecover-shape
  bytecode: '0x9913685acda266d44a32ec1d9262435a0f891ea3'
  has: '0x60015afa'
  absent: true
  says: no PUSH1 0x01, GAS, STATICCALL sequence sits anywhere in the linked library
  for:
  - notes
- id: lib-no-precompile-push
  bytecode: '0x9913685acda266d44a32ec1d9262435a0f891ea3'
  has: '0x730000000000000000000000000000000000000001'
  absent: true
  says: no PUSH20 of the ecrecover precompile's address sits anywhere in the linked library
  for:
  - notes
- id: src-machine
  source: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  file: src/machine/Machine.sol
  lines:
  - 497
  - 503
  has: if (sender == creForwarder)
  says: the vault accepts a report only from its stored CRE forwarder or the security council
  for:
  - evidence-1
  - what
- id: src-stale-gate
  source: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  file: src/libraries/MachineUtils.sol
  lines:
  - 262
  - 266
  has: revert Errors.CaliberAccountingStale(chainId);
  says: _getTotalAum, which updateTotalAum runs, reverts when a non-disabled spoke caliber's snapshot is older than
    the caliber-staleness threshold
  for:
  - evidence-1
  - what
  - whose
- id: src-snapshot-write
  source: '0x6a759cae19aa25b41237089eb0bbbc4473bfb996'
  file: src/libraries/MachineUtils.sol
  lines:
  - 223
  - 225
  has: caliberData.netAum = snapshot.netAum
  says: the spoke caliber's netAum and timestamp are written only from a report snapshot; onReport is the external
    entry that reaches this
  for:
  - notes
- id: threshold-28800
  call: '0x6b006870c83b1cd49e766ac9209f8d68763df721'
  fn: caliberStaleThreshold()(uint256)
  is: '28800'
  says: the vault's staleness threshold is 28,800 seconds (eight hours), read through the proxy
  for:
  - evidence-1
- id: wfids-two
  storage: '0x6b006870c83b1cd49e766ac9209f8d68763df721'
  slot: '0xb63b6c1855ef12c3ce1467dc59d74e167a3a4f63f2ecef0203e34e2727af1300'
  is: '2'
  says: the vault's authorized report-workflow set holds two workflow IDs
  for:
  - evidence-1
- id: aum-time
  call: '0x6b006870c83b1cd49e766ac9209f8d68763df721'
  fn: lastGlobalAccountingTime()(uint256)
  is: '1794939755'
  says: the vault's accounting last ran about 29,724 seconds before the pinned block, near its eight-hour threshold
  for:
  - whose
- id: fwd-cre-gate
  call: '0x6b006870c83b1cd49e766ac9209f8d68763df721'
  fn: creForwarder()(address)
  is: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  says: the immutable the vault's report gate trusts is the CRE forwarder 0x0b93082d, read through the proxy
  for:
  - what
- id: fwd-code
  code: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  is: contract
  bytes: 8591
  says: the CRE forwarder is an 8,591-byte contract (typeAndVersion 'KeystoneForwarder 1.0.0')
  for:
  - notes
- id: fwd-config-f
  storage: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  slot: '0xe351a5cbff13aa690e6c5e09622b10f37e949da40355130f360bd033daa2c18f'
  is: '3'
  says: the forwarder's config sets f=3, so reports need four signatures from the stored signer set
  for:
  - evidence-2
  - what
- id: fwd-config-signers
  storage: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  slot: '0xe351a5cbff13aa690e6c5e09622b10f37e949da40355130f360bd033daa2c190'
  is: '10'
  says: 'that config''s signer array holds ten addresses: the stored signer set is live, not empty'
  for:
  - action
  - evidence-3
  - what
- id: fwd-ecrecover-probe
  call: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  data: '0x112895650000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000006d000000000000000000000000000000000000000000000000000000000000000000000000000000000100000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xbf18af4300000000000000000000000000000000000000000000000000000000000000'
  says: a probe report with four junk signatures reverts InvalidSigner, so the deployed code runs its recover loop
  for:
  - evidence-2
  - what
- id: fwd-setconfig-owner
  call: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  data: '0xee59d26c000000000000000000000000000000000000000000000000000000000000006300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Only callable by owner
  says: setConfig — the only writer of the signer set — reverts for a non-owner, so the DON signer set is replaced
    only by the forwarder's owner
  for:
  - action
  - evidence-3
  - justification
  - what
- id: fwd-owner
  call: '0x0b93082d9b3c7c97facd250082899bacf3af3885'
  fn: owner()(address)
  is: '0x4044a864754760c37200e3a76d1953512ee18da8'
  says: the forwarder's owner, the only account its setConfig accepts
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ref-keystone-src
  ref: https://raw.githubusercontent.com/smartcontractkit/chainlink-evm/b6427ea1f4847d640abdf24dbd6c6f01d7799d59/contracts/cre/src/v1/KeystoneForwarder.sol
  says: 'the forwarder''s published source matches the deployed code: report() recovers f+1 signatures against the
    stored set'
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b006870-2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: disproof: ''no stored signer set whose keys break anything when a signer''s account takes real
    code'' is wrong for the live path — the vault''s onReport gate (Machine.sol 497-503) trusts the CRE forwarder
    0x0b93082d, whose deployed report() recovers f+1 signatures with the ecrecover precompile against a stored 4-of-10
    DON signer set of EOAs (config DON 1, version 1: f=3, probed on chain), replaceable only by the forwarder''s
    owner via setConfig.; disproof: the accounting paths do depend on that signa (the card was edited after this
    answer)'
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A live share vault (about 1.65M in DUSD shares) behind a beacon proxy prices itself from reports
    its gate accepts only from a CRE report forwarder; the forwarder''s report() recovers four signatures with ecrecover
    against a stored ten-address oracle-network signer set, and the vault''s accounting reverts when a snapshot
    passes its eight-hour threshold. PQ-17, INFORMATIONAL: a migration notice with no unfixed reason — the signer
    set is replaced only by the forwarder''s owner with a plain setConfig call, so the amended text covers the contract
    and the card is on the sweep''s path to fixed/. The author proposed removal on the census''s claimed mechanism
    (a Wormhole guardian check) being absent from the deployed code; the first refuter confirmed that disproof,
    but the second refuter found the live forwarder dependency (the census''s selector and Wormhole core sit in
    a sibling implementation, so the census mis-scanned the proxy), and per the loop I corrected the draft into
    this card from the second refuter''s facts and checks. The model check accepted.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the vault gates reports on the CRE forwarder, whose deployed report() recovers four signatures against a live ten-address set with ecrecover, the probe call reproduces the recover loop, the vault's accounting reverts past the eight-hour threshold with the last run hours before the pin, and the owner-gated setConfig is the only writer, so the owner-replaceable key set supports the covered reading with no unfixed"
  claims: "84cbce55e4eaaf1aeaf767ad032e3e996befa3cc6da0bd44d8385cd94be5efbc"
related: []
---

## What happens

A share vault prices itself from reports its gate accepts only from a report forwarder, which checks each report against ten stored oracle keys and needs four. If one key's account takes real code, reports stop recovering and the vault's accounting stalls until the forwarder's owner rotates the set.

## Evidence

- The [vault](https://etherscan.io/address/0x6b006870c83b1cd49e766ac9209f8d68763df721#code) gates reports on the forwarder address it stores, and its accounting reverts when a report snapshot is older than eight hours.
- The [forwarder](https://etherscan.io/address/0x0b93082d9b3c7c97facd250082899bacf3af3885#code) recovers each of the four signatures with ecrecover against its stored signer set; a probe call reverted InvalidSigner, past every count gate.
- The [forwarder's deployed code](https://etherscan.io/address/0x0b93082d9b3c7c97facd250082899bacf3af3885#code) holds a live signer set of ten addresses; only its owner can replace it with setConfig.

## Reviewer notes

### Mechanism

The address is a live share vault behind a beacon proxy (implementation 22,597 bytes, verified). onReport accepts a report only from the immutable CRE forwarder 0x0b93082d9b3c7c97facd250082899bacf3af3885 (KeystoneForwarder 1.0.0) or the security council; the forwarder's report() recovers each of f+1 signatures with ecrecover against the stored signer set of its config (donId 1, version 1: f=3, ten signer addresses, all EOAs at the block) and delivers to receiver.onReport. The vault registers two CRE workflow IDs, and its accounting (updateTotalAum) reverts CaliberAccountingStale when a spoke snapshot is older than its 28,800-second threshold; the last accounting ran 29,724 seconds before the pinned block, so the reports are what keeps it alive. One migrated signer key therefore breaks every report until the forwarder's owner (0x4044a864754760c37200e3a76d1953512ee18da8, a contract with code) calls setConfig. The census's claimed selector 0x5ffdf691 and Wormhole core belong to the sibling implementation 0xebcf4e78, not to the code this proxy runs.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the census's claimed mechanism: the row's selector 0x5ffdf691 and the Wormhole core appear nowhere in the deployed implementation or its library; they sit in the sibling implementation 0xebcf4e78, so the census mis-scanned the proxy.
- Ruled out: the vault's own code recovering a signature: no ecrecover call shape or precompile push sits in the implementation or its library; its gates are caller checks.
- Ruled out: the forwarder verifying through another account with code: its implementation slot is empty, so its deployed report() is what runs.
- Ruled out: the path being closed or idle: the signer set is live (ten addresses), the vault's workflow IDs are registered, and the last accounting ran hours before the pinned block.
- Ruled out: the signer set having no replaceable writer: setConfig, gated onlyOwner, is the only writer of the set, and the owner is a contract with code.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
