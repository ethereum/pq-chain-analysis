---
id: contract-a6f6e791-sender-gas-limits
format: 2
title: Signed swap-and-bridge orders sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Real orders set limits 1,512 to about 5,180 above the least that passes; the replayed one fails under
  EIP-8151 alone.
category: breaks-at-activation
pattern: PQ-18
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
action: Re-estimate order gas limits under EIP-8151 in the wallets and app that build these orders, before it activates.
evidence_level: executed
checks:
- id: rp-tx
  tx: '0x117d218a3c6edda1547f1412fe070fc2bca008f030b9824e914fa7de3109f690'
  to: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  ok: true
  says: an order 0x0c751e0b with gas limit 795,312 on 2026-11-13; it succeeded
  for:
  - evidence-1
- id: txa
  tx: '0x7ccd0a19a3ada5a3625e4c2ccc62bd2abff1983051855f5fac00cbd433893363'
  to: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  ok: true
  says: an order with gas limit 794,561 on 2026-11-15; it succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: txb
  tx: '0x4f9d4d2f9ddb4e8a0f2c09af2bd3b563b0de9df01d86f4bc68be9830b038f606'
  to: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  ok: true
  says: an order with gas limit 791,903 from another sender on 2026-11-16; it succeeded
  for:
  - action
  - justification
  - what
- id: txc
  tx: '0x22cbd560b1bfffaf91b89349cb0bf788fb14a461b6402775588e21ced8c7421d'
  to: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  ok: true
  says: an order with gas limit 812,947 from a third sender on 2026-11-16; it succeeded
  for:
  - action
  - justification
  - what
- id: rp-today
  replay: '0x117d218a3c6edda1547f1412fe070fc2bca008f030b9824e914fa7de3109f690'
  run: today
  ok: true
  says: the order passes as sent on the fork engine
  for:
  - evidence-1
  - justification
  - what
- id: rp-8151
  replay: '0x117d218a3c6edda1547f1412fe070fc2bca008f030b9824e914fa7de3109f690'
  run: eip8151
  ok: false
  says: under EIP-8151 alone it reverts at its sender's limit
  for:
  - evidence-1
  - justification
  - what
- id: senda-code
  code: '0x4aeca6587ccb0a98163d5131f10b296ae8410f25'
  is: empty
  says: the first sender is a plain account that sets its own gas limit
  for:
  - action
  - evidence-2
- id: sendb-code
  code: '0x7688cdb9b7f00739a596d1d7c667d0dc313c8888'
  is: delegation
  says: the second sender is an EIP-7702 account; its wallet sets the gas limit
  for:
  - action
- id: signer
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  fn: signer()(address)
  is: '0x42082e00a2ac71bccffd2b143856e15ac19487f6'
  says: the stored signer key at the block
  for:
  - what
- id: signer-slot
  storage: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  slot: '0x3'
  is: '0x00000000000000000000000042082e00a2ac71bccffd2b143856e15ac19487f6'
  says: the signer is kept in storage slot 3
  for:
  - what
- id: signer-code
  code: '0x42082e00a2ac71bccffd2b143856e15ac19487f6'
  is: empty
  says: the signer's account has no code
  for:
  - notes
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
  - action
  - evidence-3
  - justification
  - what
