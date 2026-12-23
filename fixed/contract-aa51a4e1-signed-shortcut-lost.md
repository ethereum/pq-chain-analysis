---
id: contract-aa51a4e1-signed-shortcut-lost
format: 2
title: Manager-signed requests stop working if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The manager's signed request path stops if its account takes real code; a direct manager call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  code: bytecode
  code_url: https://etherscan.io/address/0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2#code
  proxy_of: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb503e11ca9de472ee52d051fcfff926adf73177a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use the direct manager request call once the manager's account takes real code; no key rotation is needed.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  says: the proxy's EIP-1967 implementation slot holds 0xa1358405
  for:
  - evidence-2
  - what
- id: impl-code
  code: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  is: contract
  bytes: 17498
  says: the implementation is 17,498 bytes of contract code
  for:
  - notes
- id: proxy-code
  code: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  is: contract
  bytes: 1542
  says: the proxy is a 1,542-byte contract
  for:
  - notes
- id: admin-slot
  storage: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000b503e11ca9de472ee52d051fcfff926adf73177a'
  says: the proxy's EIP-1967 admin is 0xb503e11c
  for:
  - notes
- id: admin-owner
  call: '0xb503e11ca9de472ee52d051fcfff926adf73177a'
  fn: owner()(address)
  is: '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  says: the ProxyAdmin's owner is 0xEdd5b79D4d27B12F1A0520f30d7cf196e82dC61b
  for:
  - notes
- id: init
  storage: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's Initializable slot reads 1 (initialized)
  for:
  - notes
- id: impl-init
  storage: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x000000000000000000000000000000000000000000000000ffffffffffffffff'
  says: the implementation's Initializable slot has initializers disabled
  for:
  - notes
- id: sel-request
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 6320ed1554
  says: the dispatcher contains selector 0x20ed1554
  for:
  - what
- id: ethsign
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes an Ethereum signed message prefix
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code runs OpenZeppelin ECDSA tryRecover's low-s check
  for:
  - evidence-1
  - what
- id: ecdsa-err
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: fce698f7
  says: the ECDSAInvalidSignatureLength error is compiled in
  for:
  - notes
- id: roleslot
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 511d0314ee32589a99ab73eccd900c257efd9224711c0e5aadda466017c07f6c
  says: the code looks the recovered address up at the manager-role mapping slot
  for:
  - evidence-1
  - what
- id: roleid
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: af290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c
  says: the manager role id constant is in the code
  for:
  - notes
- id: manager-id
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  fn: MANAGER()(bytes32)
  is: '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  says: MANAGER() returns the manager role id
  for:
  - evidence-1
  - what
- id: invalidsig
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 496e76616c6964207369676e6174757265
  says: the code has the Invalid signature revert string
  for:
  - notes
- id: no1271
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - notes
- id: no1271b
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - notes
- id: sig-bad
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  data: '0x20ed1554000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418bacac3e104793c99c9a16bdd3d72719af1806a647e8aa93a68871667962dfe11ed1186e2ab0356ce264e25bb108f2ffba4f776460d5dd634c1b4781712e4ea81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: a request with a signature from an account outside the role reverts Invalid signature
  for:
  - evidence-1
  - what
- id: sig-ok
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  data: '0x20ed1554000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418bacac3e104793c99c9a16bdd3d72719af1806a647e8aa93a68871667962dfe11ed1186e2ab0356ce264e25bb108f2ffba4f776460d5dd634c1b4781712e4ea81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2':
      stateDiff:
        '0x7c26375d0013bf404c4dda8f32894a121b2d63dac7a0be84169111b58d82c8da': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with the manager role slot set for the signer, the same request succeeds
  for:
  - what
- id: manager
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: true
  says: 0xEdd5b79D4d27B12F1A0520f30d7cf196e82dC61b holds the manager role at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: manager-slot
  storage: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  slot: '0x572a783005fb4675385ab25bf778e4aa85ec62bb933b024df906bee4b825cab0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the manager role slot for 0xEdd5b79D4d27B12F1A0520f30d7cf196e82dC61b reads 1
  for:
  - what
- id: eoa
  code: '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: empty
  says: 0xEdd5b79D4d27B12F1A0520f30d7cf196e82dC61b has no code at the block
  for:
  - evidence-3
  - what
- id: nonce
  nonce: '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: 311
  says: 0xEdd5b79D4d27B12F1A0520f30d7cf196e82dC61b has sent 311 transactions
  for:
  - evidence-3
  - what
- id: role-admin
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the manager role's admin is DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: grant-sel
  selector: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  fn: grantRole(bytes32,address)
  says: grantRole is in the implementation's compiled selectors
  for:
  - notes
