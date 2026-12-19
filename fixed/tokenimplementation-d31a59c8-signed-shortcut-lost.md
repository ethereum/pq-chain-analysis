---
id: tokenimplementation-d31a59c8-signed-shortcut-lost
format: 2
title: Wormhole WSOL holders with real code lose permit but keep approve
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: holders still approve and transfer by direct calls.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd31a59c85ae9d8edefec411d448f90841571b89c'
  name: TokenImplementation
  code: verified
  code_url: https://etherscan.io/address/0x0fd04a68d3c3a692d6fa30384d1a87ef93554ee6#code
  proxy_of: '0x0fd04a68d3c3a692d6fa30384d1a87ef93554ee6'
  copies: 1
value:
  usd: 1443
  basis: held
activity: {}
impact: liveness
action: Have holders who move their accounts to real code use approve instead of permit.
evidence_level: source
checks:
- id: permit
  source: '0x0fd04a68d3c3a692d6fa30384d1a87ef93554ee6'
  file: TokenImplementation.sol
  has: 'require(signer == owner_, "ERC20Permit: invalid signature");'
  says: permit must recover to the owner
  lines:
  - 1390
  - 1393
  for:
  - evidence-1
  - what
- id: approve
  source: '0x0fd04a68d3c3a692d6fa30384d1a87ef93554ee6'
  file: TokenImplementation.sol
  has: _approve(_msgSender(), spender_, amount_);
  says: approve by the holder directly
  lines:
  - 1207
  - 1208
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0xd31a59c85ae9d8edefec411d448f90841571b89c'
  fn: name()(string)
  is: Wrapped SOL
  says: this token is Wrapped SOL
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d31a59c8, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Wormhole WSOL holders with real code lose permit but keep approve. Wormhole''s wrapped SOL lets
    a holder approve a spender by calling approve or by an ECDSA permit signature anyone relays. A holder whose
    account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps both. Have holders who
    move their accounts to real code use approve instead of permit. INFORMATIONAL PQ-19 (confirmed), moved from
    the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Wormhole's wrapped SOL lets a holder approve a spender by calling approve or by an ECDSA permit signature anyone relays. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps both.

## Evidence

- [permit](https://etherscan.io/address/0x0fd04a68d3c3a692d6fa30384d1a87ef93554ee6#code) requires the ECDSA-recovered signer to equal the owner; approve acts for the caller.

## Reviewer notes

### Mechanism

permit (TokenImplementation.sol lines 1360-1396) recovers an EIP-712 permit with ECDSA.recover and requires the owner, then approves. approve (lines 1207-1210) approves for the caller. The token runs behind a beacon proxy; its owner is the Wormhole token bridge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSA.recover only (line 1390).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