- id: forged
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  data: '0x0c751e0b000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000008a000000000000000000000000000000000000000000000000000000000000009e00000000000000000000000000000000000000000000000000000000000000a6000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000c566ae9c0e87a152b9626af7afff0c4428953303000000000000000000000000c566ae9c0e87a152b9626af7afff0c44289533030000000000000000000000004aeca6587ccb0a98163d5131f10b296ae8410f25000000000000000000000000000000000000000000000000000027bd7418347e0000000000000000000000000000000000000000000000000000000000000240326aab37ed25bb288771be5f08a5097719ec76dd08fb0fbdd84206407144c9b700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000174e2fc000000000000000000000000000000000000000000000000000000000174e2fc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000004aeca6587ccb0a98163d5131f10b296ae8410f250000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005a424856bc3000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000004000305080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000034000000000000000000000000000000000000000000000000000000000000003a000000000000000000000000000000000000000000000000000000000000004c000000000000000000000000000000000000000000000000000000000000002a0000000000000000000000000bb62726a1a9c8cdde4356294ae145d465b80622d00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000006af997bc000000000000000000000000000000000000000000000000000000006af997bcae6b9ac59c3df1b5ee00ec22b207c80c07d707667c1e7dc452a3aa2bd30af86d000000000000000000000000c566ae9c0e87a152b9626af7afff0c442895330300000000000000000000000000000000000000000000000000000000000000440000210500000000000000000000000066d31cc12d6472ec643e3a58189f97000d920c22000000000000000000000000000000000000000000000000000000000174e2fc0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000416af6526613d7af1c6f4d92e6a149462e179a4fdabc4ce4debc63f28a3b81bff93527ae901786b0d0ba65fb9172ade4523a2fb3b5a04df85da1037342af1a75b81b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000174e2fc0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f000000000000000000000000000000000000000000000000000000000000210500000000000000000000000066d31cc12d6472ec643e3a58189f97000d920c22000000000000000000000000000000000000000000000000000000000174e2fc000000000000000000000000253821543c24623ecd3cebced704359af16cf38f000000000000000000000000000000000000000000000000000027bd7418347e000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000174e2fc0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000043786d3c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afae811000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000079ad858cdff50ca6728d2531894001f221e805c7000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000863d300000000000000000000000000000000000000000000000000000000000000411ee6cfdf5430325ac3bcdb00b0bdc94346cf7653969300ea35c48dc89b8bd6241b3637b5b68d06b772a2139ed7d30d1de75add24ff5e7e6fee835e6d8bb7286c1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004195f06388de804bc243e1b57c17c5621a40076cb87499b2305d072771a166e3c3011e6d9bc6a5ce5d07e8bc2d55ccb3977f144272956626b0f74858426cba648d1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4aeca6587ccb0a98163d5131f10b296ae8410f25'
  at: 26420091
  reverts_with: '0xf16e4fe2'
  says: the same order with one byte of its signature changed is refused with error 0xf16e4fe2
  for:
  - what
- id: paused
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - justification
  - what
- id: utb
  call: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  fn: utb()(address)
  is: '0x1b6257cae4192e62b629efca21771be3d759183d'
  says: the UTB this contract forwards orders to
  for:
  - what
- id: feemgr
  call: '0x1b6257cae4192e62b629efca21771be3d759183d'
  fn: feeManager()(address)
  is: '0x183e9b247521fe2149516c98ce2dd0e2367bb6fa'
  says: the UTB's fee manager, which checks the order's fee signature
  for:
  - what
- id: feesigner
  call: '0x183e9b247521fe2149516c98ce2dd0e2367bb6fa'
  fn: signer()(address)
  is: '0xf5a5e415061470a8b9137959180901aea72450a4'
  says: the fee signer is a different key from this contract's signer, so its recovery is a second, cold one
  for:
  - what
- id: feerec
  bytecode: '0x183e9b247521fe2149516c98ce2dd0e2367bb6fa'
  has: 6020604051602081039080840390855afa
  says: the fee manager has the same ecrecover STATICCALL
  for:
  - what
- id: tx-5180
  tx: '0x22ef8f2f8be5e6c5d6fb11cd41aba7f9f9850c0b9f57e1eee6df556ea6a7205e'
  to: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  ok: true
  says: an order on 2026-11-17 with limit 795,337, 5,180 above the least that passes (bisect at block 26,437,537
    from 0xbf6145df)
  for:
  - what