- id: revoke-sel
  selector: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the implementation's compiled selectors
  for:
  - notes
- id: grant-guard
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  fn: grantRole(bytes32,address)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: '0xe2517d3f'
  says: grantRole refuses an account without the role's admin
  for:
  - notes
- id: revoke-guard
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  fn: revokeRole(bytes32,address)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: '0xe2517d3f'
  says: revokeRole refuses an account without the role's admin
  for:
  - notes
- id: grant-ok
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  from: '0x0000000000000000000000000000000000000003'
  override:
    '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2':
      stateDiff:
        '0xa3c8156d3d4156ccf26b3e50ea5fabed9692a3d761a9cbcc6227f1cc33ecec92': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a DEFAULT_ADMIN_ROLE holder in a hypothetical state grants the manager role
  data: '0x2f2ff15daf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c0000000000000000000000000000000000000000000000000000000000000002'
  for:
  - notes
- id: revoke-ok
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  from: '0x0000000000000000000000000000000000000003'
  override:
    '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2':
      stateDiff:
        '0xa3c8156d3d4156ccf26b3e50ea5fabed9692a3d761a9cbcc6227f1cc33ecec92': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a DEFAULT_ADMIN_ROLE holder in a hypothetical state revokes the manager role
  data: '0xd547741faf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c000000000000000000000000edd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  for:
  - notes
- id: init-slot
  storage: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy's Initializable slot reads 1 (initialized)
  for:
  - notes
- id: manager-role
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: true
  says: 0xEdd5 holds the MANAGER role at the block
  for:
  - notes
- id: manager-eoa
  code: '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: empty
  says: 0xEdd5 has no code at the block
  for:
  - notes
- id: manager-nonce
  nonce: '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: 311
  says: 0xEdd5 has sent 311 transactions
  for:
  - notes
- id: eip191
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the implementation has the Ethereum signed message prefix
  for:
  - notes
- id: ecdsa-low-s
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation has OpenZeppelin ECDSA's low-s bound
  for:
  - notes
- id: role-slot-const
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 511d0314ee32589a99ab73eccd900c257efd9224711c0e5aadda466017c07f6c
  says: the implementation has the MANAGER role's hasRole mapping slot
  for:
  - justification
- id: ecrecover-call
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (0x01) with all remaining gas
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is absent
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is absent
  for:
  - what
- id: user-check
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  data: '0x20ed1554000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000773594000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418bacac3e104793c99c9a16bdd3d72719af1806a647e8aa93a68871667962dfe11ed1186e2ab0356ce264e25bb108f2ffba4f776460d5dd634c1b4781712e4ea81b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: Invalid user argument
  says: the request function rejects a caller other than the request's user
  for:
  - notes
- id: admin-holder
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xcb25adc0a0e9c604816b4a402ddc75ad6d2fed23'
  is: true
  says: 0xcb25 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - notes
- id: grant-from-admin
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  data: '0x2f2ff15daf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c0000000000000000000000000000000000000000000000000000000000000002'
  from: '0xcb25adc0a0e9c604816b4a402ddc75ad6d2fed23'
  is: 0x
  says: the DEFAULT_ADMIN_ROLE holder 0xcb25 can grant the MANAGER role
  for:
  - notes
- id: revoke-from-admin
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  data: '0xd547741faf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c000000000000000000000000edd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  from: '0xcb25adc0a0e9c604816b4a402ddc75ad6d2fed23'
  is: 0x
  says: the DEFAULT_ADMIN_ROLE holder 0xcb25 can revoke the MANAGER role
  for:
  - notes
- id: proxyadmin-owner
  call: '0xb503e11ca9de472ee52d051fcfff926adf73177a'
  fn: owner()(address)
  is: '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  says: the ProxyAdmin's owner is the manager 0xEdd5
  for:
  - notes
- id: hasrole-zero-false
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xaf290d8680820aad922855f39b306097b20e28774d6c1ad35a20325630c3a02c'
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address does not hold the MANAGER role
  for:
  - what
- id: direct-call
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  data: '0x1cc1a3200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0xedd5b79d4d27b12f1a0520f30d7cf196e82dc61b'
  is: 0x
  says: the manager 0xEdd5 can call 0x1cc1a320 with the same Request tuple directly
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: direct-guard
  call: '0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2'
  data: '0x1cc1a3200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000003'
  reverts_with: '0xe2517d3f'
  says: 0x1cc1a320 requires the MANAGER role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: request-sel-1cc
  bytecode: '0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a'
  has: 631cc1a320
  says: the implementation's dispatcher contains selector 0x1cc1a320
  for:
  - action
  - evidence-2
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
- who: r-aa51a4e1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the manager can call 0x1cc1a320 with the same Request tuple directly (manager-only,
    no signature), so this is PQ-19 (signed-shortcut-lost), not PQ-17.; action: the manager need not rotate its
    key; 0x1cc1a320 processes the same Request directly, so the card should say the signed shortcut is lost and
    the direct manager call remains. (the card was edited after this answer)'
