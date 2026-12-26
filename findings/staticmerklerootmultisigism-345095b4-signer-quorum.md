---
id: staticmerklerootmultisigism-345095b4-signer-quorum
format: 2
title: "Hyperlane module for Binance Smart Chain trusts one of two ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Five forged keys pass a message; one owner switches the live route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x345095b403441c307c030c1cee7037d9eccf1f0c"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x345095b403441c307c030c1cee7037d9eccf1f0c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x345095b403441c307c030c1cee7037d9eccf1f0c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x3156db97a3b3e2dcc3d69fddfd3e12dc7c937b6d", "0x9a0326c43e4713ae2477f09e0f28ffedc24d8266"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x345095b403441c307c030c1cee7037d9eccf1f0c"
  has: "0000000000000000000000003156db97a3b3e2dcc3d69fddfd3e12dc7c937b6d0000000000000000000000009a0326c43e4713ae2477f09e0f28ffedc24d8266"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x345095b403441c307c030c1cee7037d9eccf1f0c"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x345095b403441c307c030c1cee7037d9eccf1f0c"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a343c5c484b617f781a0c3fd32b510e0c2574f10"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000038010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe8000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000056957f8b03fec07fc3a3396727a4956665536680000000000000000000000000c0d005bf99d73daf5a093417ef4446abd939ef15"
  says: "0xa343c5c4 wants two of its two modules, 0xc0d005bf among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xc0d005bf99d73daf5a093417ef4446abd939ef15"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000038010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe8000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000799a331a0724831daca6832ee33f8ebc86d792c1"
  says: "for a message from Binance Smart Chain, 0xc0d005bf hands the check to 0x799a331a"
  for:
  - evidence-2
- id: "step-3"
  call: "0x799a331a0724831daca6832ee33f8ebc86d792c1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000038010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe8000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000345095b403441c307c030c1cee7037d9eccf1f0c0000000000000000000000008c7e10e684bc9fefc3b5bb13638ede8dc877fe0b"
  says: "0x799a331a wants one of its two modules, 0x345095b4 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80"
  fn: "owner()(address)"
  is: "0xa9421c6f339ec414b7e77449986be9c2ae430c25"
  says: "the owner of the route, a Safe that needs one signature"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x8c7e10e684bc9fefc3b5bb13638ede8dc877fe0b"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000003156db97a3b3e2dcc3d69fddfd3e12dc7c937b6d0000000000000000000000009a0326c43e4713ae2477f09e0f28ffedc24d8266"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xc0d005bf99d73daf5a093417ef4446abd939ef15"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000038000000000000000000000000345095b403441c307c030c1cee7037d9eccf1f0c"
  from: "0xa9421c6f339ec414b7e77449986be9c2ae430c25"
  is: "0x"
  says: "the owner of the routing module 0xc0d005bf names another module there for Binance Smart Chain in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xc0d005bf99d73daf5a093417ef4446abd939ef15"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000038000000000000000000000000345095b403441c307c030c1cee7037d9eccf1f0c"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80"
  fn: "interchainSecurityModule()(address)"
  is: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  says: "the route 0xdfa407ed names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000003800000000000000000000000001bfbc80b32469c36db4c7fc564e75475dfc278c00000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000056957f8b03fec07fc3a3396727a4956665536680000000000000000000000000c0d005bf99d73daf5a093417ef4446abd939ef15"
  says: "for a message from Binance Smart Chain to it, 0xa343c5c4 passes the check on to 0xc0d005bf"
  for:
  - notes
- id: "old-0b386c"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"]
  is: 0
  says: "Renzo's old route 0x0b386cae may mint nothing"
  for:
  - what
  - notes
- id: "old-dff621"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0xdff621f952c23972dfd3a9e5d7b9f6339e9c078b"]
  is: 0
  says: "Renzo's old route 0xdff621f9 may mint nothing"
  for:
  - what
  - notes
- id: "old-owner"
  call: "0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000001"
  says: "the owner of Renzo's old route 0x0b386cae is address 1"
  for:
  - notes
- id: "limit-owner"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  fn: "owner()(address)"
  is: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  says: "Renzo's Safe 0xd1e66263 owns the token whose mint limits hold the old routes at 0"
  for:
  - notes
