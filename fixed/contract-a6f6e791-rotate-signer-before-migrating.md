---
id: contract-a6f6e791-rotate-signer-before-migrating
format: 2
title: Swap-and-bridge order signer must be rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer check refuses orders only if the signer key's account takes real code; the admin can first
  replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  code: decompiled
  code_url: code/0xb03e417b3615903434dda3b0a2b71c6277f5b6e7b808e9873c81c5b7504769b7.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x690f4e2f19717a06e1c146b2dce68c2d23e36f4c'
value:
  usd: 914
  basis: held
activity:
  txs_90d: 13460
impact: liveness
action: Replace the signer with setSigner from the admin account before the signer key's account moves to real code.
evidence_level: executed
checks:
- id: signer
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  fn: signer()(address)
  is: '0x42082e00a2ac71bccffd2b143856e15ac19487f6'
  says: the stored signer key at the block
  for:
  - justification
  - what
- id: signer-slot
  storage: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  slot: '0x3'
  is: '0x00000000000000000000000042082e00a2ac71bccffd2b143856e15ac19487f6'
  says: the signer is kept in storage slot 3
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x42082e00a2ac71bccffd2b143856e15ac19487f6'
  is: empty
  says: the signer's account has no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x42082e00a2ac71bccffd2b143856e15ac19487f6'
  is: 0
  says: the signer key has sent no transaction
  for:
  - notes
- id: allgas
  bytecode: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  has: 6020604051602081039080840390855afa
  says: the recovery is a STATICCALL that passes GAS, no fixed gas amount
  for:
  - evidence-1
  - what
- id: forged
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  data: '0x0c751e0b000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000008a000000000000000000000000000000000000000000000000000000000000009e00000000000000000000000000000000000000000000000000000000000000a6000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000c566ae9c0e87a152b9626af7afff0c4428953303000000000000000000000000c566ae9c0e87a152b9626af7afff0c44289533030000000000000000000000004aeca6587ccb0a98163d5131f10b296ae8410f25000000000000000000000000000000000000000000000000000027bd7418347e0000000000000000000000000000000000000000000000000000000000000240326aab37ed25bb288771be5f08a5097719ec76dd08fb0fbdd84206407144c9b700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000174e2fc000000000000000000000000000000000000000000000000000000000174e2fc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000004aeca6587ccb0a98163d5131f10b296ae8410f250000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005a424856bc3000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000004000305080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000034000000000000000000000000000000000000000000000000000000000000003a000000000000000000000000000000000000000000000000000000000000004c000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000bb62726a1a9c8cdde4356294ae145d465b80622d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000006af997bc000000000000000000000000000000000000000000000000000000006af997bcae6b9ac59c3df1b5ee00ec22b207c80c07d707667c1e7dc452a3aa2bd30af86d000000000000000000000000c566ae9c0e87a152b9626af7afff0c442895330300000000000000000000000000000000000000000000000000000000000000440000210500000000000000000000000066d31cc12d6472ec643e3a58189f97000d920c22000000000000000000000000000000000000000000000000000000000174e2fc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000416af6526613d7af1c6f4d92e6a149462e179a4fdabc4ce4debc63f28a3b81bff93527ae901786b0d0ba65fb9172ade4523a2fb3b5a04df85da1037342af1a75b81b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000174e2fc0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f000000000000000000000000000000000000000000000000000000000000210500000000000000000000000066d31cc12d6472ec643e3a58189f97000d920c22000000000000000000000000000000000000000000000000000000000174e2fc000000000000000000000000253821543c24623ecd3cebced704359af16cf38f000000000000000000000000000000000000000000000000000027bd7418347e000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000174e2fc0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000043786d3c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afae811000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000079ad858cdff50ca6728d2531894001f221e805c7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000863d300000000000000000000000000000000000000000000000000000000000000411ee6cfdf5430325ac3bcdb00b0bdc94346cf7653969300ea35c48dc89b8bd6241b3637b5b68d06b772a2139ed7d30d1de75add24ff5e7e6fee835e6d8bb7286c1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004195f06388de804bc243e1b57c17c5621a40076cb87499b2305d072771a166e3c3011e6d9bc6a5ce5d07e8bc2d55ccb3977f144272956626b0f74858426cba648d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4aeca6587ccb0a98163d5131f10b296ae8410f25'
  at: 26420091
  reverts_with: '0xf16e4fe2'
  says: the same order with one byte of its signature changed is refused with error 0xf16e4fe2
  for:
  - evidence-1
  - what
- id: paused
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - what
- id: admin-role
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x690f4e2f19717a06e1c146b2dce68c2d23e36f4c'
  is: true
  says: 0x690f4e2f holds the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  fn: owner()(address)
  is: '0x690f4e2f19717a06e1c146b2dce68c2d23e36f4c'
  says: the default admin is 0x690f4e2f
  for:
  - action
