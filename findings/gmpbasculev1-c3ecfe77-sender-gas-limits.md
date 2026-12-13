---
id: gmpbasculev1-c3ecfe77-sender-gas-limits
format: 2
title: Mint reports sent with a tight gas limit run out of gas under EIP-8151
status: candidate
severity: LOW
justification: A real mint report fails under EIP-8151 at its sender's gas limit; the sender can set a higher limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed'
  name: GMPBasculeV1
  code: verified
  code_url: https://etherscan.io/address/0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x055e84e7fe8955e2781010b866f10ef6e1e77e59'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1472
impact: liveness
action: Re-estimate the gas limit of reportMints transactions under EIP-8151 before the fork; one real report had
  too little.
evidence_level: executed
checks:
- id: report-role
  source: '0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed'
  file: contracts/bascule/GMPBasculeV1.sol
  line: 188
  has: public whenNotPaused onlyRole(MINT_REPORTER_ROLE) {
  says: reportMints is restricted to the mint reporter role while not paused
  for:
  - what
- id: report-proof
  source: '0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed'
  file: contracts/bascule/GMPBasculeV1.sol
  line: 206
  has: if (!_checkProof(mintID, proof)) {
  says: each newly reported mint needs a valid proof
  for:
  - what
- id: proof-recover
  source: '0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed'
  file: contracts/bascule/GMPBasculeV1.sol
  line: 287
  has: (address signer, ECDSA.RecoverError err, ) = ECDSA.tryRecover(
  says: _checkProof recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: proof-compare
  source: '0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed'
  file: contracts/bascule/GMPBasculeV1.sol
  line: 296
  has: if (signer != trustedSigner) {
  says: the recovered signer must equal the stored trustedSigner
  for:
  - evidence-2
  - what
- id: ecrecover
  source: '0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which passes no fixed gas amount
  for:
  - justification
- id: signer
  call: '0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed'
  fn: trustedSigner()(address)
  args: []
  is: '0x8cdbedb8d5aed7827a76f4e860a9a786d73a2768'
  says: a trusted signer is set at the block
  for:
  - what
- id: reporter-role
  call: '0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x64ca48cde64b5b7ca18e3a5ec9e655ab8c300b5d0550cf1786f15e257962f812'
  - '0xf3a90b0452d42bf2d36e235c03a798942e819476'
  is: 'true'
  says: the sender of the failing report holds the mint reporter role
  for:
  - action
- id: tx-tight
  tx: '0x2ce4323cc4de4e1f3b34b8d5fb68b77ca239bdb2ed3525876bf150d21e658746'
  to: '0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed'
  ok: true
  says: the report is sent straight to this contract and succeeds today
  for:
  - evidence-1
  - what
- id: replay-today
  replay: '0x2ce4323cc4de4e1f3b34b8d5fb68b77ca239bdb2ed3525876bf150d21e658746'
  run: today
  ok: true
  says: the replay without the change reproduces the success
  for:
  - evidence-1
  - justification
  - what
- id: replay-8151
  replay: '0x2ce4323cc4de4e1f3b34b8d5fb68b77ca239bdb2ed3525876bf150d21e658746'
  run: eip8151
  ok: false
  says: under EIP-8151 the same report runs out of gas at its sender's limit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: replay-big
  replay: '0x621ea2ed9c6b22f4bd85a1ee95b434c3aa779c1b65154ac2c85ae4342ac49c11'
  run: eip8151
  ok: true
  says: another report succeeds under EIP-8151
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3ecfe77, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: GMPBasculeV1 reportMints: a real report runs out of gas under EIP-8151 at its sender''s limit (1,185
    gas margin); PQ-18 LOW, candidate. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reportMints recovers the trusted signer with Solidity ecrecover (all gas). The real report 0x2ce4 used 151,730 of its 152,915 limit (tx-tight), and its 1,185 gas margin is below the extra recovery cost under EIP-8151, so it runs out of gas at the sender limit; a higher limit fixes it. PQ-18 LOW; a candidate with the more-gas question open."
  claims: "74eca83eece50c60e70c4ebf18dbe7ec1207500671371657e2b3bfde591de70d"
related: []
---

## What happens

This contract records cross-chain mints that a reporter account submits, each with a proof signed by a stored key and checked with ECDSA. A real report that succeeds today runs out of gas under EIP-8151 at the gas limit its sender chose.

## Evidence

- [This report](https://etherscan.io/tx/0x2ce4323cc4de4e1f3b34b8d5fb68b77ca239bdb2ed3525876bf150d21e658746) succeeds today and runs out of gas when replayed under EIP-8151.
- [_checkProof](https://etherscan.io/address/0xc3ecfe771564e3f28cfb7a9b203f4d10279338ed#code) recovers each proof's signer with ECDSA and compares it with the stored trusted signer.

## Reviewer notes

### Mechanism

reportMints (GMPBasculeV1.sol, lines 184-221) is callable only by MINT_REPORTER_ROLE while not paused. For each unreported mint it calls _checkProof (lines 283-300), which runs ECDSA.tryRecover (OpenZeppelin ECDSA.sol line 142, Solidity ecrecover, which forwards all remaining gas) and compares the result with trustedSigner; a mismatch reverts with BadProof. Transaction 0x2ce4...8746 is a direct call from the reporter account 0xf3a90b0452d42bf2d36e235c03a798942e819476 (an account without code that holds MINT_REPORTER_ROLE at the block) to reportMints with one mint and one proof. Its receipt shows 151,730 gas used against a limit of 152,915; the replay under EIP-8151 runs out of gas at 152,915. No gas amount is fixed in the code for the recovery. At block 26,438,999 the contract is not paused, maxMints is 50, validateThreshold is 0 (every mint must be reported before validateMint lets it through), and trustedSigner is 0x8cdbedb8d5aed7827a76f4e860a9a786d73a2768.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in code: the recovery is Solidity ecrecover inside OpenZeppelin tryRecover (ECDSA.sol line 142), which forwards all remaining gas.
- Ruled out: another signed step in the failing transaction: it is a single direct call to this address's reportMints from the reporter account, with no other signature checked.
- Ruled out: a failure of every report: report 0x621ea2ed9c6b22f4bd85a1ee95b434c3aa779c1b65154ac2c85ae4342ac49c11 succeeds in the EIP-8151 replay.
- Ruled out: a separate migration notice may apply to the trusted signer key (replaceable by the default admin through setTrustedSigner, lines 165-173); it is not folded into this card.

### Questions

- No replay with more gas is recorded for 0x2ce4323cc4de4e1f3b34b8d5fb68b77ca239bdb2ed3525876bf150d21e658746; that a higher gas limit fixes it rests on the recovery forwarding all remaining gas (ECDSA.sol line 142). Can the eip8151_more_gas run be added for this transaction?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
