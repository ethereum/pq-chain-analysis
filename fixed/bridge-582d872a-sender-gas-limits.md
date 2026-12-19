---
id: bridge-582d872a-sender-gas-limits
format: 2
title: Wrapped TON mints relayed with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: All 390 mints found had at most 1,128 gas to spare, below the 18,600 more; their sender can raise
  the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x582d872a1b094fc48f5de31d3b73f2d9be47def1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 441
  basis: held
activity: {}
impact: liveness
action: Have relayer 0xe0b125a9 and any other mint sender re-estimate voteForMinting gas limits under EIP-8151 rules.
evidence_level: onchain
checks:
- id: name
  call: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  fn: name()(string)
  is: Wrapped TON Coin
  says: the token's name is Wrapped TON Coin
  for:
  - what
- id: quorum
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: root/TONBridge/contracts/Bridge.sol
  line: 19
  has: require(signatures.length >= 2 * oraclesSet.length / 3, "Not enough signatures");
  says: a vote needs 6 of the 9 oracles
  for:
  - evidence-3
  - what
- id: loop
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: root/TONBridge/contracts/Bridge.sol
  lines:
  - 23
  - 29
  has: checkSignature(digest, signatures[i]);
  says: every signature in the vote is checked, so each one costs a recovery
  for:
  - evidence-3
  - what
- id: mint-vote
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: root/TONBridge/contracts/Bridge.sol
  lines:
  - 34
  - 38
  has: generalVote(_id, signatures);
  says: a mint runs only after the oracle vote
  for:
  - what
- id: recover-line
  source: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  file: root/TONBridge/contracts/SignatureChecker.sol
  line: 41
  has: require(ecrecover(prefixedHash, v, r, s) == sig.signer, "Wrong signature");
  says: each signature is recovered with the plain ecrecover
  for:
  - evidence-3
  - what
- id: gas-all
  bytecode: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  has: 855afa15
  says: 'the code''s only STATICCALL takes GAS: the recovery gets no fixed gas amount'
  for:
  - action
  - evidence-3
  - what
- id: tx-last
  tx: '0x58a3a150820105434d14bfac709598ffc00d73e29ea9fb3d82838d52fb40ad2d'
  to: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  ok: true
  says: 'a mint from 0xe0b125a9, block 24,807,707: limit 138,491, least that passes 137,363 (eth_call bisect)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-first
  tx: '0xea136598f64a35647a23d253c9a8885d3ace50ca629666ad6777403917a0666e'
  to: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  ok: true
  says: 'a mint from 0xe0b125a9, block 24,806,710: limit 121,351, least that passes 120,291 (eth_call bisect)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tx-mid
  tx: '0x7d48c4468023709546405b233efe087f4a08b65f4b8acf441f3f40c99d88109e'
  to: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  ok: true
  says: 'a mint from 0xe0b125a9, block 24,807,366: limit 121,379, least that passes 120,319 (eth_call bisect)'
  for:
  - action
  - justification
  - what
- id: mints-log
  logs: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  topic: '0xb4970d7abac0f0a296c031e82e94fba581d5f7c71401083ff999b9d86e9b9902'
  from: 24806710
  to: 24807707
  count: 390
  says: 390 SwapTonToEth mints in blocks 24,806,710-24,807,707 (2026-04-04)
  for:
  - justification
  - what
- id: after-log
  logs: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  topic: '0xb4970d7abac0f0a296c031e82e94fba581d5f7c71401083ff999b9d86e9b9902'
  from: 24807708
  to: 24809706
  count: 0
  says: no mint in the 2,000 blocks after the last one
  for:
  - what
- id: last-log
  logs: '0x582d872a1b094fc48f5de31d3b73f2d9be47def1'
  topic: '0xb4970d7abac0f0a296c031e82e94fba581d5f7c71401083ff999b9d86e9b9902'
  from: 24807707
  to: 24807707
  count: 1
  says: the last mint found emitted a SwapTonToEth log
  for:
  - evidence-1
- id: relayer-n0
  nonce: '0xe0b125a9effde05b17ac668d721169bbb69f5089'
  is: 0
  at: 24806709
  says: the relayer had sent nothing before the first mint
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relayer-n1
  nonce: '0xe0b125a9effde05b17ac668d721169bbb69f5089'
  is: 390
  at: 24807707
  says: it sent 390 transactions by the last mint, as many as the mints
  for:
  - action
  - justification
  - what
- id: o1
  code: '0x039f4e886432bd4f3cb5062f9861efef3f6ada28'
  is: empty
  says: a signer of the last mint has no code
  for:
  - evidence-1
  - what
- id: o2
  code: '0x17dcab1b1481610f6c7a7a98cf0370dc0ec704a6'
  is: empty
  says: a signer of the last mint has no code
  for:
  - evidence-1
  - what
- id: o3
  code: '0x32162caaed276e77ef63194820586c942009a962'
  is: empty
  says: a signer of the last mint has no code
  for:
  - evidence-1
  - what
