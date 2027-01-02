---
id: stablecoinadapter-b9d852a3-dvn-mint
format: 2
title: "A forged message could mint SBC once its minter role returns"
status: confirmed
severity: LOW
justification: "SBC took away its right to mint; only the token's admin can give it back, and then forged signatures mint again."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xb9d852a3f9b3a82e243faab0272604102a111e1a"
  name: "StableCoinAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb9d852a3f9b3a82e243faab0272604102a111e1a#code
  proxy_of: "0x36e55de93cf279df1a02093c50f5bab77b4319de"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5699c09ca4586cd9ae0eefac676df41514d5eac1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Never give this bridge back the right to mint SBC, unless its verifiers check post-quantum signatures first."
evidence_level: executed
checks:
- id: mint
  source: "0x36e55de93cf279df1a02093c50f5bab77b4319de"
  file: "contracts/oft-evm-upgradeable-with-fee/MintAndBurnOFTAdapterWithFeeAndRateLimitUpgradeable.sol"
  line: 166
  has: 'IMintableAndSelfBurnable(address(innerToken)).mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: token
  call: "0xb9d852a3f9b3a82e243faab0272604102a111e1a"
  fn: "token()(address)"
  is: "0xf9fb20b8e097904f0ab7d12e9dbee88f2dcd0f16"
  says: "the token this adapter mints"
  for: [what]
- id: symbol
  call: "0xf9fb20b8e097904f0ab7d12e9dbee88f2dcd0f16"
  fn: "symbol()(string)"
  is: "SBC"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0xf9fb20b8e097904f0ab7d12e9dbee88f2dcd0f16"
  fn: "totalSupply()(uint256)"
  is: 524107843861000000000000
  says: "the supply here is 524,107 SBC"
  for: [evidence-3, notes]
- id: peer
  call: "0xb9d852a3f9b3a82e243faab0272604102a111e1a"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0xcc81c2451ac5052a64e0daf343caa9a53e538d174b6fd4f92116645458747225"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xb9d852a3f9b3a82e243faab0272604102a111e1a", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000b9d852a3f9b3a82e243faab0272604102a111e1a00000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: role-gone
  call: "0xf9fb20b8e097904f0ab7d12e9dbee88f2dcd0f16"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0xb9d852a3f9b3a82e243faab0272604102a111e1a"]
  is: false
  says: "the adapter no longer holds SBC's minter role"
  for: [action, justification, what, notes]
- id: mint-refused
  call: "0xf9fb20b8e097904f0ab7d12e9dbee88f2dcd0f16"
  data: "0x40c10f1900000000000000000000000000000000000000000000000000000000c0ffee770000000000000000000000000000000000000000000000000000000000000001"
  from: "0xb9d852a3f9b3a82e243faab0272604102a111e1a"
  reverts: true
  says: "so SBC refuses the adapter's mint today"
  for: [evidence-3, justification, what, notes]
- id: role-admin
  call: "0xf9fb20b8e097904f0ab7d12e9dbee88f2dcd0f16"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the minter role is granted by the default admin role"
  for: [notes]
- id: admin
  call: "0xf9fb20b8e097904f0ab7d12e9dbee88f2dcd0f16"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xb180f98037a63a3dca66b6b4ddbf250265b65110"]
  is: true
  says: "0xb180f980 holds SBC's default admin role"
  for: [justification, what, action, notes]
- id: admin-key
  code: "0xb180f98037a63a3dca66b6b4ddbf250265b65110"
  is: "empty"
  says: "0xb180f980 is a plain key"
  for: [what, notes]
- id: regrant
  call: "0xf9fb20b8e097904f0ab7d12e9dbee88f2dcd0f16"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000b9d852a3f9b3a82e243faab0272604102a111e1a"
  from: "0xb180f98037a63a3dca66b6b4ddbf250265b65110"
  is: "0x"
  says: "called by that admin, SBC grants the adapter its minter role again"
  for: [justification, what, notes]
