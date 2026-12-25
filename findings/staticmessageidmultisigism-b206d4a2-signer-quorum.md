---
id: staticmessageidmultisigism-b206d4a2-signer-quorum
format: 2
title: "Hyperlane module for Avalanche trusts three of four ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; the routes that hold value have several owners, who must each switch."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8#code
  proxy_of: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 172234
  whose: users
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "vt"
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4488dbc191c39ae026b4a1fdb2aefe21960226d5", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x74de235ace64fa8a3d5e3d5e414360888e655c62", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  has: "0000000000000000000000004488dbc191c39ae026b4a1fdb2aefe21960226d50000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000074de235ace64fa8a3d5e3d5e414360888e655c62000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - proxy_of
  - notes
- id: "no-owner"
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "0xa6ee6d81 wants one of its two modules, 0x7ff375ef among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Avalanche, 0x7ff375ef hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000008ee4cf34afa7191841da1ae60fd51872afbc8546"
  says: "for a message from Avalanche, 0x5777ee08 hands the check to 0x8ee4cf34"
  for:
  - evidence-2
- id: "step-5"
  call: "0x8ee4cf34afa7191841da1ae60fd51872afbc8546"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000062750269c37cf8d71128723a14f79281b4ea12f000000000000000000000000b206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  says: "0x8ee4cf34 wants one of its two modules, 0xb206d4a2 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-e1de99-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe1de9910fe71cc216490ac7fcf019e13a34481d7"]
  is: "60340071127"
  says: "the route 0xe1de9910 holds 60,340.0711 USDC"
  for:
  - what
  - evidence-2
- id: "holds-c3f8b3-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc3f8b34587eb403fc30a161d6a35cb724a3b273e"]
  is: "7293918734"
  says: "the route 0xc3f8b345 holds 7,293.9187 USDC"
  for:
  - what
- id: "holds-fc2944-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfc2944e9f1d57ce82aed05922887dd660404e50b"]
  is: "2363023564"
  says: "the route 0xfc2944e9 holds 2,363.0236 USDC"
  for:
  - what
- id: "can-change"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x062750269c37cf8d71128723a14f79281b4ea12f"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000004488dbc191c39ae026b4a1fdb2aefe21960226d50000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000074de235ace64fa8a3d5e3d5e414360888e655c62000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "r1-lockbox"
  call: "0x68749665ff8d2d112fa859aa293f07a622782f38"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0797c6f55f5c9005996a55959a341018cf69a963"]
  is: "27371715"
  says: "the lockbox 0x0797c6f5 holds 27.37 XAUt"
  for:
  - what
  - evidence-2
  - notes
- id: "r1-release"
  call: "0x9a9c33115455a929d3d821cee4a01e38241bf375"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000118b30d28e5db274f2376910038f66b1c33bd00a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000019bfcc0"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from Avalanche takes 27 XAUt out of that lockbox"
  for:
  - what
  - evidence-2
  - notes
- id: "r1-limit"
  call: "0x9a9c33115455a929d3d821cee4a01e38241bf375"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000a86a000000000000000000000000118b30d28e5db274f2376910038f66b1c33bd00a00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000000000001b0eb03"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0x08c379a0"
  says: "the same message for 28 XAUt is refused"
  for:
  - notes
- id: "r1-step-1"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a000000000000000000000000118b30d28e5db274f2376910038f66b1c33bd00a000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - notes
- id: "r1-step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a000000000000000000000000118b30d28e5db274f2376910038f66b1c33bd00a000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000008ee4cf34afa7191841da1ae60fd51872afbc8546"
  says: "for a message from Avalanche to that route, 0x5777ee08 hands the check to 0x8ee4cf34"
  for:
  - notes
- id: "r1-step-3"
  call: "0x8ee4cf34afa7191841da1ae60fd51872afbc8546"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a000000000000000000000000118b30d28e5db274f2376910038f66b1c33bd00a000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000062750269c37cf8d71128723a14f79281b4ea12f000000000000000000000000b206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  says: "0x8ee4cf34 wants one of its two modules, 0xb206d4a2 among them"
  for:
  - notes
- id: "sw-1"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a000000000000000000000000b206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - notes
- id: "sw-other"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a000000000000000000000000b206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - notes
- id: "sw-ism"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  fn: "interchainSecurityModule()(address)"
  is: "0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  says: "the route 0xe1de9910 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a000000000000000000000000252833ad2daa5bcb7c251aa8e12ce97d6bd4765e00000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d7000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "for a message from Avalanche to it, 0xa6ee6d81 passes the check on to 0x7ff375ef"
  for:
  - notes
