---
id: ensgovernor-323a7639-sender-gas-limits
format: 2
title: ENS votes relayed with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Relayed votes sent with a tight limit fail after activation; the sender sets the limit and can resend.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  name: ENSGovernor
  project: ens
  label: 'ENS: Governance'
  code: verified
  code_url: https://etherscan.io/address/0x323a76393544d5ecca80cd6ef2a560c6a395b7e3#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 178
impact: liveness
action: 'Vote relayer 0xd173...7366: re-estimate gas limits for castVoteBySig under EIP-8151; resend any vote that
  ran out of gas.'
evidence_level: executed
checks:
- id: team
  source: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  file: contracts/ENSGovernor.sol
  line: 13
  has: Governor("ENS Governor")
  says: the verified source names the contract ENS Governor
  for:
  - project
  - what
- id: bysig
  source: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 291
  - 304
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter from the signature and casts the vote for that voter
  for:
  - evidence-1
  - justification
  - what
- id: castvote
  source: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 319
  - 325
  has: _countVote(proposalId, account, support, weight);
  says: _castVote counts the voter's weight on an active proposal
  for:
  - evidence-1
  - what
- id: ec-plain
  source: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no gas amount in code
  for:
  - evidence-1
  - justification
  - what
- id: tx1
  tx: '0xecc465189d5da57b1d4c37e1b2c6a8fb06cec26a27d36fce0ccf290ec1d4247b'
  to: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  ok: true
  says: a real vote sent directly to this address by 0xd173...7366 succeeded (limit 80,070, used 79,173)
  for:
  - action
  - evidence-2
  - what
- id: tx2
  tx: '0x3117aff69e40f18d0a7fd592bc6198b803b1bbd67da99d7176674b9d203ec940'
  to: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  ok: true
  says: another real vote sent directly here by 0xd173...7366 succeeded (limit 92,266, used 91,321)
  for:
  - action
  - evidence-3
  - what
- id: vote1
  logs: '0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
  topic: '0xb8e138887d0aa13bab447e82de9d5c1777041ecd21ca36ba824ff1e6c07ddda4'
  topics:
  - '0x000000000000000000000000bb39f58af6aae19c0e2317df83c42595c125e476'
  from: 26348894
  to: 26348894
  count: 1
  says: in that block the governor recorded a vote for voter 0xbb39...e476, not the sender
  for:
  - evidence-2
  - what
- id: sender
  code: '0xd1733db627df40b0cf1a91960ec272e0adaa7366'
  is: empty
  says: the sender is an account without code, which sets its own gas limit
  for:
  - action
- id: r1-today
  replay: '0xecc465189d5da57b1d4c37e1b2c6a8fb06cec26a27d36fce0ccf290ec1d4247b'
  run: today
  ok: true
  says: replayed today the vote reproduces its receipt (79,173 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r1-8151
  replay: '0xecc465189d5da57b1d4c37e1b2c6a8fb06cec26a27d36fce0ccf290ec1d4247b'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 80,070 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r2-today
  replay: '0x3117aff69e40f18d0a7fd592bc6198b803b1bbd67da99d7176674b9d203ec940'
  run: today
  ok: true
  says: replayed today the vote reproduces its receipt (91,321 gas)
  for:
  - evidence-3
  - what
- id: r2-8151
  replay: '0x3117aff69e40f18d0a7fd592bc6198b803b1bbd67da99d7176674b9d203ec940'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 92,266 limit
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-323a7639, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ENS Governor: castVoteBySig recovers the voter with a plain all-gas ecrecover; two real relayed votes
    from 0xd173…7366 (limits 80,070 and 92,266, under 1,000 gas spare each) run out of gas at their own limits in
    the EIP-8151 replays. The relayer can raise its limit and voters can vote directly; the governor holds nothing.
    PQ-18, LOW, candidate (no more-gas replay recorded). Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both castVoteBySig txs from 0xd173 succeed with 897/945 gas spare (node receipts, no access list); the cold voter recovery adds 3,100 under EIP-8151, so both run out of gas"
  claims: "9a33c80787e8d9644815bcb37307e049e34b54e49dd8f7f702d4e51e6099f889"
related: []
---

## What happens

The ENS Governor counts a vote signed by a token holder and sent by anyone; it recovers the signature with ECDSA, with no gas amount set in code. Two real votes relayed by one sender succeed today and run out of gas at their gas limits replayed under EIP-8151.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x323a76393544d5ecca80cd6ef2a560c6a395b7e3#code) recovers the voter with a plain ecrecover, with no gas amount in code, and counts the vote.
- [A relayed vote](https://etherscan.io/tx/0xecc465189d5da57b1d4c37e1b2c6a8fb06cec26a27d36fce0ccf290ec1d4247b) succeeds today and runs out of gas replayed under EIP-8151.
- [Another relayed vote](https://etherscan.io/tx/0x3117aff69e40f18d0a7fd592bc6198b803b1bbd67da99d7176674b9d203ec940) from the same sender fails the same way under EIP-8151.

## Reviewer notes

### Mechanism

castVoteBySig (Governor.sol 291-305) recovers the voter through ECDSA.recover (298), which calls Solidity's plain ecrecover (ECDSA.sol 170; no gas amount in code), then _castVote (313-328) requires the proposal to be Active, reads the voter's weight and counts it. Anyone may send it; the sender sets the gas limit. 0xecc46518...47b (block 26,348,894) was sent by 0xd1733db627df40b0cf1a91960ec272e0adaa7366 (no code, nonce 135 at the block) for voter 0xbb39f58af6aae19c0e2317df83c42595c125e476 (VoteCast log); limit 80,070, used 79,173, a margin of 897 gas, below the up to 3,100 more one recovery costs under EIP-8151. 0x3117aff6...c940 (block 26,339,250), same sender, for voter 0x1d5460f896521ad685ea4c3f2c679ec0b6806359: limit 92,266, used 91,321. Both replays run out of gas at their limits under EIP-8151 alone. No eip8151_more_gas run exists, so no extra-gas figure is given; that a higher limit fixes it rests on the code forwarding all but 1/64 of the gas to the recovery.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: ECDSA.sol line 170 is a plain ecrecover, which forwards the gas left; the scanner records no gas constant.
- Ruled out: a bundled step that checks the same signer: both transactions call castVoteBySig on this address directly, and 0xecc46518's receipt holds one log, this address's VoteCast.
- Ruled out: the signer replay of 0x3117aff6 with code at the signer reverts; that is the voters' migration notice (they can still vote by a direct castVote call), a separate issue not folded here.
- Ruled out: an upgrade or proxy: the address is no proxy and the vote path has no delegate-call; the fix is the sender's gas limit, not the contract.

### Questions

- A replay of 0xecc465189d5da57b1d4c37e1b2c6a8fb06cec26a27d36fce0ccf290ec1d4247b with 300,000 more gas (run eip8151_more_gas) would show that the sender's limit alone decides and give the extra gas it used; the dossier has none.
- Who runs the relaying sender 0xd1733db627df40b0cf1a91960ec272e0adaa7366 (a voting front end's relayer?) is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
