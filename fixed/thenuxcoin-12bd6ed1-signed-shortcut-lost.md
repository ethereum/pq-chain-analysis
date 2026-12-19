---
id: thenuxcoin-12bd6ed1-signed-shortcut-lost
format: 2
title: 'Dormant S1R token: signed transfers stop for holders that move to real code'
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
  address: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  name: TheNuxCoin
  code: verified
  code_url: https://etherscan.io/address/0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7#code
  copies: 20
  family: 58abc277bdc6f9df13c7a068011900d5
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Send S1R with transfer, not a signed transfer, from the distributor or any later holder whose account moves
  to real code.
evidence_level: source
checks:
- id: name
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  fn: name()(string)
  is: SMS123 Rewards
  says: the token's name is SMS123 Rewards
  for:
  - what
- id: symbol
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  fn: symbol()(string)
  is: S1R
  says: the token's symbol is S1R
  for:
  - what
- id: supply
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  fn: totalSupply()(uint256)
  is: '1000000000000'
  says: 10^12 base units of S1R exist
  for:
  - what
  - whose
- id: dist
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  fn: tokenDistributor()(address)
  is: '0x8A1BdBe5065fA0AdAFc3958a5F89d32B771AD49E'
  says: the token distributor is 0x8a1b...d49e
  for:
  - action
  - what
  - whose
- id: dist-bal
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8a1bdbe5065fa0adafc3958a5f89d32b771ad49e'
  is: '1000000000000'
  says: 'the distributor''s balance equals the total supply: nobody else holds S1R'
  for:
  - what
  - whose
- id: dist-code
  code: '0x8a1bdbe5065fa0adafc3958a5f89d32b771ad49e'
  is: empty
  says: the distributor is an account with no code
  for:
  - notes
- id: dist-nonce
  nonce: '0x8a1bdbe5065fa0adafc3958a5f89d32b771ad49e'
  is: 6
  says: the distributor has sent 6 transactions
  for:
  - notes
- id: via-sig
  source: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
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
  source: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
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
  source: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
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
  source: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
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
- id: mint-src
  source: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  file: TheNuxCoin.sol
  line: 249
  has: function multiMint (address[] recipients, uint256[] amounts) external tokenDistributionPeriodOnly {
  says: only the token distributor can mint
  for:
  - what
- id: sig-ok
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  data: '0x43c08663000000000000000000000000fcad0b19bb29d4674531d6f115237e16afce377c000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041d50f253d7502fa88af5f1fce6e61e76e6c2fe63b1959c970f3f377b8aadbbad817fe5cf653f6635ce239e0371c2ddfafc8b1e139ea2ca8f822ddf61d744ec89d1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a signed transfer of a fresh key with no code goes through at the block
  for:
  - what
- id: sig-zero
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  data: '0x43c086630000000000000000000000008a1bdbe5065fa0adafc3958a5f89d32b771ad49e000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000007000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a signed transfer for the distributor whose signature recovers zero reverts
  for:
  - action
  - justification
  - what
- id: direct
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x8a1bdbe5065fa0adafc3958a5f89d32b771ad49e'
  is: true
  says: the distributor can send S1R by a direct call at the block
  for:
  - action
  - justification
  - what
- id: mint-ok
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  data: '0x2f81bc71000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x8a1bdbe5065fa0adafc3958a5f89d32b771ad49e'
  is: 0x
  says: the distributor can still mint at the block
  for:
  - what
- id: mint-other
  call: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  data: '0x2f81bc71000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts: true
  says: another account cannot mint
  for:
  - notes
- id: no1271
  bytecode: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 selector
  for:
  - what
- id: copy-name
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: name()(string)
  is: SMS123 Rewards
  says: 0x8c52...e8ee is also named SMS123 Rewards
  for:
  - notes
- id: copy-symbol
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: symbol()(string)
  is: SR1
  says: 0x8c52...e8ee's symbol is SR1
  for:
  - notes
- id: copy-dist
  call: '0x8c52528f1ae3c6dab79ba13866c7143af963e8ee'
  fn: tokenDistributor()(address)
  is: '0x8A1BdBe5065fA0AdAFc3958a5F89d32B771AD49E'
  says: 0x8c52...e8ee has the same distributor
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
- who: r-12bd6ed1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TheNuxCoin, SMS123 Rewards (S1R), 0x12bd6ed1. transferViaSignature (lines 195-212) requires ecrecover
    of the typed, personal or hex-string digest to equal the named sender (lines 128-150), then moves the amount
    and the fee from that sender. transfer (lines 172-175) does the same move by a direct call, and there is no
    ERC-1271 path. At block 26,438,999 the distributor 0x8a1b...d49e, an account with no code, holds 10^12, which
    equals totalSupply, so nobody else holds S1R and the token is dormant. The distributor can restart it: it can
    still send by transfer and mint with multiMint, and only the distributor can mint. A sender whose account takes
    real code loses only the signed path; EIP-7702 delegations still work. Rating: INFORMATIONAL migration notice,
    PQ-19 signed-shortcut-lost, confirmed. SR1 at 0x8c52528f (same name and distributor) has its own row. A refuter
    objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only signed transfers beside direct transfer; pinned checks establish dormant, restartable distribution and working paths, with no duplicate."
  claims: "7e0e8aeef2fe83b0457600beb12632d3e99ad7437b7eef14ea4f9c0a769df2ac"
related: []
---

## What happens

SMS123 Rewards (S1R) holders send tokens by a signed transfer anyone submits, or by transfer. It is dormant: nobody but the distributor holds S1R, and it can restart it by sending or minting. A holder whose account takes real code loses only the signed transfer; an EIP-7702 delegation still works.

## Evidence

- [transferViaSignature](https://etherscan.io/address/0x12bd6ed119ea1f2ebf3cf45071c1f87b0efcb5f7#code) requires ecrecover to return the sender named in the call; transfer moves the caller's tokens with no signature.

## Reviewer notes

### Mechanism

transferViaSignature (lines 195-212) hashes the contract address, sender, recipient, amount, fee, fee recipient, deadline and signature id, and passes it to requireSignature (lines 109-152). That checks the deadline and that the sender has not used the id, then, by the scheme the caller picks (typed, personal or hex string), requires ecrecover of the matching digest to equal the sender named in the call (lines 128-150), marks the id used, and internalDoubleTransfer moves the amount and the fee from the sender. Under EIP-8151 ecrecover returns zero for a sender whose account has real code, the comparison fails and the call reverts; an eth_call with a signature that recovers zero reverts for the distributor, and a signature of a fresh key goes through. transfer (lines 172-175) moves the caller's own tokens with no signature, so the same act stays open by a direct call; a fee to a relayer is a second transfer. There is no ERC-1271 path. At block 26,438,999 totalSupply is 10^12 base units and the distributor 0x8a1b...d49e, an account with no code, holds all of it, so nobody else holds S1R and the token is dormant. The distributor can restart it: it can still send by transfer and mint with multiMint (only the distributor can).

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: requireSignature has none (lines 109-152) and neither ERC-1271 selector is in the code.
- Ruled out: a closed path: the signed transfer has no pause or owner guard, and a signature of a fresh key goes through at the block.
- Ruled out: a rated issue: the recovery forwards all gas and no party holds a signature the token checks later; nothing fails with nobody migrating.
- Ruled out: a retired copy: the token is dormant, but the distributor holds the whole supply and can still send and mint at the block, so it can restart it by its own action. Another SMS123 Rewards token, symbol SR1, with the same distributor, at 0x8c52528f1ae3c6dab79ba13866c7143af963e8ee, has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