- id: "sw-path-2"
  call: "0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a000000000000000000000000252833ad2daa5bcb7c251aa8e12ce97d6bd4765e00000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d7000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Avalanche to it, 0x7ff375ef passes the check on to 0x9890de74, the Mailbox's default module"
  for:
  - notes
- id: "set-e1de"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x3965AC3D295641E452E0ea896a086A9cD7C6C5b6"
  is: "0x"
  says: "the route's owner can switch it to another module in one call"
  for: [justification, action, notes]
- id: "set-e1de-other"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "own-9a9c"
  call: "0x9a9c33115455a929d3d821cee4a01e38241bf375"
  fn: "owner()(address)"
  is: "0x3965AC3D295641E452E0ea896a086A9cD7C6C5b6"
  says: "the owner of route 0x9a9c3311 at the block"
  for: [justification, action, notes]
- id: "set-9a9c"
  call: "0x9a9c33115455a929d3d821cee4a01e38241bf375"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x3965AC3D295641E452E0ea896a086A9cD7C6C5b6"
  is: "0x"
  says: "the route's owner can switch it to another module in one call"
  for: [justification, action, notes]
- id: "set-9a9c-other"
  call: "0x9a9c33115455a929d3d821cee4a01e38241bf375"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "own-c3f8"
  call: "0xc3f8b34587eb403fc30a161d6a35cb724a3b273e"
  fn: "owner()(address)"
  is: "0x442f580802aDa1B1E83DCaf103682C59dAEe904E"
  says: "the owner of route 0xc3f8b345 at the block"
  for: [justification, action, notes]
- id: "set-c3f8"
  call: "0xc3f8b34587eb403fc30a161d6a35cb724a3b273e"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x442f580802aDa1B1E83DCaf103682C59dAEe904E"
  is: "0x"
  says: "the route's owner can switch it to another module in one call"
  for: [justification, action, notes]
- id: "set-c3f8-other"
  call: "0xc3f8b34587eb403fc30a161d6a35cb724a3b273e"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "own-fc29"
  call: "0xfc2944e9f1d57ce82aed05922887dd660404e50b"
  fn: "owner()(address)"
  is: "0xe0eb6194A56cdb6a51BB5855cddEbd61c03a199d"
  says: "the owner of route 0xfc2944e9 at the block"
  for: [justification, action, notes]
- id: "set-fc29"
  call: "0xfc2944e9f1d57ce82aed05922887dd660404e50b"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0xe0eb6194A56cdb6a51BB5855cddEbd61c03a199d"
  is: "0x"
  says: "the route's owner can switch it to another module in one call"
  for: [justification, action, notes]
- id: "set-fc29-other"
  call: "0xfc2944e9f1d57ce82aed05922887dd660404e50b"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "own-78ac"
  call: "0x78ac7fecd1857f5beee98ab39096c9781f976d97"
  fn: "owner()(address)"
  is: "0x738Bb9f27B5757797ba730390b4e43A9F4C2A011"
  says: "the owner of route 0x78ac7fec at the block"
  for: [justification, action, notes]
- id: "set-78ac"
  call: "0x78ac7fecd1857f5beee98ab39096c9781f976d97"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x738Bb9f27B5757797ba730390b4e43A9F4C2A011"
  is: "0x"
  says: "the route's owner can switch it to another module in one call"
  for: [justification, action, notes]
- id: "set-78ac-other"
  call: "0x78ac7fecd1857f5beee98ab39096c9781f976d97"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "own-04c2"
  call: "0x04c26a1efb87d5ac9ee6179754b4cddc61fc11d5"
  fn: "owner()(address)"
  is: "0xa7ECcdb9Be08178f896c26b7BbD8C3D4E844d9Ba"
  says: "the owner of route 0x04c26a1e at the block"
  for: [justification, action, notes]
- id: "set-04c2"
  call: "0x04c26a1efb87d5ac9ee6179754b4cddc61fc11d5"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0xa7ECcdb9Be08178f896c26b7BbD8C3D4E844d9Ba"
  is: "0x"
  says: "the route's owner can switch it to another module in one call"
  for: [justification, action, notes]
- id: "set-04c2-other"
  call: "0x04c26a1efb87d5ac9ee6179754b4cddc61fc11d5"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "own-7e5d"
  call: "0x7e5db36f762a3eae5d6ef18f16dee9df619bb539"
  fn: "owner()(address)"
  is: "0x9adBd244557F59eE8F5633D2d2e2c0abec8FCCC2"
  says: "the owner of route 0x7e5db36f at the block"
  for: [justification, action, notes]