- id: "old1-1"
  call: "0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a1cd40aeb1f4c0f8f4be5bd0c11edc18d7156a62"
  says: "Renzo's old route 0x0b386cae names its own module, 0xa1cd40ae"
  for:
  - notes
- id: "old1-2"
  call: "0xa1cd40aeb1f4c0f8f4be5bd0c11edc18d7156a62"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000380101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000068c2181ecc6c64a0ed6cfddd356b173be20234e0000000000000000000000002377f54245e42901051d7621dbc2112ba5fc29cb"
  says: "0xa1cd40ae wants 2 of its 2 modules, 0x068c2181 among them"
  for:
  - notes
- id: "old1-3"
  call: "0x068c2181ecc6c64a0ed6cfddd356b173be20234e"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000380101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000039d688566ea0f4421e18af2934d0b262c58134b0"
  says: "for a message from Binance Smart Chain to 0x0b386cae, 0x068c2181 hands the check to 0x39d68856"
  for:
  - notes
- id: "old1-4"
  call: "0x39d688566ea0f4421e18af2934d0b262c58134b0"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000380101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000008c7e10e684bc9fefc3b5bb13638ede8dc877fe0b000000000000000000000000345095b403441c307c030c1cee7037d9eccf1f0c"
  says: "0x39d68856 wants 1 of its 2 modules, 0x8c7e10e6, 0x345095b4 among them"
  for:
  - notes
- id: "old2-1"
  call: "0xdff621f952c23972dfd3a9e5d7b9f6339e9c078b"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e80a386632f0ac2e69f2e6fd3db9af7ff05f6b24"
  says: "Renzo's old route 0xdff621f9 names its own module, 0xe80a3866"
  for:
  - notes
- id: "old2-2"
  call: "0xe80a386632f0ac2e69f2e6fd3db9af7ff05f6b24"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000038010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dff621f952c23972dfd3a9e5d7b9f6339e9c078b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001c380ec0086d7e216d6691c7ed9fa75bbe8c67400000000000000000000000079d16a0aaef0bd275d4e52bf372f994e9150b259"
  says: "0xe80a3866 wants 2 of its 2 modules, 0x01c380ec among them"
  for:
  - notes
- id: "old2-3"
  call: "0x01c380ec0086d7e216d6691c7ed9fa75bbe8c674"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000038010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dff621f952c23972dfd3a9e5d7b9f6339e9c078b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000039d688566ea0f4421e18af2934d0b262c58134b0"
  says: "for a message from Binance Smart Chain to 0xdff621f9, 0x01c380ec hands the check to 0x39d68856"
  for:
  - notes
- id: "old2-4"
  call: "0x39d688566ea0f4421e18af2934d0b262c58134b0"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000038010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dff621f952c23972dfd3a9e5d7b9f6339e9c078b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000008c7e10e684bc9fefc3b5bb13638ede8dc877fe0b000000000000000000000000345095b403441c307c030c1cee7037d9eccf1f0c"
  says: "0x39d68856 wants 1 of its 2 modules, 0x8c7e10e6, 0x345095b4 among them"
  for:
  - notes
- id: "old2-owner"
  call: "0xdff621f952c23972dfd3a9e5d7b9f6339e9c078b"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000001"
  says: "the owner of Renzo's old route 0xdff621f9 is address 1"
  for:
  - justification
  - notes
- id: "old1-admin"
  storage: "0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000477614191c3ccf8e10a6d1291dbaf098d17497be"
  says: "the old route 0x0b386cae is a proxy whose admin is 0x47761419"
  for:
  - notes
- id: "old1-admin-owner"
  call: "0x477614191c3ccf8e10a6d1291dbaf098d17497be"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000001"
  says: "the owner of that proxy admin is address 1, so nobody can upgrade the route"
  for:
  - justification
  - notes
- id: "old2-admin"
  storage: "0xdff621f952c23972dfd3a9e5d7b9f6339e9c078b"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000319f5a1da75f72ac10a87d45af4789d6fdb9f170"
  says: "the old route 0xdff621f9 is a proxy whose admin is 0x319f5a1d"
  for:
  - notes
