---
id: contract-c67de4cb-sender-gas-limits
format: 2
title: Claims sent through this router with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: '24 of 173 claim txs had 16-2,666 gas spare, under the 3,100+ added: 17 revert, 7 skip a claim; senders
  can raise it.'
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  code: bytecode
  code_url: https://etherscan.io/address/0xc67de4cbe5e470a0a94a94da3810ccb692148651#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7245273488c0be09755b24ada3450e79420ddbdb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have claim front ends and users' wallets, which set these gas limits, estimate router claims under EIP-8151
  rules.
evidence_level: onchain
checks:
- id: router-name
  call: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  fn: router()(address)
  is: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  says: the claim contract names this address as its router
  for:
  - what
- id: signer
  storage: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  slot: '0x4'
  is: '0x000000000000000000000000f6c03082a485f52093abc297fc59c63e0adaefdc'
  says: the claim contract's stored signer is 0xf6c03082
  for:
  - what
- id: signer-code
  code: '0xf6c03082a485f52093abc297fc59c63e0adaefdc'
  is: empty
  says: the signer has no code; nothing else in a claim touches it, so its recovery is cold
  for:
  - what
- id: rec-all-gas
  bytecode: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  has: 60015afa
  says: the claim contract's one recovery (PUSH1 1, GAS, STATICCALL) gets no fixed gas amount
  for:
  - what
- id: call-all-gas
  bytecode: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  has: 5af1
  says: the router's one CALL is given GAS
  for:
  - action
  - evidence-3
  - what
- id: oog-revert
  bytecode: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  has: 634662b5a560e11b
  says: the router builds error 0x8cc56b4a, which it reverts with when a call ran out of gas
  for:
  - evidence-3
  - what
- id: paused
  call: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - what
- id: claim-log-17
  logs: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  topic: '0x6c0c5e01c2179f4fb251fe6a07e95ebc099143a2ff93b808ac5f4b3338262a42'
  from: 26438906
  to: 26438906
  count: 1
  says: the claim in 0xfbf4953e succeeded (block 26,438,906)
  for:
  - evidence-1
  - what
- id: claim-log-16
  logs: '0x464f9caf42f5ab295c46f74bf6666b7381c8a60b'
  topic: '0x6c0c5e01c2179f4fb251fe6a07e95ebc099143a2ff93b808ac5f4b3338262a42'
  from: 26431522
  to: 26431522
  count: 1
  says: the claim in 0x2450f76b succeeded (block 26,431,522)
  for:
  - evidence-2
- id: s16-code
  code: '0x6868ac4f9b92421c0b8d4c6b39cb38fd87acf394'
  is: delegation
  says: the sender of 0x2450f76b is a user account with an EIP-7702 delegation
  for:
  - action
- id: s17-code
  code: '0xc08b1274b4ab138265e4bc107c71493783069ce3'
  is: delegation
  says: the sender of 0xfbf4953e is a user account with an EIP-7702 delegation
  for:
  - action
- id: t1
  tx: '0x18e3955eca533bc10a7de362789dcb8bf01985b6b069a1fe62d4d91f3aa91468'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0x89d60c34: limit 144,364, least that passes 144,260 (eth_call bisect)'
  for:
  - justification
  - what
- id: t2
  tx: '0xcd64c02092192554fa7a43a2a6fa74c2f7ad8e9b51b732ade9880adb69f1324a'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0x89d60c34: limit 144,340, least that passes 144,236 (eth_call bisect)'
  for:
  - justification
  - what
- id: t3
  tx: '0x5824c9d975489793140ce5777aa0ce006237e12b83face4dc42f245348f7a669'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claims (2) from 0x530b3023: limit 201,958, least that passes 201,651 (eth_call bisect)'
  for:
  - justification
  - what
- id: t4
  tx: '0xec499ea0e8ea4f0020cd2710722400a7ee18b1963791f42558d73640dbe56fdf'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0xc496398f: limit 147,039, least that passes 146,890 (eth_call bisect)'
  for:
  - action
  - justification
  - what
- id: t5
  tx: '0x9e7e27aaebaf3bd65c39d5285fbf354046f878786ca9e0401bcf92ea240925df'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0xc85ef9b2: limit 144,340, least that passes 144,236 (eth_call bisect)'
  for:
  - justification
  - what
- id: t6
  tx: '0xcbaa7d9f19e7c0b024d23ae9baea072c3302c0758c9dc625721998ec37832073'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0xf27edfb1: limit 143,839, least that passes 143,686 (eth_call bisect)'
  for:
  - justification
  - what
- id: t7
  tx: '0x9cdd5a3edb756827553ed895c14ecfa51e0aa57843f312a71a8477ddb96e97c6'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0x00f96bec: limit 202,848, least that passes 202,197 (eth_call bisect)'
  for:
  - justification
  - what
