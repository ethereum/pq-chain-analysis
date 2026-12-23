---
id: contract-335ed05d-rotate-signer-before-migrating
format: 2
title: Account factory's signer key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Migration notice: the signed create stops while the stored signer has real code; the registry owner
  rotates the key.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  code: bytecode
  code_url: https://etherscan.io/address/0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3#code
  proxy_of: '0xeb653299cb950b6263aa4dea955f9638f4679c45'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe9e55774070082d2453787eaef29263b57f89fe6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Store a fresh signer address with the registry's owner-only setter before the current signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: create-tx
  tx: '0x45f9c2e3cde4c196d042ba429c6f3ee14869a5e40e54150e55f9a89e7aadf1c9'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: 'the account-creating operation: a bundler''s call to the ERC-4337 entry point succeeded'
  for:
  - evidence-1
  - what
- id: account-live
  call: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  fn: isValidAccount(address)(bool)
  args:
  - '0xe5a83efe300b6644f738bd49d1c7281da50ae55d'
  is: true
  says: the account that operation created is recorded as valid at the block
  for:
  - evidence-1
  - what
- id: account-impl
  storage: '0xe5a83efe300b6644f738bd49d1c7281da50ae55d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x36d3cbd83961868398d056efbf50f5ce15528c0d'
  says: the created account points at the implementation the registry allows
  for:
  - notes
- id: impl-allowed
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0xc48a589800000000000000000000000029cc3b7b020cf8d0fab31ee488f0eb438f3b0796'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the implementation the service's accounts use is on the registry's second list
  for:
  - notes
- id: sig-recover
  bytecode: '0xeb653299cb950b6263aa4dea955f9638f4679c45'
  has: 60015afa
  says: the create code recovers signatures by calling the ecrecover precompile
  for:
  - evidence-2
- id: digest-prefix
  bytecode: '0xeb653299cb950b6263aa4dea955f9638f4679c45'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed create hashes with the EIP-191 personal-sign prefix
  for:
  - notes
- id: reg-call
  bytecode: '0xeb653299cb950b6263aa4dea955f9638f4679c45'
  has: dcf0da72000000000000000000000000
  says: the create code calls the registry's stored-signer check
  for:
  - evidence-2
- id: reg-addr
  bytecode: '0xeb653299cb950b6263aa4dea955f9638f4679c45'
  has: 9134b93109e1854da690be9a4d7658b519e5ac2c
  says: the registry address is fixed in the create code
  for:
  - evidence-2
- id: stored-signer
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  fn: factorySigner()(address)
  is: '0x50EC9afB2b098ae9bcFDf03bE47c7E18556173DB'
  says: the registry stores one signer address at the block
  for:
  - evidence-3
  - justification
- id: signer-allowed
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0xdcf0da7200000000000000000000000050ec9afb2b098ae9bcfdf03be47c7e18556173db'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the registry's check returns true for the stored signer
  for:
  - notes
- id: zero-fails
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0xdcf0da720000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the registry's check returns false for the zero address
  for:
  - notes
- id: sig-checked
  call: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  data: '0xddede0a100000000000000000000000029cc3b7b020cf8d0fab31ee488f0eb438f3b07960000000000000000000000000000000000000000000000000000000000000080e88812c53239a3eb1fd7d4bef5f62138c5424190420be7b74aee014ba8c46fab00000000000000000000000000000000000000000000000000000000000004e00000000000000000000000000000000000000000000000000000000000000424439fab91000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003e0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001400000000000000000000000004effb7b2faa64b812aa6b2547fa8db41bbb22107000000000000000000000000fd063c54127e23b475a7d6f1fe5f30697f01a420000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000060611df7b52f720a64e029551da08da0c468ad47b843452b7af0ee7c4a3e60bdc6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000e5a83efe300b6644f738bd49d1c7281da50ae55d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008473f15c0200000000000000000000000074f6b288404c7f19f5900d6be358fa88ee853ddf000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000202abb943219f021a21b30a78dd4a90015715bdf01f548898ce125d5f47f0fddc600000000000000000000000000000000000000000000000000000000000000000000000000000000e5a83efe300b6644f738bd49d1c7281da50ae55d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000849517e29f0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000f51847e9912171d860145081472d6d4d631877db0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000061000000000000000000000000000000000000000000000000000000006cd52a8d7ea4702f888c2614671809dfad415ba67e0d100b30124655c9c5b83a37437af5024dc38b08e74859664eae3c73c67cfca4deec6840a96a11aebbdb5fef6ee7a21c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000d00d'
  override:
    '0x9134b93109e1854da690be9a4d7658b519e5ac2c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000006370ef2f4db3611d657b90667de398a2cc2a370c'
  reverts_with: '0x8baa579f'
  says: the same signature stops passing once the stored signer address differs
  for:
  - evidence-2
  - justification
