---
id: contract-35009e41-sender-gas-limits
format: 2
title: Signed claims and cancels with tight gas limits fail at the new recovery price
status: candidate
severity: LOW
justification: Real claims and cancellations had limits 5 to 209 above the least that passes, below the 3,100 a
  cold recovery adds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x35009e41121ffebaa412e4c257d5634daf8bf0b1#code
  proxy_of: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfab383d576f48d9ab41a2fd6efcbbc47d4f8872a'
value:
  usd: 1857
  basis: held
activity: {}
impact: liveness
action: Have the wallets of claim and cancellation senders, which set the gas limit, re-estimate it under EIP-8151.
evidence_level: executed
checks:
- id: impl
  storage: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  says: the proxy runs implementation 0xc38eb82a
  for:
  - what
- id: sel-claim
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 632e4dbe8f
  says: the implementation dispatches the claim function 0x2e4dbe8f
  for:
  - what
- id: permitter
  storage: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  slot: '0x3'
  is: '0x0000000000000000000000004044a447f4b5f45e9ed29899c2daef9f626143e1'
  says: the stored permitter is 0x4044a447, the signer the replays recover
  for:
  - what
- id: ecr
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 805260015afa156112335781
  says: the recovery is a staticcall to precompile 1 with all but 1/64 of the gas
  for:
  - action
  - evidence-3
  - justification
  - what
- id: tx1
  tx: '0x1b181bef03e4431d6137c08cde74f82597e652635ea85c7e040258ae1a278938'
  to: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  ok: true
  says: the first tight claim was sent to this proxy and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0x696e89fff247fb4dd0f380534df1c0db55d505a9f86fc97ef0c621dd40efd23c'
  to: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  ok: true
  says: the second tight claim was sent to this proxy and succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  is: '1029052900000000000'
  says: the pool holds 1.03 WETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  is: '51461'
  says: the pool holds 0.05 USDT
  for:
  - notes
- id: sender
  code: '0xfdb9eb0a190944f7904c52606e27986aed04a701'
  is: empty
  says: the claim sender is a plain account that sets its own gas limit
  for:
  - action
- id: r1-today
  replay: '0x1b181bef03e4431d6137c08cde74f82597e652635ea85c7e040258ae1a278938'
  run: today
  ok: true
  says: the first claim succeeds as sent today
  for:
  - evidence-1
  - what
- id: r1-eip
  replay: '0x1b181bef03e4431d6137c08cde74f82597e652635ea85c7e040258ae1a278938'
  run: eip8151
  ok: false
  says: the first claim reverts under EIP-8151 with its sender's gas limit
  for:
  - evidence-1
  - justification
  - what
- id: r2-today
  replay: '0x696e89fff247fb4dd0f380534df1c0db55d505a9f86fc97ef0c621dd40efd23c'
  run: today
  ok: true
  says: the second claim succeeds as sent today
  for:
  - evidence-2
  - what
- id: r2-eip
  replay: '0x696e89fff247fb4dd0f380534df1c0db55d505a9f86fc97ef0c621dd40efd23c'
  run: eip8151
  ok: false
  says: the second claim reverts under EIP-8151 with its sender's gas limit
  for:
  - evidence-2
  - justification
  - what
- id: r2-deleg
  replay: '0x696e89fff247fb4dd0f380534df1c0db55d505a9f86fc97ef0c621dd40efd23c'
  run: eip8151_signer_delegated
  ok: false
  says: 'with a delegated permitter that still recovers, the claim also reverts: the gas limit is the cause'
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'a successful recovery reads the recovered account''s code: 3,100 more gas when that account is cold, 200
    when warm'
  for:
  - justification
  - what
- id: sel-cancel
  bytecode: '0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1'
  has: 63c8543019
  says: the implementation dispatches the signed cancel 0xc8543019
  for:
  - what
- id: c1
  tx: '0x24b5773d5558bb839c94fe5c80ef305ec9c9cd888f819bfd2ee75649f7af5515'
  to: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  ok: true
  says: signed cancellation, limit 45,276, least 45,079
  for:
  - what
- id: c2
  tx: '0xd3baa6b4cb38ae9e922bc01619df84bcac020a221be53f7d7154ccd078ae3fdf'
  to: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  ok: true
  says: signed cancellation, limit 45,276, least 45,079
  for:
  - what
- id: c3
  tx: '0x1a591891e568d46e2d0233bba42d461a1964854b6a4bf09dc8c0bd49416132f7'
  to: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  ok: true
  says: signed cancellation, limit 45,276, least 45,079
  for:
  - what
- id: c4
  tx: '0xf4a46cec91c82a396d7201d7aebc34c72aab339c7756939bfd9474eed3307896'
  to: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  ok: true
  says: signed cancellation, limit 45,276, least 45,079
  for:
  - what
- id: cancel-logs-a
  logs: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  topic: '0xf8f46e0bf4fa4cf9cdb8912b0c1ab803aab271224f1b6528a5e0ffb4e47dbe9a'
  from: 26400792
  to: 26400813
  count: 2
  says: two ClaimCancelled events from the first two cancellations
  for:
  - notes
- id: cancel-ok
  call: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  data: '0xc854301900000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000fdb9eb0a190944f7904c52606e27986aed04a7010000000000000000000000000000000000000000000000000000000000000f34000000000000000000000000000000000000000000000000000007dba821800000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004191f33e7fc69dcb4af585beaa76fef79e2fe20f4d61469a0e7198458cf34746d27ef97e66352e2f738065602999f17b0414f24e0a189d30dc7990a22761db09bc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xfdb9eb0a190944f7904c52606e27986aed04a701'
  at: 26400791
  is: 0x
  says: the first cancellation passes as sent at the block before
  for:
  - notes
