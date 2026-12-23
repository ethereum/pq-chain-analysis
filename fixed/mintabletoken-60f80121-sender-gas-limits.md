---
id: mintabletoken-60f80121-sender-gas-limits
format: 2
title: Rarible mints sent with gas limits estimated before EIP-8151 run out of gas
status: candidate
severity: LOW
justification: Mints whose limit was estimated before activation with no margin run out of gas; the sender sets
  the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  name: MintableToken
  project: rarible
  code: verified
  code_url: https://etherscan.io/address/0x60f80121c31a0d46b5279700f9df786054aa5ee5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf03ba06dd459ae597357b491219fcb573f5fe683'
value:
  usd: 663
  basis: held
activity:
  txs_90d: 458
impact: liveness
action: 'Minters'' wallets that set the gas limit: estimate mint limits again after activation and resend any mint
  that ran out of gas.'
evidence_level: executed
checks:
- id: mint-rec
  source: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  file: MintableToken.sol
  line: 1384
  has: require(owner() == ecrecover(keccak256(abi.encodePacked(this, tokenId)), v, r, s), "owner should sign tokenId");
  says: mint requires the owner's signature over the token id, recovered with a plain ecrecover, no gas amount set
    in code
  for:
  - evidence-1
  - justification
  - what
- id: mint-to
  source: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  file: MintableToken.sol
  line: 1385
  has: _mint(msg.sender, tokenId, _fees);
  says: the token is minted to the caller
  for:
  - evidence-1
  - what
- id: owner
  call: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  fn: owner()(address)
  is: '0xf03ba06dd459ae597357b491219fcb573f5fe683'
  says: the owner whose signature mint requires is 0xf03b...f683
  for:
  - what
- id: name
  call: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  fn: name()(string)
  is: Rarible
  says: the token's name is Rarible
  for:
  - project
  - what
- id: tx
  tx: '0x3238b6918f3f9a46eed71e84e0ce4e8813ba6ba51b916d8cdf1e4e863eea3b62'
  to: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  ok: true
  says: a real mint sent directly to this address succeeds today
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx2
  tx: '0x0ab84aae9093f91ee453adebbaa215766ca4152417f733160ed68d36eb4046e8'
  to: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  ok: true
  says: a later mint from the same sender, also with a limit equal to its use, succeeds
  for:
  - action
  - what
- id: minted
  logs: '0x60f80121c31a0d46b5279700f9df786054aa5ee5'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000003c3bc3e60929da603e7128df4fcacb8ae0f96d5c'
  from: 26427129
  to: 26427129
  count: 1
  says: that mint created a token for its sender 0x3c3b...6d5c
  for:
  - evidence-2
- id: sender-code
  code: '0x3c3bc3e60929da603e7128df4fcacb8ae0f96d5c'
  is: empty
  says: the minter is an account without code, which sets its own gas limit
  for:
  - action
  - justification
- id: owner-code
  code: '0xf03ba06dd459ae597357b491219fcb573f5fe683'
  is: empty
  says: the signing owner has no code at the block
  for:
  - notes
- id: r-today
  replay: '0x3238b6918f3f9a46eed71e84e0ce4e8813ba6ba51b916d8cdf1e4e863eea3b62'
  run: today
  ok: true
  says: replayed today the mint reproduces its receipt (299,952 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x3238b6918f3f9a46eed71e84e0ce4e8813ba6ba51b916d8cdf1e4e863eea3b62'
  run: eip8151
  ok: false
  says: under EIP-8151 the mint runs out of gas at its 299,952 limit
  for:
  - action
  - evidence-2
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
- who: r-60f80121, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Rarible MintableToken: mint recovers the owner''s signature over the token id (cold, +3,100) with
    no fixed gas; both mints found in the window (from one plain sender) had limits equal to the least that passes;
    the replay runs out of gas under EIP-8151. LOW PQ-18, liveness, candidate (no more-gas run). Refuter agreed
    with no objection; the reader unset whose because the card''s $663 is USDC stuck at the token address.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team rarible rests on `name`: Rarible"
  claims: "5d89596b7c977e4ffaef71cd271197c3391db5a18b8d3c31a7ffb1e4e474901d"
related: []
---

## What happens

Rarible's mint gives a new token to the caller when the owner signed its id, recovered by ecrecover with no fixed gas amount. Both mints found from August to late November 2026 set a limit equal to the gas they used; replayed under EIP-8151 the first runs out of gas.

## Evidence

- [mint](https://etherscan.io/address/0x60f80121c31a0d46b5279700f9df786054aa5ee5#code) requires the owner's ECDSA signature over the token id, with no gas amount set in code, and mints to the caller.
- [A real mint](https://etherscan.io/tx/0x3238b6918f3f9a46eed71e84e0ce4e8813ba6ba51b916d8cdf1e4e863eea3b62) with a 299,952 limit succeeds today and runs out of gas replayed under EIP-8151.

## Reviewer notes

### Mechanism

mint (MintableToken.sol 1383-1387) requires owner() == ecrecover(keccak256(abi.encodePacked(this, tokenId)), v, r, s) (line 1384, Solidity's plain ecrecover: no gas amount in code, all but 1/64 of what is left), then mints the token to msg.sender with its fees and URI. Anyone may send it; the sender sets the gas limit. One recovery per mint; the recovered owner 0xf03ba06dd459ae597357b491219fcb573f5fe683 is not the sender, so it is cold and costs 3,100 more under EIP-8151. Tight sender: 0x3c3bc3e60929da603e7128df4fcacb8ae0f96d5c (no code, nonce 9 at the block). Tx 0x3238...3b62 (block 26,427,129, 2026-11-16): limit 299,952, used 299,952; an eth_call bisect at block 26,427,128 from that sender with the same calldata and value 0 passes at 299,952 and fails at 299,951, so its limit is 0 above the least that passes. Tx 0x0ab8...46e8 (block 26,507,028, 2026-11-27, after the study block): limit 299,940, used 299,940; the same bisect at 26,507,027 passes at 299,940 and fails at 299,939 (0 margin). Replays of 0x3238: today reproduces the receipt (299,952); eip8151 runs out of gas at its limit. The dossier has no eip8151_more_gas run, so that more gas fixes it rests on the recovery having no fixed gas amount. Mints were found by Transfer logs from the zero address, blocks 25,788,999 to 26,538,999 (2,000-block windows): those two, both from this sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: line 1384 is Solidity's plain ecrecover, with no fixed gas amount.
- Ruled out: a bundled step checking the same signer: 0x3238...3b62 calls mint on this address directly and its receipt has logs only from this address.
- Ruled out: a lasting stop: this sender's limits equal the estimate (299,952 and 299,940), so a limit estimated after activation includes the new cost; only mints estimated before activation fail.
- Ruled out: other signed functions: mint is the only recovery in the code (line 1384); setTokenURIPrefix and setContractURI are owner calls without signatures.
- Ruled out: the owner key's migration notice is the separate card mintabletoken-60f80121-rotate-signer-before-migrating (the owner can hand over with transferOwnership), not folded here.

### Questions

- A replay of 0x3238b6918f3f9a46eed71e84e0ce4e8813ba6ba51b916d8cdf1e4e863eea3b62 with 300,000 more gas (run eip8151_more_gas) would show that the sender's limit alone decides and give the extra gas the mint uses; the dossier has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