- id: regrant-other
  call: "0xf9fb20b8e097904f0ab7d12e9dbee88f2dcd0f16"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000b9d852a3f9b3a82e243faab0272604102a111e1a"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-d56e4eab
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xb9d852a3f9b3a82e243faab0272604102a111e1a"]
  is: "0x5c3cd52996a93e19badd02af73987874a8a5553c"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b9d852a3f9b3a82e243faab0272604102a111e1a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x5c3cd52996a93e19badd02af73987874a8a5553c"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b9d852a3f9b3a82e243faab0272604102a111e1a000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0x5c3cd52996a93e19badd02af73987874a8a5553c"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0x5c3cd52996a93e19badd02af73987874a8a5553c"
  min: 2
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/83774bbe4061f3cac10d96d36759e2bb1b53a8a7/message-minters-below/run-4.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/83774bbe4061f3cac10d96d36759e2bb1b53a8a7/message-minters-below/MintersBelow4.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SBC refuses its mint today and one plain key can grant the role again; no other contract has it (I read every grant), so shut isn't shown to strand nobody: MEDIUM as if open."
  claims: "01a6adae6a2b20f1c5eedd83ae9d50e07f0c6ced6836f63d35508ee395ef2597"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 7 routes need 4 keys; mint-refused true (role revoked at 26,608,597); only admin 0xb180f980 holds default admin, regrant passes from it, reverts from others; History records MEDIUM to LOW."
  claims: "f62a30497d007d87cbf57a50130254dab2645a5303668cb6792fa183e8585bee"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

This LayerZero bridge minted SBC on messages from Solana. SBC took away its right to mint, so every message fails. If the token's admin, a plain key, gives it back, four forged verifier keys mint SBC at will, or one: the plain key 0x5c3cd529, which can first switch the verifiers.

## Evidence

- [Its code](https://etherscan.io/address/0xb9d852a3f9b3a82e243faab0272604102a111e1a#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two verifiers have signed it.
- The adapter's mint is refused today. In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/83774bbe4061f3cac10d96d36759e2bb1b53a8a7/message-minters-below/run-4.txt), the token's admin grants the minter role back and test keys in the verifiers' place mint 524,107 SBC. Before, the supply was 524,107.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at MintAndBurnOFTAdapterWithFeeAndRateLimitUpgradeable.sol line 166. On the route run, Solana, that takes two required verifiers, no optional one: 0x589dedbd, 0xd56e4eab. Together they need four keys. Each verifier is a contract that recovers its own signers with ECDSA. SBC revoked the adapter's minter role at block 26,608,597, so a delivery is refused today. Its admin 0xb180f980, a plain key, holds the role's admin role and can grant it again; nothing read here shows that another contract took the adapter's place.

Who can change it: 0x5c3cd529, a plain account, sets the verifiers. It has sent 2 transactions.

Rating: LOW, by the census's ruling of 1 January 2027 on a mint right that was revoked but can be granted again (#7194). The path is dormant: every message fails today (mint-refused), and one known account, SBC's admin 0xb180f980, can open it (regrant).

### Checks

- eth_getCode at block 26,738,500: 2,739 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x36e55de93cf279df1a02093c50f5bab77b4319de
- EIP-1967 admin slot at block 26,738,500: 0x5699c09ca4586cd9ae0eefac676df41514d5eac1
- Sourcify for 0xb9d852a3f9b3a82e243faab0272604102a111e1a: verified, name TransparentUpgradeableProxy
- Sourcify for 0x36e55de93cf279df1a02093c50f5bab77b4319de: verified, name StableCoinAdapter
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 524,107 SBC; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-31: confirmed by a second reader, outside its finder's sessions (#7094).
- 2027-01-02: MEDIUM to LOW: its mint right was already revoked at the block, and only one known admin can grant it again (the census's ruling on #7194). The front also names the one key that can switch the verifiers.
