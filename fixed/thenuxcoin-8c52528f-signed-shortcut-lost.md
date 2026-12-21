---
id: thenuxcoin-8c52528f-signed-shortcut-lost
format: 2
title: 'SR1 token: signed transfers stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only signed transfers of holders who move to real code stop; transfer still works and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  name: TheNuxCoin
  code: verified
  code_url: https://etherscan.io/address/0x8c52528f1ae3c6dab79ba13866c7143af963e8ee#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Send SR1 with transfer, not a signed transfer, from any holder whose account moves to real code.
evidence_level: source
checks:
- id: name
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: name()(string)
  is: SMS123 Rewards
  says: the token's name is SMS123 Rewards
  for:
  - what
- id: symbol
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: symbol()(string)
  is: SR1
  says: the token's symbol is SR1
  for:
  - what
- id: supply
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: totalSupply()(uint256)
  is: '1000000000000'
  says: 10^12 base units of SR1 exist
  for:
  - evidence-2
  - what
- id: holder-bal
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdab5cc393a2cae832a5dfec782d46cef6e609245'
  is: '1000000000000'
  says: 0xdab5...9245 holds the whole supply
  for:
  - what
- id: holder-code
  code: '0xdab5cc393a2cae832a5dfec782d46cef6e609245'
  is: empty
  says: 0xdab5...9245 is an account with no code
  for:
  - what
- id: dist
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: tokenDistributor()(address)
  is: '0x8A1BdBe5065fA0AdAFc3958a5F89d32B771AD49E'
  says: the token distributor is 0x8a1b...d49e
  for:
  - what
- id: dist-bal
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a1bdbe5065fa0adafc3958a5f89d32b771ad49e'
  is: '0'
  says: the distributor holds no SR1
  for:
  - what
