---
id: plums-62728e6c-sender-gas-limits
format: 2
title: Plums withdrawal requests sent with tight gas limits revert under EIP-8151
status: candidate
severity: LOW
justification: Requests with tight limits estimated before activation revert; a real one had a limit 151 above the
  least that passes.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62728e6ca081b8a253f792980736608e13d45d79'
  name: Plums
  code: verified
  code_url: https://etherscan.io/address/0x83392ef8b9e67103ad170ad0c6b1d9b27a31ee45#code
  proxy_of: '0x83392ef8b9e67103ad170ad0c6b1d9b27a31ee45'
  copies: 2
  family: ee4900bce889d487962e9f7cb6402b2c
  upgradeable: 'yes'
value:
  usd: 3845
  basis: held
activity:
  txs_90d: 179
impact: liveness
action: Withdrawing users' wallets, and any Plums app setting their gas limit, should re-estimate beginWithdrawal
  gas after EIP-8151 activates.
evidence_level: executed
checks:
- id: bw
  source: '0x83392ef8b9e67103ad170ad0c6b1d9b27a31ee45'
  file: contracts/abstract-migration/Plums.sol
  line: 142
  has: function beginWithdrawal(
  says: beginWithdrawal starts a withdrawal
  for:
  - what
- id: rec
  source: '0x83392ef8b9e67103ad170ad0c6b1d9b27a31ee45'
  file: contracts/abstract-migration/Plums.sol
  line: 151
  has: if (ECDSA.recover(_hashTypedData(_message), _signature) != signer)
  says: beginWithdrawal requires an ECDSA signature of the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: sc
  source: '0x83392ef8b9e67103ad170ad0c6b1d9b27a31ee45'
  file: solady/src/utils/ECDSA.sol
  line: 70
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: the recovery calls the precompile with the gas left, no fixed amount
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proxy
  source: '0x62728e6ca081b8a253f792980736608e13d45d79'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy delegates with no fixed gas amount
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x62728e6ca081b8a253f792980736608e13d45d79'
  fn: signer()(address)
  is: '0x621497209057bb725418ebf39a5d738febaa3075'
  says: the stored signer at the block
  for:
  - what
- id: paused
  call: '0x62728e6ca081b8a253f792980736608e13d45d79'
  fn: paused()(bool)
  is: 'false'
  says: Plums is not paused at the block
  for:
  - what
- id: t1
  tx: '0x994683b77abdfe1f05022016ccdc48d7ca6597f337d226d293d9a367a12160b3'
  to: '0x62728e6ca081b8a253f792980736608e13d45d79'
  ok: true
  says: a real beginWithdrawal sent to this proxy succeeded
  for:
  - evidence-2
  - justification
  - what
- id: t1-today
  replay: '0x994683b77abdfe1f05022016ccdc48d7ca6597f337d226d293d9a367a12160b3'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - evidence-2
  - justification
  - what
- id: t1-8151
  replay: '0x994683b77abdfe1f05022016ccdc48d7ca6597f337d226d293d9a367a12160b3'
  run: eip8151
  ok: false
  says: under EIP-8151 with its own limit, it reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: t2
  tx: '0x57580ccedb4f399f96f8c78c8d41445631380e4f0d921d5c57dc27892fa0fdd5'
  to: '0x62728e6ca081b8a253f792980736608e13d45d79'
  ok: true
  says: a second real beginWithdrawal, from another sender, sent with a limit 184 above the least that passes
  for:
  - notes
- id: t3
  tx: '0xc3b3e0f84c6f27844e78e518a3070553b1d2aa4fdf04a73d161cc7f1b8f32bc2'
  to: '0x62728e6ca081b8a253f792980736608e13d45d79'
  ok: true
  says: a beginWithdrawal sent with a wide limit
  for:
  - notes
- id: t3-8151
  replay: '0xc3b3e0f84c6f27844e78e518a3070553b1d2aa4fdf04a73d161cc7f1b8f32bc2'
  run: eip8151
  ok: true
  says: that wide-limit request passes under EIP-8151
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-62728e6c, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Requests sent with limits estimated before activation revert'' is too broad:
    t3 0xc3b3...2bc2 used the same pre-activation estimate (77,897) padded 1.5x and passes under EIP-8151. Say:
    ''Requests sent with tight limits estimated before activation revert (a real one was 151 gas above the least
    that passes, another 184); a wider limit or a new estimate covers the cost.''; action: name who sets the limit.
    The requests are sent by the withdrawing users from their own accounts (sender =  (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Plums (proxy, 2 addresses): beginWithdrawal recovers the stored signer (cold, +3,100) through Solady
    staticcall(gas()) with no fixed gas; users'' own requests had limits 151 and 184 above the least that passes
    (author''s and refuter''s bisects); t1 reverts in the EIP-8151 replay. LOW PQ-18, liveness, candidate (no more-gas
    run). Refuter objected to the justification''s overreach and the action''s addressee; the reader applied both
    and resubmitted ACCEPTED.'
related: []
---

## What happens

Plums starts a USDC withdrawal through beginWithdrawal only with an ECDSA signature of its stored signer, recovered with all but 1/64 of the gas left. Under EIP-8151 the recovery costs more, and a real request sent with a limit just above what it needed reverts as sent.

## Evidence

- [beginWithdrawal](https://etherscan.io/address/0x83392ef8b9e67103ad170ad0c6b1d9b27a31ee45#code) recovers the signer with ECDSA, calling the precompile with the gas left, not a fixed amount.
- [A real withdrawal request](https://etherscan.io/tx/0x994683b77abdfe1f05022016ccdc48d7ca6597f337d226d293d9a367a12160b3) succeeded; replayed under EIP-8151 with the limit it was sent with, it reverts.

## Reviewer notes

### Mechanism

The proxy delegates with no fixed gas amount (Proxy.sol 31). beginWithdrawal (Plums.sol 142-171) hashes nonce, amount and recipient, and line 151 requires ECDSA.recover of the typed hash to equal the stored signer; solady's recover (ECDSA.sol 50-75) calls the precompile with staticcall(gas(), 1, ...), no fixed gas. EIP-8151 raises that recovery's cost by up to 3,100 for this signer. Bisect by eth_call at the block before, from the original sender with the same calldata and value 0: tx 0x9946...60b3 (block 26,414,753, sender 0xdcca...36e7) passes with 77,746 at least and was sent with 77,897, a limit 151 above the least that passes; tx 0x5758...fdd5 (block 26,396,133, sender 0xaeeb...932e) needs 74,902 and was sent with 75,086, 184 above. The first replays as sent today and reverts under EIP-8151. At the block Plums is not paused and its signer 0x6214...3075 has no code.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A gas amount fixed in the code: the recovery gets gas() (ECDSA.sol line 70) and the proxy delegates gas() (Proxy.sol line 31), so the sender's limit decides.
- Ruled out: Another signed step in 0x9946...60b3: it calls this proxy directly with one beginWithdrawal and one recovery.
- Ruled out: Every sender failing: tx 0xc3b3...2bc2 (sender 0xb258...c28c) was sent with 116,845, 39,099 above the least that passes (77,746), and replays under EIP-8151 as sent.
- Ruled out: The signer's migration notice is the separate card plums-62728e6c-rotate-signer-before-migrating; not folded here.

### Questions

- The dossier has no eip8151_more_gas run for 0x994683b77abdfe1f05022016ccdc48d7ca6597f337d226d293d9a367a12160b3, so that a higher limit lets it pass rests on the code fixing no gas amount (Proxy.sol line 31, ECDSA.sol line 70) and gives no figure for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