- id: real-create-replay
  call: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  data: '0xddede0a100000000000000000000000029cc3b7b020cf8d0fab31ee488f0eb438f3b07960000000000000000000000000000000000000000000000000000000000000080e88812c53239a3eb1fd7d4bef5f62138c5424190420be7b74aee014ba8c46fab00000000000000000000000000000000000000000000000000000000000004e00000000000000000000000000000000000000000000000000000000000000424439fab91000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003e0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001400000000000000000000000004effb7b2faa64b812aa6b2547fa8db41bbb22107000000000000000000000000fd063c54127e23b475a7d6f1fe5f30697f01a420000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000060611df7b52f720a64e029551da08da0c468ad47b843452b7af0ee7c4a3e60bdc6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000e5a83efe300b6644f738bd49d1c7281da50ae55d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008473f15c0200000000000000000000000074f6b288404c7f19f5900d6be358fa88ee853ddf000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000202abb943219f021a21b30a78dd4a90015715bdf01f548898ce125d5f47f0fddc600000000000000000000000000000000000000000000000000000000000000000000000000000000e5a83efe300b6644f738bd49d1c7281da50ae55d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000849517e29f0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000f51847e9912171d860145081472d6d4d631877db0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000061000000000000000000000000000000000000000000000000000000006cd52a8d7ea4702f888c2614671809dfad415ba67e0d100b30124655c9c5b83a37437af5024dc38b08e74859664eae3c73c67cfca4deec6840a96a11aebbdb5fef6ee7a21c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000d00d'
  reverts: true
  says: the real signed create replayed at the block reverts with empty data, past the signature checks
  for:
  - notes
- id: direct-gate
  call: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  fn: createAccount(address,bytes,uint256)
  args:
  - '0x29cc3b7b020cf8d0fab31ee488f0eb438f3b0796'
  - 0x
  - 1
  from: '0x000000000000000000000000000000000000d00d'
  reverts_with: '0x3d693ada'
  says: the direct create refuses a caller that is not the stored signer
  for:
  - notes
- id: empty-safe
  call: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  data: '0xddede0a100000000000000000000000029cc3b7b020cf8d0fab31ee488f0eb438f3b07960000000000000000000000000000000000000000000000000000000000000080e88812c53239a3eb1fd7d4bef5f62138c5424190420be7b74aee014ba8c46fab00000000000000000000000000000000000000000000000000000000000004e00000000000000000000000000000000000000000000000000000000000000424439fab91000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000003e0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001400000000000000000000000004effb7b2faa64b812aa6b2547fa8db41bbb22107000000000000000000000000fd063c54127e23b475a7d6f1fe5f30697f01a420000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000060611df7b52f720a64e029551da08da0c468ad47b843452b7af0ee7c4a3e60bdc6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000160000000000000000000000000e5a83efe300b6644f738bd49d1c7281da50ae55d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008473f15c0200000000000000000000000074f6b288404c7f19f5900d6be358fa88ee853ddf000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000202abb943219f021a21b30a78dd4a90015715bdf01f548898ce125d5f47f0fddc600000000000000000000000000000000000000000000000000000000000000000000000000000000e5a83efe300b6644f738bd49d1c7281da50ae55d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000849517e29f0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000f51847e9912171d860145081472d6d4d631877db0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000061000000000000000000000000000000000000000000000000000000006cd52a8d0000000000000000000000000000000000000000000000000000000000000005024dc38b08e74859664eae3c73c67cfca4deec6840a96a11aebbdb5fef6ee7a21c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000d00d'
  override:
    '0x9134b93109e1854da690be9a4d7658b519e5ac2c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: with a signature that recovers nobody and a zero stored signer, the create reverts ECDSAInvalidSignature
  for:
  - notes
- id: owner-key
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  fn: owner()(address)
  is: '0xA07Ae4BDFA7ba8BC0e8a8525bCC768300a8970BB'
  says: the registry's owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  min: 1
  says: the registry's owner has sent transactions, so it can act
  for:
  - action
- id: owner-eoa
  code: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: empty
  says: the registry's owner holds no code
  for:
  - notes
- id: rotate-ok
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0xa884c153000000000000000000000000000000000000000000000000000000000000d34d'
  from: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: 0x
  says: the registry's owner can store a new signer by one direct call
  for:
  - action
  - evidence-3
  - justification
- id: rotate-gate
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0xa884c153000000000000000000000000000000000000000000000000000000000000d34d'
  from: '0x000000000000000000000000000000000000d00d'
  reverts_with: '0x118cdaa7'
  says: the setter refuses addresses that are not the owner
  for:
  - action
  - evidence-3
