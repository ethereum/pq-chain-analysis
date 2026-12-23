---
id: verifiablebacktestoraclev2-ed3309a5-sender-gas-limits
format: 2
title: Backtest oracle commitStrategy calls can run out of gas under EIP-8151
status: confirmed
severity: LOW
justification: A real commitStrategy call that passed today runs out of gas under EIP-8151; its sender sets the
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  name: VerifiableBacktestOracleV2
  code: verified
  code_url: https://etherscan.io/address/0xed3309a515ca607c4687f096d6e60e639e03d793#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcec009f44c3d3074a20094ee5188cd918fc768a0'
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d: 36
impact: liveness
action: Re-estimate the gas limit of commitStrategy and revealAndAttest calls before EIP-8151 activates.
evidence_level: executed
checks:
- id: fwd
  source: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  file: contracts/atlas-oracle/libraries/PullOracleSignature.sol
  line: 59
  has: staticcall(gas(), ECRECOVER_PRECOMPILE_ADDR, ptr, 128, 0x00, 32)
  says: the recovery gets all remaining gas, no fixed amount
  for:
  - action
  - evidence-1
  - what
- id: commitrec
  source: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  file: contracts/VerifiableBacktestOracleV2.sol
  line: 176
  has: _getVerifiedFeedDataLenient(BTC_USD_FEED_ID);
  says: commitStrategy runs the signature check
  for:
  - action
  - evidence-1
  - what
- id: revealrec
  source: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  file: contracts/VerifiableBacktestOracleV2.sol
  line: 237
  has: _getVerifiedFeedDataLenient(BTC_USD_FEED_ID);
  says: revealAndAttest runs the same signature check
  for:
  - action
  - what
- id: tx
  tx: '0x6519f1d73af2dddf00336c5c804c952f71b731c57373928d76dbe4894026a34c'
  to: '0xed3309a515ca607c4687f096d6e60e639e03d793'
  ok: true
  says: the real commitStrategy call succeeded
  for:
  - evidence-2
  - what
- id: rtoday
  replay: '0x6519f1d73af2dddf00336c5c804c952f71b731c57373928d76dbe4894026a34c'
  run: today
  ok: true
  says: replayed on today's rules the call succeeds
  for:
  - justification
  - what
- id: r8151
  replay: '0x6519f1d73af2dddf00336c5c804c952f71b731c57373928d76dbe4894026a34c'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with the same gas limit the call runs out of gas
  for:
  - justification
  - what
- id: whose
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed3309a515ca607c4687f096d6e60e639e03d793'
  is: '7000000000000000'
  says: the oracle holds this ETH at the block, the funds it pays out to its users
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ed3309a5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Refuter agreed.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PullOracleSignature.sol:59 staticcalls ecrecover with gas(), and commitStrategy (l.176) and revealAndAttest (l.237) both reach it; no pause or alternative path found."
  claims: "c9096c6116fd051827bc3ba984f68ae694db184533f039211be380a4e3949ecf"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the oracle holds this ETH at the block, the funds it pays out to its users, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "c18ea4fc3dad19f191d52d5174d0f7f4e87491e830355a842e661325b0205265"
related: []
---

## What happens

commitStrategy and revealAndAttest check an Atlas price signature with ecrecover and give the precompile all remaining gas. A real commitStrategy call that succeeded today runs out of gas under EIP-8151's higher recovery price.

## Evidence

- [commitStrategy](https://etherscan.io/address/0xed3309a515ca607c4687f096d6e60e639e03d793#code) recovers the signer through a staticcall that forwards all gas.
- [Real call](https://etherscan.io/tx/0x6519f1d73af2dddf00336c5c804c952f71b731c57373928d76dbe4894026a34c) to commitStrategy succeeded at block 26,394,087.

## Reviewer notes

### Mechanism

commitStrategy (VerifiableBacktestOracleV2.sol line 176) and revealAndAttest (line 237) call _getVerifiedFeedDataLenient, which recovers the signer in PullOracleSignature.sol with staticcall(gas(), 1, ...). The contract sets no gas amount itself; the sender's limit decides. The replay of the real call at block 26394087 succeeds today and runs out of gas under EIP-8151 with the same limit. The Atlas signer is a fixed constant account with no code and nonce 0, so the failure comes from the price, not from signer code. No replay with more gas is listed, so that more gas fixes it rests on the code forwarding all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount in the contract: the staticcall forwards gas() (PullOracleSignature.sol line 59).
- Ruled out: A migration notice for the fixed Atlas signer is a separate issue on this contract; it is not folded in here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
