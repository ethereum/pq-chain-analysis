---
id: contract-9eedff5f-rotate-signer-before-migrating
format: 2
title: Signed token withdrawals stop if the signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can install a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  code: bytecode
  code_url: https://etherscan.io/address/0x9eedff5f13978011fb7c4504b306aca58c2f9aad#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Install a new signer key with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signer-slot
  storage: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  slot: 1
  is: '0x0000000000000000000000004d6c658a31eff200c0f9974216fd14f305d57ddf'
  says: slot 1 holds the signer key 0x4d6c658a31eff200c0f9974216fd14f305d57ddf
  for:
  - what
- id: signer-code
  code: '0x4d6c658a31eff200c0f9974216fd14f305d57ddf'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: nonce-check
  bytecode: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  has: '33600090815260026020526040902054821115'
  says: the withdrawal reads a per-caller nonce from the mapping at slot 2
  for:
  - what
- id: sig-ok
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  from: '0x5b00409031abce69f5fbb5caca45a20f281d654a'
  data: '0x8e19cd0d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ebd9d99a3982d547c5bb4db7e3b1f9f14b67eb830000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000411b211fba0d6a142cee8d0ac6867423b8be63d9276b2a9ae010eca7daccf6faed55192d1ef4019f707c376a910866369e468501a149b91293bdda43e9456dd5621b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: This nonce is ahead
  says: the real withdrawal's signature still passes the signer check at the block and stops only at the nonce check
  for:
  - evidence-1
  - justification
  - what
- id: sig-bad
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x8e19cd0d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ebd9d99a3982d547c5bb4db7e3b1f9f14b67eb830000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000411b211fba0d6a142cee8d0ac6867423b8be63d9276b2a9ae010eca7daccf6faed55192d1ef4019f707c376a910866369e468501a149b91293bdda43e9456dd5621b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature.
  says: a signature that does not recover to the stored key is refused
  for:
  - evidence-1
  - justification
  - what
- id: tx
  tx: '0xd7bb1fb1e175a813ee0c468cd5bba8f6713c6298d6ef12a72893844bc1484442'
  to: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  ok: true
  says: a signed withdrawal succeeded in block 26,263,917
  for:
  - evidence-1
- id: paused
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: reserve
  call: '0xebd9d99a3982d547c5bb4db7e3b1f9f14b67eb83'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  is: '37510146052342004423756490'
  says: the contract holds about 37.5 million Everest ID tokens
  for:
  - what
  - whose
- id: setsigner-store
  bytecode: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  has: 5b600180546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner writes the new address into slot 1, the key the withdrawal checks
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-owner
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  from: '0x7f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-other
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: nobody else can call setSigner
  for:
  - action
  - evidence-2
- id: owner-code
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  fn: owner()(address)
  is: '0x7f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7'
  says: the owner is 0x7f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0x7f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7'
  is: empty
  says: the owner account has no code
  for:
  - action
  - evidence-2
- id: owner-live
  nonce: '0x7f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7'
  min: 185
  says: the owner account has sent 185 transactions
  for:
  - action
  - evidence-2
- id: admin-send-owner
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  from: '0x7f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7'
  data: '0xb77f52ae0000000000000000000000007f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7000000000000000000000000ebd9d99a3982d547c5bb4db7e3b1f9f14b67eb8300000000000000000000000000000000000000000000000000000000000003e8'
  is: 0x
  says: the owner can send the held tokens anywhere without a signature
  for:
  - whose
- id: admin-send-signer
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  from: '0x4d6c658a31eff200c0f9974216fd14f305d57ddf'
  data: '0xb77f52ae0000000000000000000000007f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7000000000000000000000000ebd9d99a3982d547c5bb4db7e3b1f9f14b67eb8300000000000000000000000000000000000000000000000000000000000003e8'
  is: 0x
  says: the signer address can do the same by a direct call
  for:
  - whose
- id: admin-send-other
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  from: '0x000000000000000000000000000000000000beef'
  data: '0xb77f52ae0000000000000000000000007f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7000000000000000000000000ebd9d99a3982d547c5bb4db7e3b1f9f14b67eb8300000000000000000000000000000000000000000000000000000000000003e8'
  reverts_with: Owner or admin only
  says: any other caller cannot
  for:
  - whose
- id: no-1271
  bytecode: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - notes
- id: all-gas
  bytecode: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  has: 50506020604051602081039080840390855afa15
  says: the precompile call forwards all remaining gas
  for:
  - notes
- id: nonce-set
  call: '0x9eedff5f13978011fb7c4504b306aca58c2f9aad'
  from: '0x4d6c658a31eff200c0f9974216fd14f305d57ddf'
  data: '0xcb973eca0000000000000000000000005b00409031abce69f5fbb5caca45a20f281d654a0000000000000000000000000000000000000000000000000000000000000063'
  is: 0x
  says: the signer address can set a user's withdrawal nonce by a direct call
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9eedff5f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL candidate on bytecode: Everest ID reserve withdrawals need one stored signer;
    live; owner can setSigner; whose operator; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signed token withdrawals stop if the signer's account takes real code: all 21 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card covers t"
  claims: "63fb5d4483e0d14e9403c63e11a9e2653e4c9fb5b6466b3d07d40f6203407f52"
related: []
---

## What happens

This contract pays tokens to a caller who shows a withdrawal signed by one key kept in storage. It is not paused and holds tokens. If that key's account takes real code, signed withdrawals stop; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [A withdrawal](https://etherscan.io/tx/0xd7bb1fb1e175a813ee0c468cd5bba8f6713c6298d6ef12a72893844bc1484442) paid on a signature that the stored key still passes; the same call from another sender fails as an invalid signature.
- [The code](https://etherscan.io/address/0x9eedff5f13978011fb7c4504b306aca58c2f9aad#code) lets the owner, an account without code, replace the signer key with setSigner.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x8e19cd0d takes (amount, token, nonce, signature). It reverts if the pause flag in slot 0 is set, hashes amount, token, nonce and msg.sender, recovers the signer with the ecrecover precompile (STATICCALL forwarding all gas) and requires it to equal the address in slot 1 ('Invalid signature.'). It then requires nonce == nonces[msg.sender] (mapping at slot 2), increments it, and sends ETH (token 0xeee...e) or the ERC-20 to msg.sender. setSigner (0x6c19e783, owner only) overwrites the low 160 bits of slot 1. At the block: slot 1 holds 0x4d6c658a31eff200c0f9974216fd14f305d57ddf (no code, nonce 0, presumed live); the owner 0x7f3e9ddff8f2bd71f82c3b566b7bf0a9407984b7 has no code and nonce 185; paused() is false; the contract holds 37,510,146 Everest ID (ID) tokens and no ETH. Guards: the pause (owner or signer can pause/unpause), the signer match, the per-sender nonce (owner or signer can set it with 0xcb973eca), and the reserve balance. The signed path is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (bytecode 855afa), so the gas price change alone breaks nothing here; the dossier lists no replays.
- Ruled out: a rated signature-rechecked finding: the owner or the signer can already void any issued withdrawal without migrating, by setting the user's nonce with 0xcb973eca, pausing, or moving the reserve with 0xb77f52ae.
- Ruled out: a direct path for users: 0xb77f52ae sends ETH or tokens to any address without a signature, but only for the owner or the signer address; any other caller reverts 'Owner or admin only'.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
