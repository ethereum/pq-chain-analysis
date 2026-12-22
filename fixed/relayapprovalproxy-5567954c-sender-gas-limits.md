---
id: relayapprovalproxy-5567954c-sender-gas-limits
format: 2
title: Relay approval proxy calls with tight gas limits fail under EIP-8151
status: confirmed
severity: LOW
justification: A real call fails at its sender's gas limit under the change; the same call with more gas succeeds.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5567954cd026cebfe486062cb75848e0f1c12e58'
  name: RelayApprovalProxy
  code: verified
  code_url: https://etherscan.io/address/0x5567954cd026cebfe486062cb75848e0f1c12e58#code
  copies: 1
  upgradeable: 'no'
  admin: '0x463cb782c8dd0a1887b77336dff74d60f006f56e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Re-estimate gas limits for these calls under EIP-8151: this call used only 6,200 more gas yet failed at
  its 498,191 limit.'
evidence_level: executed
checks:
- id: tx
  tx: '0xd17db029706768f1514208a89d4f974737eacd977a3afc35ae91dc2430454aa2'
  to: '0x5567954cd026cebfe486062cb75848e0f1c12e58'
  ok: true
  says: a real transaction sent to this proxy succeeded
  for:
  - action
  - evidence-1
  - what
- id: r-today
  replay: '0xd17db029706768f1514208a89d4f974737eacd977a3afc35ae91dc2430454aa2'
  run: today
  ok: true
  says: the replay reproduces the real receipt
  for:
  - action
  - evidence-1
  - what
- id: r-8151
  replay: '0xd17db029706768f1514208a89d4f974737eacd977a3afc35ae91dc2430454aa2'
  run: eip8151
  ok: false
  says: under EIP-8151, at its sender's gas limit, it reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r-more
  replay: '0xd17db029706768f1514208a89d4f974737eacd977a3afc35ae91dc2430454aa2'
  run: eip8151_more_gas
  ok: true
  says: with 300,000 more gas it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x5567954cd026cebfe486062cb75848e0f1c12e58'
  file: src/RelayApprovalProxy.sol
  line: 160
  has: function transferAndMulticall(
  says: the entry point the transaction called
  for:
  - evidence-2
  - what
- id: fwd
  source: '0x5567954cd026cebfe486062cb75848e0f1c12e58'
  file: src/RelayApprovalProxy.sol
  line: 194
  has: 'returnData = IRelayRouter(ROUTER).multicall{value: msg.value}('
  says: the calls go to the router with all remaining gas
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5567954c, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Relay approval proxy calls with tight gas limits fail under EIP-8151. This Relay proxy pulls
    the caller''s tokens and forwards the call to Relay''s router; here the call minted through SeaDrop, which checks
    a signature. Replayed under EIP-8151 the real transaction reverts at its sender''s gas limit; with 300,000 more
    gas it succeeds. ''Re-estimate gas limits for these calls under EIP-8151: this call used only 6,200 more gas
    yet failed at LOW PQ-18 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This Relay proxy pulls the caller's tokens and forwards the call to Relay's router; here the call minted through SeaDrop, which checks a signature. Replayed under EIP-8151 the real transaction reverts at its sender's gas limit; with 300,000 more gas it succeeds.

## Evidence

- [This transaction](https://etherscan.io/tx/0xd17db029706768f1514208a89d4f974737eacd977a3afc35ae91dc2430454aa2) succeeded; replayed under EIP-8151 it reverts, and with 300,000 more gas it succeeds.
- [transferAndMulticall](https://etherscan.io/address/0x5567954cd026cebfe486062cb75848e0f1c12e58#code) forwards the calls to the router with no fixed gas amount.

## Reviewer notes

### Mechanism

Transaction 0xd17db029 from 0xac96...d9d4, an account with no code (gas limit 498,191), called transferAndMulticall (selector 0xf9e4bab4, line 160), which needs no signature itself and forwards the calls to the Relay router with all gas (line 194). In the call path SeaDrop code 0x00005ea0 recovers a signer. It used 440,430 gas today. On the fork engine under EIP-8151 it reverts at the sender's limit; with 300,000 more gas it succeeds using 446,630, 6,200 more than today and still below the original limit, so the failure is in gas left to an inner call, and more gas alone fixes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in this proxy: line 194 forwards all gas, and the replay with 300,000 more gas succeeds.
- Ruled out: A signature checked by this proxy itself: transferAndMulticall verifies none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