- id: t8
  tx: '0x509e183792f97079740a6bc9c9ce4096391ea22a44a251831287a42a8c6fb6bc'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0x578a2c9b: limit 144,352, least that passes 144,248 (eth_call bisect)'
  for:
  - justification
  - what
- id: t9
  tx: '0x19998d62500169b538ab93dfcf27c90fcc0d80ad86b2cc179fa20741d74e83c8'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0xb16a4728: limit 143,851, least that passes 143,698 (eth_call bisect)'
  for:
  - justification
  - what
- id: t10
  tx: '0x87ed66da038a50c68a18eb7cc60ec635ce8a1a1ef9dbb046a469b10950fa14de'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0x5dab66cd: limit 141,165, least that passes 141,056 (eth_call bisect)'
  for:
  - justification
  - what
- id: t11
  tx: '0x7218469ad30d8a9a8ba39629c77730f234fd850c232415a668e88aefc4f1f1f7'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claims (2) from 0xaf2c640e: limit 204,754, least that passes 204,372 (eth_call bisect)'
  for:
  - justification
  - what
- id: t12
  tx: '0xcfb88ada17d80300ba32661dee0eb8d8df7baa62a93d8322872c2e7dec40bd22'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claims (2) from 0xcccd2986: limit 301,599, least that passes 298,933 (eth_call bisect)'
  for:
  - justification
  - what
- id: t13
  tx: '0xf8967fd749325968c791de98f4228ecd96ea130af04cfaf006fd45653ea69aed'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0xf5c8d82b: limit 144,364, least that passes 144,260 (eth_call bisect)'
  for:
  - justification
  - what
- id: t14
  tx: '0x3b9dfa9b19d93df528e866554c1625ffc855160d455da92c62c5f32538fae1e2'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0x8248b8eb: limit 144,340, least that passes 144,236 (eth_call bisect)'
  for:
  - justification
  - what
- id: t15
  tx: '0xeaa618ed9903c5855bf2f65fbc1d7bf2a246b17e5001b93468fc48bff5afcbb2'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0xdaed2876: limit 169,121, least that passes 167,868 (eth_call bisect)'
  for:
  - justification
  - what
- id: t16
  tx: '0x2450f76bef2c9d3d0ca4767fa1be920881c0001060629b1b10c1caf342a7bed7'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0x6868ac4f: limit 158,468, least that passes 158,428 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: t17
  tx: '0xfbf4953e86e45401668e6847ecacebb60e603326b0ed61050854b01e0f345e9d'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'claim (1) from 0xc08b1274: limit 147,039, least that passes 146,890 (eth_call bisect)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more when the recovered address is cold and 200 more when warm
  for:
  - justification
  - what
- id: oog-test
  bytecode: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  has: 603f9893985a91041015
  says: after a failed call the router compares gasleft with the gas before the call / 63 and reverts with 0x8cc56b4a
    only when gasleft is at ...
  for:
  - what
- id: x1
  tx: '0x14640c3933f82f0f49bfbcc0bc5514011b7cbf302a242ff1e3dcede3936f6f58'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: '1 claim then a 0xe4661ea5 claim; limit 408,674; eth_call at 26,420,967 from 0x0391e547: 408,658 returns
    2, 408,657 returns 1 without ...'
  for:
  - what
- id: x2
  tx: '0xb8122bdd032516cea9fe1aabaff36bf8806c80358a8c54b01b58a939cc49f4f0'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'limit 394,246; eth_call from 0x787986e9: 394,075 returns 2, 394,074 returns 1 (171 spare)'
  for:
  - what
- id: x3
  tx: '0x962af05040f4ab6befde019738e763961f333ac07df1fbb195fc8ea7f4b57448'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: '2 claims then a 0xe4661ea5 claim; limit 486,299; eth_call from 0x281e3d09: 485,671 returns 3, 485,670 returns
    2 (628 spare)'
  for:
  - what
- id: x4
  tx: '0xa5091273547a741a008a4349c931b040a90f35f335588fd8f4e8340dfa6895ba'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'limit 364,961; eth_call from 0x508bcbc1: 364,242 returns 2, 364,241 returns 1 (719 spare)'
  for:
  - what
- id: x5
  tx: '0x1ce6b2dba4fd648ab5f55c53756f5f986e154d607eeb503d14097c5e8ede4378'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'limit 379,672; eth_call from 0x508bcbc1: 378,862 returns 2, 378,861 returns 1 (810 spare)'
  for:
  - what
- id: x6
  tx: '0x3fc8a4f18d8e06b07e9b060965301a3826e3beba19b1647e85603bd2f0caf8a6'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: 'limit 942,189; eth_call from 0x9932dfd1: 940,897 returns 2, 940,896 returns 1 (1,292 spare)'
  for:
  - what