- id: cancel-badsig
  call: '0x35009e41121ffebaa412e4c257d5634daf8bf0b1'
  data: '0xc854301900000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000fdb9eb0a190944f7904c52606e27986aed04a7010000000000000000000000000000000000000000000000000000000000000f34000000000000000000000000000000000000000000000000000007dba821800000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004191f33e7fc69dcb4af585beaa76fef79e2fe20f4d61469a0e7198458cf34746127ef97e66352e2f738065602999f17b0414f24e0a189d30dc7990a22761db09bc1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xfdb9eb0a190944f7904c52606e27986aed04a701'
  at: 26400791
  reverts_with: 'GamePool: Invalid signature'
  says: 'the same cancellation with one changed signature nibble reverts: it is checked against the permitter'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-35009e41, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/what-2/title: the card covers only claims, but the same sender''s signed cancellations
    (0xc8543019, emits ClaimCancelled, permitter-signed) were the pool''s latest calls before the block (4 txs,
    26,400,792-26,408,859, e.g. 0xf4a46cec) with limit 45,276 vs least 45,079, margin 197 < 3,100. Fix: title ''Signed
    claims and cancellations sent with tight gas limits fail at the new recovery price''; add to What happens ''Signed
    claim cancellations from the same sender had limits 197 above the least,  (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (proxy of the removed implementation 0xc38e...90b1; the failing transactions''
    contract): claims and signed cancellations recover the stored permitter (cold, +3,100) with no fixed gas; one
    plain sender''s claims had limits 5 and 209 above the least that passes and its cancellations 197 (author''s
    and refuter''s bisects); claim replays revert under EIP-8151; claims still possible (WETH and token 0x712b).
    LOW PQ-18, liveness, candidate (no more-gas run). Refuter''s cancellation objection applied by the reader with
    its checks; its whose=operator suggestion declined (Guard withdraw shows control).'
related: [contract-35009e41-rotate-signer-before-migrating]
---

## What happens

This pool pays a claim, or cancels one, when its stored permitter key has signed it, checked with ECDSA. Real claims had limits 5 to 209 above the least that passes, cancellations 197; EIP-8151 adds 3,100 gas to the cold recovery, so they revert.

## Evidence

- [A claim of 1 USDT on 12 Nov 2026](https://etherscan.io/tx/0x1b181bef03e4431d6137c08cde74f82597e652635ea85c7e040258ae1a278938) had a limit 5 above the least that passes; replayed, it succeeds today and reverts under EIP-8151.
- [The last claim found before the block](https://etherscan.io/tx/0x696e89fff247fb4dd0f380534df1c0db55d505a9f86fc97ef0c621dd40efd23c), same sender, had a limit 209 above the least; it too reverts under EIP-8151.
- The [implementation](https://etherscan.io/address/0xc38eb82ae302b5b3ef4f3cb66a4155d1947090b1#code) calls the ecrecover precompile with no fixed gas amount, so the sender's limit decides.

## Reviewer notes

### Mechanism

Unverified; read from the bytecode and a decompiler's output. The TransparentUpgradeableProxy runs implementation 0xc38eb82a. Claim 0x2e4dbe8f(amount, token, claimId, deadline, signature) checks the per-token limit, the claim-id bitmap, then hashes the claim with the eth_sign prefix and recovers the 65-byte signature with OpenZeppelin ECDSA (low-s check, staticcall to precompile 1 with all but 1/64 of the gas), compares the result with the permitter stored in slot 3 (0x4044a447) and transfers the token to the caller. The permitter address is touched by nothing else in these transactions (empty access lists), so its code read is cold: 3,100 more gas. Claims 0x1b181bef (block 26,400,722, limit 93,480) and 0x696e89ff (block 26,400,782, limit 76,312), 1 USDT each from 0xfdb9eb0a to this proxy: eth_call bisects at the block before, from that sender with the same calldata and zero value, give least limits of 93,475 and 76,103 (margins 5 and 209). All five Claim logs in blocks 26,389,000 to 26,438,999 are from this sender; the other three had margins of 209, 143 and 209. The study's replays of both succeed today (92,530 and 75,430 gas used) and revert under EIP-8151 with the sent limits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the signer-code run of 0x696e89ff reverts at 43,446 gas because a permitter with real code recovers nothing and the check fails early; its delegated-signer run, where the key still recovers, reverts at 75,636 like the plain EIP-8151 run (r2-deleg), so the failure with nobody migrating is the gas limit. No eip8151_more_gas run is listed: that a higher limit passes rests on the recovery forwarding all but 1/64 of the gas. The permitter is stored and replaceable (setPermitter 0x48b103c5): a separate rotate-signer notice, queued under the implementation 0xc38eb82a, not this proxy.
- Ruled out: fixed-gas-recovery: the precompile call forwards all but 1/64 of the gas; no constant gas amount.
- Ruled out: the implementation 0xc38eb82a as the card's address: removed in review; the failing transactions call this proxy.
- Ruled out: whose: the pool's 1.03 WETH, 0.05 USDT and dust USDtb are paid out by claims; who funded it is not shown, left unset. A 1 USDT claim like the replayed ones also needs the pool refilled with USDT; WETH claims draw on the 1.03 WETH.

### Questions

- No eip8151_more_gas replay is listed for either claim; that a higher limit lets it pass under EIP-8151 rests on the recovery forwarding all but 1/64 of the gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
