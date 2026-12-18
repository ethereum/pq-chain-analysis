---
id: contract-06882c13-rotate-signer-before-migrating
format: 2
title: Mint pass signer of this sale stage to replace before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the pass signer's account takes real code; the stage owner can set a new one before the sale ends.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x06882c131e10b7bc109bf8b53bcb0ea7008a0232"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x06882c131e10b7bc109bf8b53bcb0ea7008a0232#code
  proxy_of: "0x3a100e6694ae75a5dee757ff566fedd5626e738d"
  copies: 343
  family: "0x6a82f8410be5811345836b1b461da29544d1d767be1fbce76d052bdaec96cfd7"
  upgradeable: "no"
  admin: "0x9f11c4728e5feac325d70ecf712580a89f9cc793"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new pass signer (owner function 0xd38f5798) before the sale ends if the pass signer's account will take real code.
evidence_level: bytecode
checks:
- id: pass-signer
  call: "0x06882c131e10b7bc109bf8b53bcb0ea7008a0232"
  fn: passSigner()(address)
  is: "0xf6c03082a485f52093abc297fc59c63e0adaefdc"
  says: the stage's pass signer is 0xf6c0...efdc
  for: [what, evidence-2]
- id: pass-typehash
  call: "0x06882c131e10b7bc109bf8b53bcb0ea7008a0232"
  fn: PASS_TYPEHASH()(bytes32)
  is: "0x51144425e85b1dd392a0f25b064854df089b6a3c25e4171ab60feb7fd63380b6"
  says: the stage checks typed (EIP-712) passes
  for: [what]
- id: ecrecover-call
  bytecode: "0x3a100e6694ae75a5dee757ff566fedd5626e738d"
  has: "60015afa"
  says: the code calls ecrecover (address 1) with all remaining gas
  for: [what, evidence-1]
- id: no-1271
  bytecode: "0x3a100e6694ae75a5dee757ff566fedd5626e738d"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what, evidence-1]
- id: real-mint
  tx: "0xe4c38bd24ba74bb48fe20fa7f395d0b16373211d2c1236d8922f7dd12d8bb6d9"
  to: "0x597f42ae0ad57573eaca99cc22d646405c6d31d5"
  ok: true
  says: a real pass mint on another stage of this code, whose pass the same signer signed
  for: [evidence-1]
- id: pass-good
  call: "0x597f42ae0ad57573eaca99cc22d646405c6d31d5"
  data: "0xff9b3c9900000000000000000000000000000000000000000000000000000000000000012375c3cf0f03df5abbd7d63765d7e5e0e6d5970c597906c84ae37bfd84cf7bbe000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000006b10327000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041f0d9f9272e11264e9db8c8bf71147842a4ecfaec8200909e650a2c02350acc0435634bd833d4bf9e5fd624b3bac6374019b35636e180c908344dda9d6a0fd34c1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x508bcbc1f9637f41d2a7be9bee364b23e6003549"
  at: 26536034
  reverts_with: "0xb23bee050000000000000000000000000000000000000000000000000002d79883d20000"
  says: that mint's pass is accepted; sent without its payment, the mint stops only at the price check
  for: [evidence-1]
- id: pass-bad
  call: "0x597f42ae0ad57573eaca99cc22d646405c6d31d5"
  data: "0xff9b3c9900000000000000000000000000000000000000000000000000000000000000012375c3cf0f03df5abbd7d63765d7e5e0e6d5970c597906c84ae37bfd84cf7bbe000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000006b10327000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041f0d9f9272e11264e9db8c8bf71147842a4ecfaec8200909e650a2c02350acc0535634bd833d4bf9e5fd624b3bac6374019b35636e180c908344dda9d6a0fd34c1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x508bcbc1f9637f41d2a7be9bee364b23e6003549"
  at: 26536034
  reverts_with: "0x95fe3ea5"
  says: the same pass with one bit of its signature changed is refused before the price check
  for: [what, evidence-1]