- id: signer-key
  code: '0x50ec9afb2b098ae9bcfdf03be47c7e18556173db'
  is: empty
  says: the stored signer is a plain external account at the block
  for:
  - notes
- id: slot6-compare
  bytecode: '0xc831507e4af142580de7aaab1d71c9a42ced9528'
  has: 73ffffffffffffffffffffffffffffffffffffffff8060065416911614
  says: the registry's check compares its argument with the address in its slot 6
  for:
  - evidence-3
- id: slot6-is-signer
  storage: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000006'
  is: '0x00000000000000000000000050ec9afb2b098ae9bcfdf03be47c7e18556173db'
  says: the registry's slot 6 holds the stored signer 0x50EC9afB... the card names
  for:
  - notes
- id: not-allowlist
  call: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  data: '0xdcf0da7200000000000000000000000029cc3b7b020cf8d0fab31ee488f0eb438f3b0796'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the account implementation on the registry''s second list is not accepted by the signer check: one stored
    signer, not an allowlist'
  for:
  - notes
- id: direct-create-no-sig
  call: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  data: '0x296601cd00000000000000000000000029cc3b7b020cf8d0fab31ee488f0eb438f3b0796000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x50ec9afb2b098ae9bcfdf03be47c7e18556173db'
  is: '0x0000000000000000000000001f975d1b5468718cbbff2b3e33e45352d29ebbf1'
  says: 'the direct create succeeds from the stored signer''s address with no signature: its gate is the caller'
  for:
  - what
- id: direct-gate-mine
  call: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  data: '0x296601cd00000000000000000000000029cc3b7b020cf8d0fab31ee488f0eb438f3b0796000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000d00d'
  reverts_with: '0x3d693ada'
  says: the direct create refuses a caller that is not the stored signer with NotAllowed (0x3d693ada)
  for:
  - notes
- id: no-1271-factory
  bytecode: '0xeb653299cb950b6263aa4dea955f9638f4679c45'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector anywhere in the create implementation's code
  for:
  - notes
- id: no-1271-registry
  bytecode: '0xc831507e4af142580de7aaab1d71c9a42ced9528'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector anywhere in the registry implementation's code
  for:
  - notes
- id: setter-slot6
  bytecode: '0xc831507e4af142580de7aaab1d71c9a42ced9528'
  has: '6006541617600655'
  says: 'in setFactorySigner the code reads slot 6, merges the new signer in and stores slot 6: it replaces the
    signer the check compares against'
  for:
  - notes
- id: owner-can-act
  nonce: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  min: 1
  says: the registry's owner has sent transactions (nonce 60), so it can rotate the key
  for:
  - notes
- id: signer-no-code
  code: '0x50ec9afb2b098ae9bcfdf03be47c7e18556173db'
  is: empty
  says: the stored signer is a plain external account at the block, so the signed create works today
  for:
  - notes
- id: proxy-impl-slot
  storage: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000eb653299cb950b6263aa4dea955f9638f4679c45'
  says: the address is an EIP-1967 proxy of the implementation 0xeb653299... the card's checks read
  for:
  - notes
- id: proxy-impl-registry
  storage: '0x9134b93109e1854da690be9a4d7658b519e5ac2c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c831507e4af142580de7aaab1d71c9a42ced9528'
  says: the registry 0x9134b931... is a proxy of 0xc831507e..., the code the card's evidence links
  for:
  - notes
- id: factory-calls-registry
  bytecode: '0xeb653299cb950b6263aa4dea955f9638f4679c45'
  has: 9134b93109e1854da690be9a4d7658b519e5ac2c
  says: the registry address 0x9134b931... is fixed in the create implementation's code
  for:
  - notes
- id: created-by-factory
  logs: '0x335ed05d3dba1136ff94a7d80955903f5f0e9fe3'
  topic: '0xa4ec333d142e947b3345528c6cbc210be703d984f8df2c3d589f2b3ea39f7437'
  topics:
  - '0x000000000000000000000000e5a83efe300b6644f738bd49d1c7281da50ae55d'
  from: 26389465
  to: 26389465
  count: 1
  says: the factory's account-created event for 0xe5a83efe... fired in the bundler's entry-point transaction 0x45f9c2e3...
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-335ed05d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: creation does not stop - createAccount(address,bytes,uint256) needs no signature, only
    the caller to be the stored signer, and it still succeeds from that address once the signer''s account has code;
    the card should say the signed create stops and the caller-gated create keeps working for the signer.; justification:
    the same clause ''creation stops while the stored signer has real code'' overstates the same way; only the signed
    create stops, and the severity and the rotation advice stand. (the card was edited after this answer)'