- id: tx-5181
  tx: '0x4baebac6d5726ab9ad65dfe6c605b7436a362bfc189941e7d3db2316fdd15b27'
  to: '0xa6f6e791c0152fb983162a216bfa9229e30896c6'
  ok: true
  says: an order with limit 795,350, 5,181 above the least that passes (bisect at block 26,437,570)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a6f6e791-gas, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: one recovery adds at most 3,100, yet the replayed order 0x117d218a, sent 5,179 above
    the least that passes, fails under EIP-8151 alone; the order checks a second signature, the fee signature that
    the UTB this contract calls (utb() 0x1b6257ca) checks in its fee manager 0x183e9b24 against a different key
    0xf5a5e415. Say: ''Each order checks two signatures, this contract''s signer and the fee signature its UTB checks;
    some senders set limits only 1,512 above the least that passes, and the rep (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified swap-and-bridge order contract: each order needs this contract''s stored signer and the
    UTB fee manager''s fee signature, both recovered with no fixed gas (two cold recoveries); real orders were sent
    1,512 to about 5,180 above the least that passes (author''s and refuter''s bisects) and the replayed order (5,179
    above) fails under EIP-8151. LOW PQ-18, liveness, candidate (no more-gas run). Refuter''s objections (two recoveries,
    no flat 3,100 figure, wider margin range) applied by the reader with its checks; resubmitted ACCEPTED. EntryPoint
    and 0x442be06b routes were not measured.'
related: []
---

## What happens

Each swap-and-bridge order needs two signatures: this contract's stored signer and a fee signature its UTB's fee manager checks, both recovered at no fixed gas. Real orders were sent 1,512 to about 5,180 above the least that passes, and the replayed order, 5,179 above, fails under EIP-8151.

## Evidence

- [A real order on 2026-11-13](https://etherscan.io/tx/0x117d218a3c6edda1547f1412fe070fc2bca008f030b9824e914fa7de3109f690) passes as sent and reverts when replayed under EIP-8151.
- [An order on 2026-11-15](https://etherscan.io/tx/0x7ccd0a19a3ada5a3625e4c2ccc62bd2abff1983051855f5fac00cbd433893363) was sent with a limit 1,512 above the least that passes.
- [Runtime code](https://etherscan.io/address/0xa6f6e791c0152fb983162a216bfa9229e30896c6#code) recovers the signer with a STATICCALL that fixes no gas amount.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly with a decompilation as a lead. The order function 0x0c751e0b takes the swap and bridge instructions, a fee part and signatures; it recovers with a STATICCALL that passes GAS (the one recovery site the study found, which recovered 0x42082e00 in 2,011 calls in two weeks), requires the stored signer (slot 3, signer()), and reverts 0xf16e4fe2 otherwise; it then pulls the user's tokens and calls the router at utb() (0x1b6257ca). Orders sent straight to this address from blocks 26,418,999 to 26,438,999 (found through the fee events of 0x3d2d2538 in the same transactions): 142, all 0x0c751e0b. Of the 30 that pass in an eth_call at the block before, 7 fail with 3,100 less gas. Bisect from the original sender with the same calldata and value 0: 0x7ccd0a19 (block 26,420,092, 0x4aeca658) limit 794,561, least 793,049, margin 1,512; 0x5f4ddca7 1,515; 0x6741fc13 1,809; 0x3ba821d7 1,515 (all 0x4aeca658); 0x4f9d4d2f (0x7688cdb9, an EIP-7702 account) 1,806; 0x18f1a75c (0x0cf2dfb4) 1,520; 0x22cbd560 (0x59a499a7) margin 1,680. The study's replay 0x117d218a (0x4aeca658, limit 795,312, margin 5,179 by the same bisect) passes today and reverts under EIP-8151 at its sender's limit, so the order costs more than 5,179 extra there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery's STATICCALL passes GAS, all but 1/64 of what remains.
- Ruled out: the signer taking code: 0x42082e00 has no code and nonce 0; the replay with a delegation at the signer fails the same way, so the failure is the gas price, not the key.
- Ruled out: a relayer between sender and order: the tight orders were sent straight to this address by their users' accounts; orders through the ERC-4337 entry point are that contract's gas question, not this card.
- Ruled out: most orders are not tight: 23 of the 30 checked pass with 3,100 less than their limits.
- Ruled out: the stored signer notice is the separate card a6f6e791-rotate-signer-before-migrating on this address (the admin can replace the signer); this card is about the gas price with nobody migrating.

### Questions

- No eip8151_more_gas run of 0x117d218a is in the dossier; if the study has one, please add it so that more gas fixing it rests on a run, not on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