- id: via-sig
  source: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  file: TheNuxCoin.sol
  lines:
  - 205
  - 210
  has: internalDoubleTransfer(from, to, value, feeRecipient, fee);
  says: transferViaSignature checks the named sender's signature, then moves the amount and the fee from that sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typed
  source: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  file: TheNuxCoin.sol
  lines:
  - 128
  - 137
  has: signer == ecrecover(
  says: the typed branch requires ecrecover to return the account named from
  for:
  - action
  - evidence-1
  - justification
  - what
- id: personal
  source: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  file: TheNuxCoin.sol
  lines:
  - 138
  - 150
  has: signer == ecrecover(keccak256(ethSignedMessagePrefix, "32", data), v, r, s)
  says: the other branches also require ecrecover to return the account named from
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  file: TheNuxCoin.sol
  lines:
  - 172
  - 175
  has: internalTransfer(msg.sender, to, value);
  says: transfer moves the caller's tokens with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  file: TheNuxCoin.sol
  lines:
  - 223
  - 227
  has: allowance[msg.sender][spender] = value;
  says: approve sets an allowance only for the caller's own tokens
  for:
  - notes
- id: mint-src
  source: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  file: TheNuxCoin.sol
  line: 249
  has: function multiMint (address[] recipients, uint256[] amounts) external tokenDistributionPeriodOnly {
  says: only the token distributor can mint
  for:
  - what
- id: sig-ok
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  data: '0x43c08663000000000000000000000000b6c287197fe937ac5acb659abec96c2cd42852a9000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000419ab0a379e69e426fec219b153e38fd5ac22080d29005da3d403c44b3d1e1f15d6b9318471a89124079fef9f7ab672a5851f42f34e3d13ce51181d5bd9cdea0e31b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a typed signed transfer of a fresh key with no code goes through at the block
  for:
  - what
- id: sig-zero
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  data: '0x43c08663000000000000000000000000dab5cc393a2cae832a5dfec782d46cef6e609245000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a signed transfer for 0xdab5...9245 whose signature recovers zero reverts
  for:
  - action
  - justification
  - what
- id: direct
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xdab5cc393a2cae832a5dfec782d46cef6e609245'
  is: true
  says: 0xdab5...9245 can send SR1 by a direct call at the block
  for:
  - action
  - justification
  - what
- id: mint-ok
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  data: '0x2f81bc71000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8a1bdbe5065fa0adafc3958a5f89d32b771ad49e'
  is: 0x
  says: the distributor can still mint at the block
  for:
  - what
- id: mint-other
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  data: '0x2f81bc71000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts: true
  says: another account cannot mint
  for:
  - what
- id: no1271
  bytecode: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - what
- id: zero-bal
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address holds no SR1
  for:
  - notes
- id: sig-tx
  tx: '0x7fe698a25445631df5b7a0f4e02481c50d780c93556da33f66c2c2d7ae594187'
  to: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  ok: true
  says: the transaction at block 9,319,292 called this token and succeeded
  for:
  - evidence-2
- id: sig-log
  logs: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 9319292
  to: 9319292
  topics:
  - '0x000000000000000000000000173ffeceb1c8d85f10a68869e93d7990eccb89bf'
  - '0x000000000000000000000000dab5cc393a2cae832a5dfec782d46cef6e609245'
  count: 1
  says: one Transfer from 0x173f...89bf to 0xdab5...9245 at block 9,319,292
  for:
  - evidence-2
- id: sig-log-amt
  logs: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 9319292
  to: 9319292
  topics:
  - '0x000000000000000000000000173ffeceb1c8d85f10a68869e93d7990eccb89bf'
  - '0x000000000000000000000000dab5cc393a2cae832a5dfec782d46cef6e609245'
  has: e8d4a51000
  says: that Transfer moved 10^12 base units, the whole supply
  for:
  - evidence-2
- id: payer-nonce
  nonce: '0x173ffeceb1c8d85f10a68869e93d7990eccb89bf'
  is: 0
  says: 0x173f...89bf has never sent a transaction, so it never called transfer or approve itself
  for:
  - evidence-2
- id: copy-symbol
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  fn: symbol()(string)
  is: S1R
  says: 0x12bd...f5b7's symbol is S1R
  for:
  - notes
- id: copy-name
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  fn: name()(string)
  is: SMS123 Rewards
  says: 0x12bd...f5b7 is also named SMS123 Rewards
  for:
  - notes
- id: copy-dist
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  fn: tokenDistributor()(address)
  is: '0x8A1BdBe5065fA0AdAFc3958a5F89d32B771AD49E'
  says: 0x12bd...f5b7 has the same distributor
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-8c52528f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TheNuxCoin (SMS123 Rewards, SR1) at 0x8c52528f. transferViaSignature makes ecrecover return the
    sender named in the call, then moves the amount and the fee from that sender. It has no ERC-1271 path. transfer
    still moves a caller''s own tokens with no signature, so this is a PQ-19 INFORMATIONAL notice. At block 26438999,
    0xdab5...9245, an account with no code, holds the whole 1e12 supply. The distributor 0x8a1b holds none, can
    still mint, and nothing clears it. The signed path has no pause: a fresh-key signature goes through, and a signature
    that recovers zero reverts for the holder. At block 9319292 the whole supply moved to 0xdab5 from 0x173f, whose
    nonce is 0. Runtime is byte-identical to S1R 0x12bd (own card). whose left null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live ECDSA signed transfers, surviving direct transfers, balances, mint authority and historical movement; no duplicate is listed."
  claims: "5899701fa90f46a13c027340d27e40917a2900f0a9d62d6aaab43a70112d39f7"
related: []
---

## What happens

SMS123 Rewards (SR1) holders send tokens by a signed transfer anyone submits, or by transfer. One account with no code holds the whole supply; the distributor holds none and can still mint. A holder whose account takes real code loses only the signed transfer; an EIP-7702 delegation still works.

## Evidence

- [transferViaSignature](https://etherscan.io/address/0x8c52528f1ae3c6dab79ba13866c7143af963e8ee#code) requires ecrecover to return the sender named in the call; transfer moves the caller's tokens with no signature.
- [A transfer at block 9,319,292](https://etherscan.io/tx/0x7fe698a25445631df5b7a0f4e02481c50d780c93556da33f66c2c2d7ae594187) moved the whole supply from an account that has never sent a transaction.

## Reviewer notes

### Mechanism

transferViaSignature (lines 195-212) hashes the contract address, sender, recipient, amount, fee, fee recipient, deadline and signature id and passes it to requireSignature (lines 109-152). That checks the deadline and that the sender has not used the id, then, by the scheme the caller picks (typed, personal or hex string), requires ecrecover of the matching digest to equal the sender named in the call (lines 128-150), marks the id used, and internalDoubleTransfer moves the amount and the fee from the sender. Under EIP-8151 ecrecover returns zero for a sender whose account has real code; the comparison with that sender fails and the call reverts. An eth_call with a signature that recovers zero reverts for the holder 0xdab5...9245, and a typed signature of a fresh key goes through at the block. transfer (lines 172-175) moves the caller's own tokens with no signature, and 0xdab5...9245 can call it at the block. The signed path has no pause or owner guard. multiMint (line 249) is open to the token distributor 0x8a1b...d49e, which can still mint at the block; no function clears the distributor. At block 9,319,292 a Transfer of 10^12 base units, the whole supply, went from 0x173f...89bf, whose nonce is 0, to 0xdab5...9245; approve and transfer act only for the caller (lines 172-175, 223-227), so that account's tokens moved without a transaction of its own.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: requireSignature has none (lines 109-152) and neither ERC-1271 selector is in the code.
- Ruled out: a closed path: the signed transfer has no pause or owner guard, and a typed signature of a fresh key goes through at the block.
- Ruled out: a zero recovery matching a sender: a call naming the zero address as sender would match, but the zero address holds no SR1.
- Ruled out: a rated issue: the recovery forwards all gas and no party holds a signature the token checks later; nothing fails with nobody migrating.
- Ruled out: a copy: SMS123 Rewards with symbol S1R at 0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7 has the same distributor and its own card; this card covers SR1 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