- who: reader-177, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An ERC-4337 account factory behind an EIP-1967 proxy (implementation unverified): its signed create
    recovers the signature and requires the recovered address to equal the registry''s single stored factorySigner
    (not an allowlist, as the census claimed), and the direct create gates on the caller being that signer. PQ-17,
    INFORMATIONAL: a migration notice with no unfixed reason — the registry owner (a live EOA) replaces the key
    with a plain setFactorySigner call, so the amended text covers the contract and the card is on the sweep''s
    path to fixed/. The author''s draft was accepted with executed checks (the real bundler creation replayed, and
    the same replay with the signer slot changed reverts); the refuter corrected one overstatement — the direct
    create still works from the signer''s own address when its account takes code, so only the signed create stops
    — and I folded that correction in and re-submitted; the model check accepted. The card is a candidate: the implementation
    has no verified source, and no record names the team, so the project field stays empty.'
- who: "reader-177"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds on the node: the real bundler creation replays and passes the signature check, the same replay with the signer slot changed reverts InvalidSignature, the direct create succeeds from the signer's own address with no signature, and the registry owner (a live EOA) replaces the key behind an owner gate, so the covered reading with no unfixed stands"
  claims: "0fbf8db45121176a5792cbf0e3be2cbb7090b532df981eca380359ecf2b97be0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check holds on the node: r=5 with a zero stored signer reverts ECDSAInvalidSignature, a changed signer slot reverts InvalidSignature, and the owner can store a new signer"
  claims: "e25ae836b19ea6dd03a4b11a71b21b5f0e179f04d0b7790f4242f4c2948ef280"
related: []
---

## What happens

This factory creates smart accounts; a bundler created one days before the block. Its create paths ask a registry: the signed one must recover to its stored signer, or the caller to be it. Once that signer's account takes real code, the signed create stops; the signer can still create directly.

## Evidence

- [A bundler's ERC-4337 operation created an account through this factory's signed create](https://etherscan.io/tx/45f9c2e3cde4c196d042ba429c6f3ee14869a5e40e54150e55f9a89e7aadf1c9)
- [The signed create recovers each signature with the ecrecover precompile and passes the recovered address to the registry's check](https://etherscan.io/address/eb653299cb950b6263aa4dea955f9638f4679c45#code)
- [The registry stores that signer address and its owner-only setter replaces it](https://etherscan.io/address/c831507e4af142580de7aaab1d71c9a42ced9528#code)

## Reviewer notes

### Mechanism

Two functions create accounts and both end in one shared tail. The direct create asks the registry whether the caller is the stored signer (its check 0xdcf0da72), reverting NotAllowed() otherwise. The signed create instead recovers a signature: it hashes the chain id and the factory with the init-data argument, wraps the hash with the EIP-191 personal-sign prefix, and calls the ecrecover precompile; an empty recovery reverts ECDSAInvalidSignature(), a refused address InvalidSignature(). Both paths then check the registry's second list for the implementation argument (InvalidSingleton otherwise), CREATE2 the account from embedded code with the salt, and call initialize(implementation, initData) on it, which records it (isValidAccount). The registry holds the signer in slot 6: its check compares the argument with that slot, factorySigner() reads the slot, and setFactorySigner writes it behind the Ownable gate. At the block the stored signer is a plain external account that has never sent a transaction, and the registry's owner is an external account with nonce 60. The real creation (block 26,389,465) ran inside a bundler's handleOps to the ERC-4337 v0.7 entry point, whose initCode called the signed create; the CREATE2 address matches the account recorded valid at the pinned block. Replaying it there reverts with empty data (the account exists); with the registry's slot 6 changed, the same replay reverts InvalidSignature: the check compares the recovered address with the stored signer, not the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path beside the precompile: the signed create's recovery is the ecrecover precompile call alone, with no ERC-1271 selector on that path.
- Ruled out: An empty recovery matching: a signature that recovers nobody (r = 5) reverts even with the stored signer set to zero.
- Ruled out: Entry by the account's own signature: the signature is the operator's; the created account does not exist before the create.
- Ruled out: The direct create surviving the migration: it needs the stored signer address as the caller, and an account with real code cannot send transactions.
- Ruled out: The registry's second list (allowed implementations) is a separate gate: it limits implementations, not signers.
- Ruled out: The factory being out of use: it created accounts in the weeks before the block, and its proxy recorded an upgrade to this implementation in January 2025.

### Questions

- Who holds the stored signer key (0x50EC9afB2b098ae9bcFDf03bE47c7E18556173DB) and the registry owner key (0xA07Ae4BDFA7ba8BC0e8a8525bCC768300a8970BB), and which team runs this factory: no verified source names either.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4858: the empty-recovery check no longer overrides the precompile; its error is ECDSAInvalidSignature.