- id: o4
  code: '0xc4c9bd836ab8b446519736166919e3d62491e041'
  is: empty
  says: a signer of the last mint has no code
  for:
  - evidence-1
  - what
- id: o5
  code: '0xcf4a7c26186aa41390e246fa04115a0495085ab9'
  is: empty
  says: a signer of the last mint has no code
  for:
  - evidence-1
  - what
- id: o6
  code: '0xff441f9889aa475d9d3b1c638c59b84c5179846d'
  is: empty
  says: a signer of the last mint has no code
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a recovery costs 3,100 more when the recovered address is cold
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-582d872a-gas, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: 'agree: Not an error in this card; a row to add (ruling 43). The same relayer 0xe0b125a9, after its last
    mint here, sent 212 unlock transactions (e84b5029) to the other TON bridge 0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5
    between blocks 25,093,545 and 25,265,970 (2026-05-14 to 2026-06-07). Each had a limit 5,442-5,850 above the
    gas it used, with six oracle signatures (e.g. 0xaaeae656..., limit 164,729, used 158,952). That is below the
    18,600 that six cold recoveries add. 0xb323692b has only a PQ-17 rot'
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (live Wrapped TON bridge): each mint recovers six oracle signatures (cold,
    up to +18,600) with no fixed gas; all 390 relayer mints had limits 1,060-1,128 above the least that passes (author''s
    and refuter''s bisects); last mint found 2026-04-04, path open, relayer live. LOW PQ-18, liveness, candidate
    (no replay). Refuter agreed; it found tight unlocks on the other TON bridge 0xb323...c3c5, added as its own
    gas row.'
related: []
---

## What happens

Wrapped TON Coin mints only on six oracle signatures, each recovered with ecrecover and no fixed gas amount. The 390 mints relayed on 2026-04-04, the last found, had limits 1,060 to 1,128 above the gas used; six cold recoveries cost up to 18,600 more, so they would fail.

## Evidence

- [The last mint found](https://etherscan.io/tx/0x58a3a150820105434d14bfac709598ffc00d73e29ea9fb3d82838d52fb40ad2d), on 2026-04-04, carried six oracle signatures and set a limit 1,128 above the least that passes.
- [The first of the 390 mints](https://etherscan.io/tx/0xea136598f64a35647a23d253c9a8885d3ace50ca629666ad6777403917a0666e), from the same relayer, set a limit 1,060 above the least that passes.
- [checkSignature](https://etherscan.io/address/0x582d872a1b094fc48f5de31d3b73f2d9be47def1#code) recovers each oracle with ecrecover, which gets no fixed gas amount; a mint needs six.

## Reviewer notes

### Mechanism

voteForMinting (Bridge.sol 34-38) calls generalVote (18-32): at least 2*9/3 = 6 signatures, sorted by signer, each a stored oracle, each through checkSignature (SignatureChecker.sol 41), a plain ecrecover. The code has one STATICCALL, preceded by GAS, so the recovery gets no fixed gas amount and the transaction's own limit decides. Mint logs (SwapTonToEth) in blocks 24,806,710-24,807,707 number 390, none in 24,803,707-24,805,706 or 24,807,708-24,809,706. All 390 were sent by 0xe0b125a9 (its nonce goes 0 at block 24,806,709 to 390 at 24,807,707, its first and last transactions are mints), all voteForMinting with six signatures (calldata 1,604 bytes each), all succeeded, with limits 1,060 to 1,128 above gas used (receipts). Bisecting eth_call at the block before, from the relayer with the same calldata and zero value: the least that passes equals the gas used for the first (120,291, limit 121,351), a middle one 0x7d48...109e (120,319, limit 121,379) and the last (137,363, limit 138,491). The last mint's six signers have no code and nonce 0, and none is the receiver or sender, so each recovery is cold: up to 3,100 more each under EIP-8151, 18,600 per mint, far above any margin. No replay of this address exists in the dossier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only STATICCALL in the runtime code takes GAS; this is a sender's limit, not a fixed-gas card.
- Ruled out: other signed steps in the mints: voteForMinting runs inside this contract (the mint is internal); no other contract is called.
- Ruled out: a lasting stop: the relayer's margins stay within 1,060-1,128 while gas used varies from about 120,000 to 137,000, so its limits follow each transaction's estimate; an estimate made after activation includes the new cost.
- Ruled out: dormancy: the last mint found is the 2026-04-04 burst; the rotate card's log scan found no mint log in blocks 24,808,999-26,438,999. The path is open: any account can relay a vote that six of the nine oracles signed, and the relayer is live (nonce 611 at the block; its later transactions, the last at block 25,265,970, go to another contract, 0xb323692b).
- Ruled out: a whose: the $441 held is tokens at the bridge's own address; mints pay receivers named by the oracles, so whose is left unset, as on the rotate card.
- Ruled out: the oracles' migration notice is the separate card for rotate-signer-before-migrating on this address; not folded here.

### Questions

- The dossier lists no eip8151_more_gas run for this address, so that a higher limit lets a mint pass rests on the code giving the recovery all but 1/64 of the remaining gas (one GAS STATICCALL) and gives no figure for the action.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
