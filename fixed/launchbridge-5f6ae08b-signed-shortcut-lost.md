---
id: launchbridge-5f6ae08b-signed-shortcut-lost
format: 2
title: 'Blast launch bridge: a recipient with real code cannot sign for transition'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: the user can name another recipient, or move the funds to itself by a direct call.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f6ae08b8aeb7078cf2f96afb089d7c9f51da47d'
  name: LaunchBridge
  code: verified
  code_url: https://etherscan.io/address/0x0bd88b59d580549285f0a207db5f06bf24a8e561#code
  proxy_of: '0x0bd88b59d580549285f0a207db5f06bf24a8e561'
  copies: 1
  upgradeable: 'yes'
  admin: '0x67ca7ca75b69711cfd48b44ec3f64e469baf608c'
value:
  usd: 1455711
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users whose chosen recipient has real code to name another recipient or call transition for themselves.
evidence_level: source
checks:
- id: sig
  source: '0x0bd88b59d580549285f0a207db5f06bf24a8e561'
  file: src/LaunchBridge_v3.sol
  has: if (signer != recipient) {
  says: the recipient must sign its own address with ECDSA
  lines:
  - 604
  - 606
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x0bd88b59d580549285f0a207db5f06bf24a8e561'
  file: src/LaunchBridge_v3.sol
  has: _transition(msg.sender, msg.sender, minGasLimit);
  says: transition to the caller by direct call
  lines:
  - 582
  - 583
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eoa
  source: '0x0bd88b59d580549285f0a207db5f06bf24a8e561'
  file: src/LaunchBridge_v3.sol
  has: if (msg.sender != tx.origin) {
  says: the direct path needs the caller to send the transaction
  line: 127
  for:
  - justification
  - what
- id: move
  source: '0x0bd88b59d580549285f0a207db5f06bf24a8e561'
  file: src/LaunchBridge_v3.sol
  has: (uint ethAmountToMove, uint stETHAmountToMove) = _moveETH(user);
  says: the caller's own share moves
  line: 628
  for:
  - what
  - whose
- id: paused
  call: '0x5f6ae08b8aeb7078cf2f96afb089d7c9f51da47d'
  fn: paused()(bool)
  is: 'true'
  says: paused
  for:
  - what
- id: 'on'
  call: '0x5f6ae08b8aeb7078cf2f96afb089d7c9f51da47d'
  fn: isTransitionEnabled()(bool)
  is: 'true'
  says: transition enabled
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5f6ae08b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ''Blast launch bridge: a recipient with real code cannot sign for transition''. Users move their
    pooled funds to Blast with transition: to themselves when they send the transaction, or to a recipient that
    signs its own address with ECDSA. A recipient whose account takes real code cannot sign; an EIP-7702 delegation
    keeps working. The bridge is paused and transition is enabled. Tell users whose chosen recipient has real code
    to name another recipient or call transition for themselves. INFORMATIONAL PQ-19 (confirmed), moved from the
    old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Users move their pooled funds to Blast with transition: to themselves when they send the transaction, or to a recipient that signs its own address with ECDSA. A recipient whose account takes real code cannot sign; an EIP-7702 delegation keeps working. The bridge is paused and transition is enabled.

## Evidence

- [transition](https://etherscan.io/address/0x0bd88b59d580549285f0a207db5f06bf24a8e561#code) with a recipient recovers the recipient's ECDSA signature; transition without one sends to the caller.

## Reviewer notes

### Mechanism

transition(recipient, v, r, s, minGasLimit) (lines 591-611) recovers the signer of the recipient address with ecrecover and requires it to be the recipient, then moves the caller's share. transition(minGasLimit) (582-584, onlyEOA: caller is tx.origin) moves it to the caller. Neither has a pause check; _transition needs isTransitionEnabled.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the recipient: none.
- Ruled out: open (line 189) is owner-only and uses DAI's permit, not this contract's recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
