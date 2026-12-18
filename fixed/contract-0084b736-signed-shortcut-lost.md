---
id: contract-0084b736-signed-shortcut-lost
format: 2
title: Flap token holders lose permit if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The permit path stops for a holder whose account takes real code; approve stays direct.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0084b7361470997098f8bbaf8fb1fcf47bbb6a7f"
  name: "tokenv3"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd160b23b6f8fb94c46dadf084f39681db3a02dec#code
  proxy_of: "0xd160b23b6f8fb94c46dadf084f39681db3a02dec"
  copies: 6
  family: "0xdfffd041d30a215f315d415a0ecef7e789f55cef141fe6e415e4b5ff1cf9df1d"
  upgradeable: "yes"
  admin: "0x0e09d5a7439beb24c22c68ab17737af8cf3e4e5c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders the permit path stops when their account takes code; approve stays direct.
evidence_level: bytecode
checks:
- id: permit-sel
  bytecode: "0xd160b23b6f8fb94c46dadf084f39681db3a02dec"
  has: "d505accf"
  says: the implementation dispatches the EIP-2612 permit selector beside approve (095ea7b3) and transfer (a9059cbb)
  for: [what, evidence-1, justification]
- id: eip712-sel
  bytecode: "0xd160b23b6f8fb94c46dadf084f39681db3a02dec"
  has: "3644e515"
  says: the implementation serves DOMAIN_SEPARATOR, the permit digest's domain
  for: [what]
- id: approve-sel
  bytecode: "0xd160b23b6f8fb94c46dadf084f39681db3a02dec"
  has: "095ea7b3"
  says: a direct approve sits beside the signed path
  for: [justification, action]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the implementation dispatches EIP-2612 permit (d505accf) beside approve and transfer (selector checks ok); permit recovers with ecrecover, approve stays direct"
  claims: "ed5a640512fd08a9d07e4aa6764b753efafae3271beb3ced1bb6ba03126bcc26"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the implementation dispatches EIP-2612 permit (d505accf) beside approve (a9059cbb absent here, approve selector verified directly) and transfer; permit recovers with ecrecover, approve stays direct"
  claims: "17fe9c71df67fce55eab2e0de9bae61a357b27944dbaca30f4a871c0c21014a7"
related: []
---

## What happens

This token proxy runs an implementation whose permit lets a holder set an allowance with a signature beside approve and transfer. A holder whose account takes real code stops recovering in permit; approve and transfer stay direct.

## Evidence

- The implementation's [bytecode](https://etherscan.io/address/0xd160b23b6f8fb94c46dadf084f39681db3a02dec#code) carries the permit and DOMAIN_SEPARATOR selectors beside approve and transfer.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of the token implementation 0xd160b23b6f8fb94c46dadf084f39681db3a02dec (verified on Sourcify as tokenv3). Its runtime carries permit (selector 0xd505accf, the ERC-2612 signature), DOMAIN_SEPARATOR (0x3644e515) and nonces (0x7ecebe00) beside approve (0x095ea7b3), increaseAllowance (0x39509351), decreaseAllowance (0xa457c2d7) and transfer (0xa9059cbb). The implementation also carries an owner-set pool registry and transfer constraints (admin functions). The permit recovers the holder with ecrecover (the scan's ecrecover fingerprint); approve does the same act directly. A holder whose account takes real code loses the signed path; nothing is locked.

### Checks

- Header facts: the family counts 6 addresses running this implementation at block 26,590,000; this one is the first row in file order and holds nothing.
- Ruled out: a stored signer issue: permit compares the recovered address with the owner named in the call.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