- id: "set-7e5d"
  call: "0x7e5db36f762a3eae5d6ef18f16dee9df619bb539"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x9adBd244557F59eE8F5633D2d2e2c0abec8FCCC2"
  is: "0x"
  says: "the route's owner can switch it to another module in one call"
  for: [justification, action, notes]
- id: "set-7e5d-other"
  call: "0x7e5db36f762a3eae5d6ef18f16dee9df619bb539"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "own-d971"
  call: "0xd971cdffac53d9df56bad78e01711272c0570fb9"
  fn: "owner()(address)"
  is: "0xF8eFB9Fe5786644Ee126bb841Ef434a86F368810"
  says: "the owner of route 0xd971cdff at the block"
  for: [justification, action, notes]
- id: "set-d971"
  call: "0xd971cdffac53d9df56bad78e01711272c0570fb9"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0xF8eFB9Fe5786644Ee126bb841Ef434a86F368810"
  is: "0x"
  says: "the route's owner can switch it to another module in one call"
  for: [justification, action, notes]
- id: "set-d971-other"
  call: "0xd971cdffac53d9df56bad78e01711272c0570fb9"
  fn: "setInterchainSecurityModule(address)()"
  args: ["0x062750269c37cf8d71128723a14f79281b4ea12f"]
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "impl-name"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 49
  has: "contract StaticMessageIdMultisigIsm is"
  says: "the implementation's verified source names the contract StaticMessageIdMultisigIsm"
  for: [name, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acc9-79a5-7339-8b36-99db3399ddf3, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3 of 4 fixed ECDSA validators; six route owners can switch their routes; the Mailbox switch is outside their administration; the value is shared with 06275026."
  claims: "a9131bdb4bf4810c05b12dacd74626bfc8c75bd67acde207badfaa52eec7d72b"
- who: "skylenet:T-01a2acc9-79a5-7339-8b36-99db3399ddf3, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the module is a MetaProxy over verified StaticMessageIdMultisigIsm with 3 of 4 validators; six route owners can switch their routes; the Mailbox switch is outside their administration; the value is shared with 06275026."
  claims: "b6bf956f2a41997089f019fc6a0fa1bed6c61610f5a943c0743a1ae6337a87c5"
related:
- contract-b206d4a2-fixed-signer
---

## What happens

This Hyperlane module checks messages from Avalanche: three of its four validators must sign each with ECDSA. 24 contracts trust it, and about $172,000 stands behind them, most of it XAUt in a lockbox. A quantum attacker with three keys can fake a message and take it.

## Evidence

- [The module](https://etherscan.io/address/0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x9a9c33115455a929d3d821cee4a01e38241bf375) pays from [a lockbox](https://etherscan.io/address/0x0797c6f55f5c9005996a55959a341018cf69a963) that holds 27.37 XAUt, on a message from Avalanche that this module passes.
- [A second module](https://etherscan.io/address/0x062750269c37cf8d71128723a14f79281b4ea12f) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 24 of them reach this module, 3 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xe1de9910 60,340.07 USDC; 0xc3f8b345 7,293.92 USDC; 0xfc2944e9 2,363.02 USDC; 0x460c6e3d 2,049.41 USDC; 0x78ac7fec 93.82 USDC; 0x7e5db36f 83.09 USDC; 0x04c26a1e 9.01 USDC). 4 of them hold a token with no price here: 48,388,301.84 LITKEY, 31,180,916.32 deUSD, 110,251,007.79 UNDEAD, 2.03 LUMIA. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 3 of them mint a token on a message, which no price here counts: hMERK, hMERK, HyperlaneRun. An aggregation module wants one of two: this module or 0x06275026, with the same validators and the same threshold, so three keys are enough for the largest route. The value also counts what routes release from elsewhere: 0x9a9c3311 takes tokens from the lockbox 0x0797c6f5 (27.37 XAUt). Rated MEDIUM (exposure rubric, step 3): the value routes answer to six owners, each able to switch its route with setInterchainSecurityModule: 0x3965AC3D (0xe1de9910, 0x9a9c3311), 0x442f5808 (0xc3f8b345), 0xe0eb6194 (0xfc2944e9), 0x738Bb9f2 (0x78ac7fec), 0xa7ECcdb9 (0x04c26a1e), 0x9adBd244 (0x7e5db36f). Several owners must each act. The Mailbox owner 0x562dfaac's setDefaultIsm is shared infrastructure, not a fix (the owner, 2026-12-25, R1/R2). Don't add this value to 0x06275026's; either module can pass the same messages.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- MetaProxy over implementation 0x5371942d (verified); no owner or admin
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Each value route's owner can call setInterchainSecurityModule; a stranger cannot.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (step 3, the owner's R1/R2): the routes' own owners can switch them; several must each act; the Mailbox owner's switch is not a fix.
