---
id: escrow-3aeca278-sender-gas-limits
format: 2
title: Signed escrow withdrawals sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: 24 of 24 signed batches left 620-684 gas spare, below the 6,200 more; the dispatcher can raise its
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  name: Escrow
  code: verified
  code_url: https://etherscan.io/address/0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724#code
  proxy_of: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  copies: 7
  family: ce9296d1307fffa7e671431bac79b842
  upgradeable: 'yes'
  admin: '0x0b42c0b14e9d95bfa26c5e7cacbc047c3a28e4a1'
value:
  usd: 236
  basis: held
activity:
  txs_90d: 426
impact: liveness
action: Have dispatcher 0x9ea8fb69...3fe7 re-estimate its batchWithdrawWithTimelock gas limits under EIP-8151 rules
  before activation.
evidence_level: executed
checks:
- id: batch
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/escrow/Escrow.sol
  lines:
  - 752
  - 754
  has: onlyTreasuryDispatch
  says: batchWithdrawWithTimelock is sent by a treasury dispatch key or the admin
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/escrow/Escrow.sol
  line: 785
  has: MultisigLib.verifySignaturesWithId(
  says: each request's signatures are verified before it is paid or scheduled
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/lib/MultisigLib.sol
  line: 103
  has: address signer = SignatureLib.recoverSigner(
  says: every signature in the request is recovered in a loop
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/lib/MultisigLib.sol
  lines:
  - 116
  - 121
  has: uint8 bitmap = signerBitmap[signer];
  says: a recovered signer counts only if the stored signer groups hold it
  for:
  - what
- id: ecr
  source: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  file: contracts/lib/SignatureLib.sol
  line: 211
  has: return ecrecover(digest, signature.v, signature.r, signature.s);
  says: the recovery is a plain ecrecover with no gas amount in the source
  for:
  - evidence-1
  - justification
  - what
- id: gas-all
  bytecode: '0x1264c5e1a8f6cb60af8fa8b19755da0a57d52724'
  has: 82805260015afa
  says: 'the call to the recovery precompile takes GAS: no fixed gas amount'
  for:
  - evidence-1
  - justification
  - what
- id: disp-role
  call: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xdd7d143944313e9468ffd66e8786351a1538ac1bd6bac96fbbaac11d42f60a51'
  - '0x9ea8fb697981fe83599e3f90b0bd77e3a3253fe7'
  is: true
  says: 0x9ea8...3fe7 holds TREASURY_DISPATCH_ROLE
  for:
  - action
- id: disp-code
  code: '0x9ea8fb697981fe83599e3f90b0bd77e3a3253fe7'
  is: empty
  says: the dispatcher is an account without code that sets its own gas limit
  for:
  - action
- id: disp-n
  nonce: '0x9ea8fb697981fe83599e3f90b0bd77e3a3253fe7'
  is: 398
  says: the dispatcher's nonce at the block
  for:
  - action
- id: disp-later
  nonce: '0x9ea8fb697981fe83599e3f90b0bd77e3a3253fe7'
  min: 438
  at: 26538999
  says: the dispatcher kept sending after the block
  for:
  - action
- id: s1
  code: '0xe3437c39b4a985fb6f8980739215695ff53966de'
  is: empty
  says: signer 0xe343...66de has no code, so EIP-8151 still recovers it
  for:
  - what
- id: s2
  code: '0xd111d581c45965362f09e551163f591efca3fc47'
  is: empty
  says: signer 0xd111...3fc47 has no code, so EIP-8151 still recovers it
  for:
  - what
- id: tx-first
  tx: '0xc8f3690a72a6c86a2f2296e81a0efad6d6abd5d331d21690bf05639fba30b60a'
  to: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  ok: true
  says: 'first signed batch found, 2026-09-28: limit 122,243, least that passes 121,622 (eth_call bisect)'
  for:
  - action
  - justification
  - what
- id: tx-last
  tx: '0x1d884484bfff74162c975642a4cfaa3d4421289a2df56deeea75b095f27135e7'
  to: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  ok: true
  says: 'last signed batch found, 2026-11-17: limit 122,243, least that passes 121,622 (eth_call bisect)'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tx-c7f5
  tx: '0xc7f540c86037430b76f770e5117c59907d905c457e3b30c9d7ed6a9b284ec5be'
  to: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  ok: true
  says: 'a signed batch from 0x9ea8...3fe7: limit 122,230, least that passes 121,610 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-fec3
  tx: '0xfec371f069878a1f1e5b04a17983d5d812b95751da1106f62c9392edd9fa98e9'
  to: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  ok: true
  says: limit 170,012, least that passes 169,328 (eth_call bisect)
  for:
  - action
  - justification
  - what
- id: r-ok
  replay: '0xc7f540c86037430b76f770e5117c59907d905c457e3b30c9d7ed6a9b284ec5be'
  run: today
  ok: true
  says: replayed today it reproduces its receipt (98,121 gas)
  for:
  - evidence-2
  - justification
- id: r-fail
  replay: '0xc7f540c86037430b76f770e5117c59907d905c457e3b30c9d7ed6a9b284ec5be'
  run: eip8151
  ok: false
  says: under EIP-8151 it reverts at its 122,230 limit
  for:
  - evidence-2
  - justification
- id: upg
  logs: '0x3aeca27812d55af8c787a4277438ea01b39a73c4'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  from: 25825954
  to: 25825954
  count: 1
  has: 1264c5e1a8f6cb60af8fa8b19755da0a57d52724
  says: the current code was installed at block 25,825,954, before every signed batch
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more when the recovered address is cold
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3aeca278, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: not all 24 left about 620. The two-request batch 0xfec3 (block 26,374,725,
    limit 170,012) passes from 169,328 by eth_call at block 26,374,724, 684 spare, and needs 6,600 more for its
    two cold and two warm recoveries. Fix what-2 to: ''All 24 signed batches found in the 90 days to the block left
    620 to 684 gas above the least that passes; two cold recoveries cost 6,200 more (6,600 for the two-request batch),
    so they fail.'' Justification: ''24 of 24 signed batches left 620-6 (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Escrow proxy: signed batchWithdrawWithTimelock requests recover executive and manager signatures
    (cold, +6,200; +6,600 for a two-request batch) with no fixed gas; 24 of 24 signed batches from dispatcher 0x9ea8
    left 620-684 above the least that passes (both bisected); the replay reverts under EIP-8151. LOW PQ-18, liveness,
    candidate. Refuter''s 684 margin fix applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

This escrow pays withdrawals its dispatcher batches; each request needs signers' signatures, recovered with no fixed gas amount. All 24 signed batches found in the 90 days to the block left 620-684 gas above the least that passes; two cold recoveries add 6,200 (6,600 for two requests).

## Evidence

- [batchWithdrawWithTimelock](https://etherscan.io/address/0x3aeca27812d55af8c787a4277438ea01b39a73c4#code) checks each request's signatures with a plain ecrecover; the code sets no gas amount.
- [This batch](https://etherscan.io/tx/0xc7f540c86037430b76f770e5117c59907d905c457e3b30c9d7ed6a9b284ec5be) succeeds today and fails under EIP-8151 at its limit of 122,230, 620 above the least that passes.
- [The last signed batch found](https://etherscan.io/tx/0x1d884484bfff74162c975642a4cfaa3d4421289a2df56deeea75b095f27135e7), on 2026-11-17, set a limit 621 above the least that passes.

## Reviewer notes

### Mechanism

batchWithdrawWithTimelock (Escrow.sol 752-841) is open only to TREASURY_DISPATCH_ROLE or the admin. For each request it calls verifySignaturesWithId (785), which returns at once when the token's thresholds are zero (MultisigLib.sol 95) and otherwise recovers every signature with recoverSigner (103), a plain ecrecover (SignatureLib.sol 211) whose STATICCALL takes GAS (60015afa), and counts a signer only from the signerBitmap mapping (116-121). Signers 0xe343...66de and 0xd111...3fc47 have no code and are not the sender, so each recovery is cold under EIP-8151: 3,100 more; a second recovery of the same signer is warm, 200 more. Scan of all logs in blocks 25,791,000-26,438,999 (2,000-block reads, 403 transactions; the 132 without a sweep, funding or execute-only log were read): 65 batchWithdrawWithTimelock, all from 0x9ea8...3fe7 (no code, dispatch role); 41 carry no signature; 24 carry signatures, 23 with two, 0xfec371f0 with four (2 cold + 2 warm). eth_call at the block before, same sender, calldata, value 0: all 24 pass at their limit; 0xc8f3690a, 0x21c0f76f, 0x1d884484 pass from 121,622 (limit 122,243), 0xc7f540c8 from 121,610 (122,230); the other 20 fail 3,100 below their limit. 24 of 24 tight, first 2026-09-28, last found 2026-11-17, all on the code installed at block 25,825,954.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery's STATICCALL takes GAS (60015afa); the replay of 0xc7f540c8 reverts at the sender's own limit with 1,397 gas unused, the 1/64 left by the out-of-gas recovery call.
- Ruled out: a signer with code making the replay fail: both recovered signers have no code at the block, so EIP-8151 still returns them.
- Ruled out: the 41 batches with no signature: zero thresholds return before any recovery (MultisigLib.sol 95), so they gain nothing.
- Ruled out: other signed paths in use: setTokenMultisigThreshold and setTimelock carried two signatures in three transactions (blocks 25,839,901-25,847,304), each passing by eth_call 6,200 below its limit; the 13 later ones carry none. No Deposit or AdminWithdraw log and no withdrawWithTimelock or withdraw transaction in the window.
- Ruled out: copies: the study counts 7 addresses on this code; this one holds the family's value ($236 of $243).

### Questions

- No eip8151_more_gas replay exists for 0xc7f540c8...5be: does it succeed under EIP-8151 with 300,000 more gas? That a higher limit fixes it rests on the code giving the recovery all but 1/64 of the remaining gas, and the action gives no figure.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