- id: x7
  tx: '0x01b25c3ee3f864f38911339d42475454fd90eb53acf62d5db218c5908e836dc4'
  to: '0xc67de4cbe5e470a0a94a94da3810ccb692148651'
  ok: true
  says: '2 claims then a 0xe4661ea5 claim; limit 364,960; eth_call from 0x57a266a3: 363,126 returns 3, 363,125 returns
    2 (1,834 spare)'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c67de4cb, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: 24 of 173 claim transactions are short, not 17. Eth_call bisects at
    the block before, from the sender with the same calldata and value 0, find 7 more (0x14640c39 16 spare, 0xb8122bdd
    171, 0x962af050 628, 0xa5091273 719, 0x1ce6b2db 810, 0x3fc8a4f1 1,292, 0x01b25c3e 1,834). In these 7 the router
    does not revert: it skips the following claim from 0xe4661ea5 and still succeeds. Fix what-2: ''Of 173 claim
    transactions, 17 (40 to 2,666 gas spare) revert under the 3,100 or more (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (unverified claims router; the failing transactions'' contract): forwards
    claims to 0x464f...a60b (one cold recovery each) then to 0xe466...67df; of 173 claim transactions, 17 (40-2,666
    spare) revert and 7 (16-1,834) skip a later claim under EIP-8151 (author''s and refuter''s bisects). LOW PQ-18,
    liveness, candidate (no more-gas run). Refuter''s count and router-behaviour fixes applied by the reader with
    its checks; resubmitted ACCEPTED.'
related: []
---

## What happens

This router forwards users' claims to 0x464f...a60b, which checks one ECDSA signature per claim, then to 0xe466...67df. Of 173 claim transactions, 17 (40 to 2,666 spare) revert under the 3,100 or more EIP-8151 adds; 7 (16 to 1,834 spare) succeed but skip their 0xe466...67df claim.

## Evidence

- [A claim on 2026-11-18](https://etherscan.io/tx/0xfbf4953e86e45401668e6847ecacebb60e603326b0ed61050854b01e0f345e9d), the last tight one found, set a limit 149 above the least that passes.
- [A claim on 2026-11-17](https://etherscan.io/tx/0x2450f76bef2c9d3d0ca4767fa1be920881c0001060629b1b10c1caf342a7bed7) set a limit 40 above the least that passes.
- The [router's code](https://etherscan.io/address/0xc67de4cbe5e470a0a94a94da3810ccb692148651#code) gives each call no fixed gas amount and skips a failed call unless it used up nearly all its gas.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. a0d44f58 (Pausable, not paused) takes a list of calls; type 2 calls d7aada81 (claim) on the named target with the caller as user, types 0 and 1 call 82b25011 or fc62cce8. Each is a CALL given GAS; when a call ran out of gas (gas left under the gas before it / 63) the router reverts with 0x8cc56b4a, other failures emit CallFailed. 0x464f...a60b takes claims only from this router and recovers one signature per claim (GAS, no fixed amount) that must be its signer 0xf6c03082 (slot 4, no code). From the router's deployment (block 26,371,338) to the block, its targets' logs and its own give 758 router transactions; 208 carry claims (from 26,419,955), from 163 senders: 173 had every claim succeed, 35 only failed claims. Replayed by eth_call at the block before from the sender with the same calldata and value, all pass at their limit; 17 of the 173 revert at their limit minus 3,100 (one claim) or 3,300 (two claims; the second recovery is warm). Bisects give margins 40 to 2,666. For 0xfbf4953e the least that passes (146,890) returns 1; one less reverts with 0x8cc56b4a.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the router's CALL and the claim contract's recovery both take GAS; the senders' limits decide.
- Ruled out: the study's replay 0x09d457fe: its claim fails today at any limit (the router logs CallFailed for it), so it is not cited; the 35 transactions whose claims all failed today are left out of the counts, 4 of which are also tight.
- Ruled out: recoveries in the other targets: 0xe4661ea5e906cdf0925511efc0444406cdc267df and the clone 0x01781272cb4f056952ade36558c5c5727d8c7df9 (implementation 0xb7566619...717a) have no STATICCALL to address 1; only claims to 0x464f...a60b recover.
- Ruled out: a lasting stop: the tight senders are 16 different accounts (7 with an EIP-7702 delegation) whose wallets set the limit per transaction; an estimate made after activation includes the new cost.
- Ruled out: the claim contract 0x464f...a60b itself: its gas row was removed, as only this router (and DelegationManager, a carded row) send its claims; its signer's migration notice is a separate card.
- Ruled out: whose: the router holds nothing; the claims pay from 0x464f...a60b, whose value is that contract's, so whose is left unset.

### Questions

- No eip8151_more_gas run of a successful tight claim exists (the dossier's tight replay 0x09d457fe fails today at any limit), so that a higher limit lets these claims pass rests on the code giving each call and the recovery all but 1/64 of the remaining gas, and gives no figure for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