- id: sibling-signer
  call: "0x597f42ae0ad57573eaca99cc22d646405c6d31d5"
  fn: passSigner()(address)
  is: "0xf6c03082a485f52093abc297fc59c63e0adaefdc"
  says: that stage has the same pass signer
  for: [evidence-1]
- id: signer-code
  code: "0xf6c03082a485f52093abc297fc59c63e0adaefdc"
  is: empty
  says: the pass signer has no code
  for: [justification]
- id: owner
  call: "0x06882c131e10b7bc109bf8b53bcb0ea7008a0232"
  fn: owner()(address)
  is: "0x9f11c4728e5feac325d70ecf712580a89f9cc793"
  says: the stage owner is 0x9f11...c793
  for: [evidence-2, justification]
- id: set-signer-owner
  call: "0x06882c131e10b7bc109bf8b53bcb0ea7008a0232"
  data: "0xd38f57980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x9f11c4728e5feac325d70ecf712580a89f9cc793"
  is: "0x"
  says: the owner can set a new pass signer
  for: [action, evidence-2, justification]
- id: set-signer-other
  call: "0x06882c131e10b7bc109bf8b53bcb0ea7008a0232"
  data: "0xd38f57980000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: nobody else can
  for: [notes]
- id: start
  call: "0x06882c131e10b7bc109bf8b53bcb0ea7008a0232"
  fn: start()(uint40)
  is: "1796961600"
  says: the sale starts after the block (block time 1,796,787,563)
  for: [notes]
- id: end
  call: "0x06882c131e10b7bc109bf8b53bcb0ea7008a0232"
  fn: end()(uint40)
  is: "1796990400"
  says: and ends eight hours later
  for: [notes, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: a traced pass mint recovers the pass signer with ecrecover; the signer has no code and the owner function can set a new one."
  claims: "5d17ac4fe85d9622ed09d646d74a4fc29fefc89096cd3cceb0f872b62b6a7513"
related: []
---

## What happens

This sale stage mints to buyers who bring a pass signed by its pass signer, recovered with ECDSA. If that signer's
account takes real code, its passes stop counting and pass mints stop until the stage owner sets a new signer; an
EIP-7702 delegation keeps working.

## Evidence

- [A real pass mint](https://etherscan.io/tx/0xe4c38bd24ba74bb48fe20fa7f395d0b16373211d2c1236d8922f7dd12d8bb6d9) on another stage of this code is accepted with its pass and refused
  with one bit of the signature changed.
- [The stage](https://etherscan.io/address/0x06882c131e10b7bc109bf8b53bcb0ea7008a0232#readContract) names its pass signer and owner; only the owner can set a
  new signer.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of `0x3a100e66` (unverified; its code names it RmLaunchpadStage, and its factory
`0xe00caa29` creates the stages). The pass mint (selector 0xff9b3c99) builds an EIP-712 pass (PASS_TYPEHASH) and
recovers its signer with ecrecover; the traced real mint recovers `0xf6c03082`, the stage's passSigner(). A
control-flow reading of the bytecode finds the ecrecover call reachable only from the stage's three mint functions
(0x95032da5, 0xa71bbebe, 0xff9b3c99). The owner-only 0xd38f5798(0, signer) writes passSigner while the sale is open;
on a stage whose sale ended it reverts, so a migrating signer must be replaced before the end.

### Checks

- Header facts at block 26,590,000; 343 addresses created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot rows of #465). 209 have this pass signer set; 27 end after the block, 11 of them with the signer set,
  none started; this is the first of those 11. Every stage holds under $5.
- The pass signer `0xf6c03082` has no code and nonce 0, and is the pass signer of every stage of this code and of
  family `0x47812d2c` (an earlier version) that has one.
- Ruled out: a locked balance: the stages hold mint payments only.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode, calls and a traced mint (task #529, family 4 of the post-snapshot rows).