- id: "old2-admin-owner"
  call: "0x319f5a1da75f72ac10a87d45af4789d6fdb9f170"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000001"
  says: "the owner of that proxy admin is address 1, so nobody can upgrade the route"
  for:
  - justification
  - notes
- id: "limit-set"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  data: "0xa08d56540000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  says: "Renzo's Safe sets an old route's mint limit on the token in one call"
  for:
  - justification
  - action
  - notes
- id: "limit-other"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  data: "0xa08d56540000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "Ownable: caller is not the owner"
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "live-limit"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0xc59336d8edda9722b4f1ec104007191ec16f7087"]
  is: 1000000000000000000000
  says: "Renzo's live route 0xc59336d8 may mint up to 1,000 ezETH"
  for:
  - notes
- id: "old1-domains"
  call: "0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"
  fn: "domains()(uint32[])"
  args: []
  is: [42161, 8453, 81457, 56, 252, 59144, 34443, 10]
  says: "the chains the old route 0x0b386cae serves"
  for:
  - notes
- id: "old2-domains"
  call: "0xdff621f952c23972dfd3a9e5d7b9f6339e9c078b"
  fn: "domains()(uint32[])"
  args: []
  is: [42161, 8453, 81457, 56, 59144, 34443, 10]
  says: "the chains the old route 0xdff621f9 serves"
  for:
  - notes
- id: "live-domains"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  fn: "domains()(uint32[])"
  args: []
  is: [42161, 8453, 81457, 56, 252, 59144, 34443, 10, 143, 57073, 196, 9745, 130, 988, 480]
  says: "the live route serves every one of them, and more"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ac94-7484-7463-bda3-2928bd827903, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; the old Renzo routes' modules reach this one, they and their proxy admins belong to address 1, Renzo's Safe alone sets their mint limit, held at 0; the third route's owner switches it: LOW."
  claims: "2572eaa7b0d5cc1f38f86f4b167d5b500d569472ee4836b209b0c0c04c5df011"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (the route 0xdfa407ed switches by a setting that one owner, 0xa9421c6f, controls (on the routing module 0xc0d005bf)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "75580f2e6c232c31eb0d55bb01733c1684b2c0eccee01bc063d838b00dead4ad"
related: []
---

## What happens

This Hyperlane module checks messages from Binance Smart Chain: one of its two validators must sign each with ECDSA. Three contracts trust it, with a second committee, so five forged keys fake a message. Two are Renzo's old routes, which nobody can change; Renzo's token lets them mint nothing.

## Evidence

- [The module](https://etherscan.io/address/0x345095b403441c307c030c1cee7037d9eccf1f0c#code) names its two validators and the threshold of one in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80) accepts messages from Binance Smart Chain through this module.
- [A second module](https://etherscan.io/address/0x8c7e10e684bc9fefc3b5bb13638ede8dc877fe0b) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module, 3 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x8c7e10e6, with the same validators and the same threshold, so one validator key passes this module's part of the check. 3 of the route and chain pairs also want a second committee (0x7dc64c96); there five keys are needed in all. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): the route 0xdfa407ed switches by a setting that one owner, 0xa9421c6f, controls (on the routing module 0xc0d005bf). Renzo's old routes 0x0b386cae and 0xdff621f9 reach this module through modules of their own; they and their proxy admins belong to address 1, so nobody can switch or upgrade them. Renzo's Safe 0xd1e66263 owns their token, ezETH, and its setLimits holds both routes' mint limits at 0, so nothing is minted through them; that owner counts as the routes' own administration (R2) and can set the limit back to 0 if it is raised. Renzo's live route 0xc59336d8 serves every chain they served. Messages still in flight on the old routes weren't checked. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x345095b403441c307c030c1cee7037d9eccf1f0c: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: the old routes are two of three, so by the owner's answer of 2026-12-25 they decide; the rating is a question.
- 2026-12-25: candidate to confirmed (step 3, LOW): the token's owner holds the old routes at a mint limit of 0 with one setting, and the third route has one owner with a setting (the lead's reading of 2026-12-25).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