- id: admin-code
  code: '0x690f4e2f19717a06e1c146b2dce68c2d23e36f4c'
  is: empty
  says: the admin is a plain account
  for:
  - notes
- id: admin-nonce
  nonce: '0x690f4e2f19717a06e1c146b2dce68c2d23e36f4c'
  min: 1000
  says: the admin key sends transactions, so it is live
  for:
  - action
- id: rotate
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  fn: setSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x690f4e2f19717a06e1c146b2dce68c2d23e36f4c'
  is: 0x
  says: the admin can replace the signer with setSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  fn: setSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x4aeca6587ccb0a98163d5131f10b296ae8410f25'
  reverts_with: Only admin
  says: a user cannot replace the signer
  for:
  - what
- id: order
  tx: '0x7ccd0a19a3ada5a3625e4c2ccc62bd2abff1983051855f5fac00cbd433893363'
  to: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  ok: true
  says: a user's order 0x0c751e0b sent straight to this address on 2026-11-15 succeeded
  for:
  - evidence-2
  - what
- id: rp-code
  replay: '0x117d218a3c6edda1547f1412fe070fc2bca008f030b9824e914fa7de3109f690'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer, a real order reverts early, at about 82,500 gas of its 612,932
  for:
  - evidence-3
- id: rp-today
  replay: '0x117d218a3c6edda1547f1412fe070fc2bca008f030b9824e914fa7de3109f690'
  run: today
  ok: true
  says: the same order passes as sent today
  for:
  - evidence-3
- id: rp-tx
  tx: '0x117d218a3c6edda1547f1412fe070fc2bca008f030b9824e914fa7de3109f690'
  to: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  ok: true
  says: a user's order with gas limit 795,312 on 2026-11-13; it succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a6f6e791-rot, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Orders stop only if the signer key''s account takes real code'' is false as
    written: the 2026-11-13 order replayed under EIP-8151 alone, no code at the signer, fails (742,533 gas; the
    sender-gas-limits row). Fix: ''The signer check refuses orders only if the signer key''s account takes real
    code; the admin can first replace it with setSigner.''; what-2: ''an EIP-7702 delegation keeps working'' is
    contradicted by the replay with a delegation at the signer, which fails like EIP-8151 alone (the card was edited
    after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap-and-bridge order contract: both order functions run a user''s order only when
    the stored signer signed it (ECDSA, no ERC-1271); no caller check, so not the automation ruling; the live default
    admin can setSigner. LOW -> INFORMATIONAL PQ-17, liveness. Refuter''s wording fixes (justification, what-2 on
    delegation) applied by the reader; resubmitted ACCEPTED. The gas side is this address''s own sender-gas-limits
    row.'
related: []
---

## What happens

This contract runs a user's swap-and-bridge order only when its stored signer signed it, checked with ECDSA alone. If the signer's account takes real code, orders are refused until the admin sets a new signer; a signer with an EIP-7702 delegation still passes the check.

## Evidence

- [Runtime code](https://etherscan.io/address/0xa6f6e791c0152fb983162a216bfa9229e30896c6#code) recovers the order signature and requires the signer kept in storage.
- [A user's order on 2026-11-15](https://etherscan.io/tx/0x7ccd0a19a3ada5a3625e4c2ccc62bd2abff1983051855f5fac00cbd433893363) passes with the stored signer's signature; the admin can replace that signer.
- [A real order on 2026-11-13](https://etherscan.io/tx/0x117d218a3c6edda1547f1412fe070fc2bca008f030b9824e914fa7de3109f690) passes today and reverts early when replayed with real code at the signer.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly with a decompilation as a lead. The order function 0x0c751e0b recovers with a STATICCALL to the precompile (the one recovery site; the study saw it recover 0x42082e00 in 2,011 calls in two weeks), requires the stored signer (slot 3, signer()) and reverts 0xf16e4fe2 otherwise; there is no ERC-1271 call and no code-size branch. setSigner (0x6c19e783) requires the default admin role ("Only admin") and a non-zero key, writes slot 3 and emits SetSigner. The default admin (owner()) is 0x690f4e2f, a plain account with nonce 1,067 at the block. The admin role uses a two-step transfer with a delay (OpenZeppelin AccessControlDefaultAdminRules shape). The contract is not paused. The study's replay of order 0x117d218a with real code at the signer reverts after 82,505 gas, against 612,932 used today; its plain EIP-8151 run also fails, on the sender's gas limit (the other card).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the order function has no such call; the only signer check is the recovered address against slot 3.
- Ruled out: a direct path for the same act: users reach this contract's order only with the signer's signature; the signature gates the user's act, not the signer's.
- Ruled out: breaks by itself under EIP-8151: some real orders are sent with gas limits below the extra recovery cost; that is the separate card a6f6e791-sender-gas-limits on this address.
- Ruled out: the key already unusable: 0x42082e00 has no code and nonce 0 at the block, and orders signed by it pass.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