- who: reader-130, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19, INFORMATIONAL): the refuter showed the manager 0xEdd5 can
    call selector 0x1cc1a320 with the same Request tuple directly (manager-only, no signature; direct-call succeeds,
    direct-guard reverts for a non-manager), so the signed request path is a shortcut beside a surviving direct
    call, not a stored signer to rotate. The card was corrected to PQ-19, the action now says to use the direct
    manager call and no key rotation is needed, and the open DEFAULT_ADMIN_ROLE question was answered with checks
    (0xcb25 holds it and can grantRole/revokeRole). Kept the refuter''s answer as refute-before-edit.json; resubmitted
    until ACCEPTED.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: manager-signed requests recover ECDSA against MANAGER role; direct selector 0x1cc1a320 succeeds from manager and reverts from non-manager; no ERC-1271; candidate bytecode evidence"
  claims: "6c62fd12dba75f1c30525569d92bdf8cd4671f771a2726256f304d9c372d71b3"
related: []
---

## What happens

This proxy accepts ECDSA-signed requests only from a manager, and the manager can submit the same request directly without a signature. The role is held at the block; if the manager's account takes real code its signed requests stop, while the direct call remains; an EIP-7702 delegation works.

## Evidence

- [Implementation code](https://etherscan.io/address/0xa13584054a95c2c60bbe5fad9425e3f49f0fec2a#code) hashes an Ethereum signed message, recovers the signer and requires the manager role.
- [This proxy](https://etherscan.io/address/0xaa51a4e185301fd69ae39bc153c4afd57cf4b4e2#code) runs that code; its manager can call 0x1cc1a320 directly with the same request.
- [The manager account](https://etherscan.io/address/0xEdd5b79D4d27B12F1A0520f30d7cf196e82dC61b) holds the manager role at the block; the direct call from it succeeds.

## Reviewer notes

### Mechanism

Proxy 0xaa51a4e1... delegates by its EIP-1967 slot to 0xa1358405... (unverified, 17,498 bytes). Selector 0x20ed1554 takes a Request tuple and a signature: it requires msg.sender == req.user, marks req field 1 in mapping slot 0, requires block.timestamp < deadline, rebuilds an eth_sign digest and calls OpenZeppelin ECDSA.tryRecover (ecrecover precompile 0x01, all gas forwarded). It requires hasRole(keccak256('MANAGER'), recovered) at mapping slot 0x511d0314...; roles are OpenZeppelin AccessControl v5. Selector 0x1cc1a320 takes the same Request tuple and processes it directly for a caller holding the MANAGER role, with no signature: an eth_call from the manager 0xEdd5b79D... succeeds, and from a non-manager reverts with AccessControlUnauthorizedAccount (0xe2517d3f). At the block hasRole(MANAGER, 0xEdd5b79D...) is true, 0xEdd5b79D... has no code and nonce 311, 0xcb25adc0... holds DEFAULT_ADMIN_ROLE and can grantRole and revokeRole, and the proxy is initialized. A request signed by a key outside the role reverts 'Invalid signature'; with the role slot set for that key in a stateDiff the same call succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Direct path: the manager can process the same Request tuple directly via selector 0x1cc1a320 (manager-only, no signature; direct-call succeeds from 0xEdd5, direct-guard reverts from a non-manager), so the signed path is a shortcut beside a surviving direct call: PQ-19, not PQ-17, and no key rotation is needed.
- Ruled out: No ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation code, and the only ecrecover call is the STATICCALL at 0x3477.
- Ruled out: Not fixed-gas: the ecrecover STATICCALL forwards all remaining gas (GAS at 0x3476), so no fixed 3,000-gas budget is compiled in.
- Ruled out: The implementation 0xa135... is not the address in use alone: its Initializable slot is 0xffffffffffffffff and it is not a proxy; the proxy 0xaa51... is initialized (slot 1) and holds the state.
- Ruled out: One signature recovery in the compiled code: one eth_sign prefix, one half-order constant, one ecrecover STATICCALL; other manager functions check hasRole(MANAGER, msg.sender) directly, which EIP-8151 leaves unchanged.
- Ruled out: The dossier's scan and use blocks are empty (no activity leads); the card claims nothing about use or holdings.
- Ruled out: No replay or sender-gas-limit transaction is in the dossier; no EIP-8151 replay is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
