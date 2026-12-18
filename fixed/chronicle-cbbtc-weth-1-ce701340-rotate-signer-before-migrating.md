---
id: chronicle-cbbtc-weth-1-ce701340-rotate-signer-before-migrating
format: 2
title: Chronicle_CBBTC_WETH_1 opPoke stops for a feed whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a feed moves its account to real code; an authed account can drop that feed and lift
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  name: Chronicle_CBBTC_WETH_1
  code: verified
  code_url: https://etherscan.io/address/0xce701340261a3dc3541c5f8a6d2be689381c8fcc#code
  copies: 46
  family: a721f47adbcc6ddcfaa1b2d17b79d92a
  upgradeable: 'no'
value:
  usd: 1805
  whose: operator
  basis: held
activity:
  txs_90d: 197
impact: liveness
action: Before a feed's account takes real code, drop that feed through an authed account and lift a new key signed
  by its holder.
evidence_level: source
checks:
- id: wat
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  fn: wat()(bytes32)
  is: '0x555344432f555344000000000000000000000000000000000000000000000000'
  says: the oracle's wat is USDC/USD in ASCII
  for:
  - what
- id: bar
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  fn: bar()(uint8)
  is: '13'
  says: a poke needs a Schnorr signature of 13 feeds
  for:
  - what
- id: bar-equal
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/Scribe.sol
  line: 166
  has: if (numberFeeds != bar) {
  says: the Schnorr check needs exactly bar feeds
  for:
  - what
- id: poke-schnorr
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/Scribe.sol
  lines:
  - 103
  - 106
  has: (ok, err) = _verifySchnorrSignature(
  says: poke accepts a price only with a valid Schnorr signature
  for:
  - evidence-1
  - what
- id: schnorr-commit
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/libs/LibSchnorr.sol
  line: 101
  has: return commitment == recovered;
  says: the Schnorr check compares the recovery with the signature's commitment
  for:
  - evidence-1
  - what
- id: oppoke-recover
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/ScribeOptimistic.sol
  line: 161
  has: address signer = ecrecover(
  says: opPoke recovers one ECDSA signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: oppoke-feed
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/ScribeOptimistic.sol
  lines:
  - 173
  - 175
  has: revert SignerNotFeed(signer);
  says: opPoke reverts unless the recovered signer is a lifted feed
  for:
  - evidence-1
  - justification
  - what
- id: lift-recover
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/Scribe.sol
  lines:
  - 400
  - 406
  has: require(feed == recovered);
  says: lift needs the new key's own ECDSA registration signature
  for:
  - action
- id: lift-auth
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/Scribe.sol
  lines:
  - 366
  - 369
  has: auth
  says: lift is callable only by an authed account
  for:
  - action
  - justification
- id: drop-auth
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/Scribe.sol
  line: 425
  has: function drop(uint8 feedId) external auth {
  says: drop is callable only by an authed account
  for:
  - action
  - justification
- id: tl-authed
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  fn: authed(address)(bool)
  args:
  - '0x40c33e796be78148cec983c2202335a0962d172a'
  is: 'true'
  says: the timelock 0x40c33e79 is authed on the oracle
  for:
  - action
  - evidence-3
- id: tl-delay
  call: '0x40c33e796be78148cec983c2202335a0962d172a'
  fn: getMinDelay()(uint256)
  is: '604800'
  says: the timelock's minimum delay is 7 days
  for:
  - evidence-3
- id: tl-code
  code: '0x40c33e796be78148cec983c2202335a0962d172a'
  is: contract
  says: the authed timelock is a contract
  for:
  - evidence-3
- id: drop-tl
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  data: '0xc83c63340000000000000000000000000000000000000000000000000000000000000015'
  from: '0x40c33e796be78148cec983c2202335a0962d172a'
  is: 0x
  says: drop(21) succeeds from the authed timelock at the block
  for:
  - action
  - evidence-3
  - justification
- id: lift-tl
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  data: '0x0760861b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8000000000000000000000000000000000000000000000000000000000000001bf6c0d2b395598f8f27204dfd94f48cad3f2eb0164bd7b0bd336f636459f67e170c1a3d542c23c8222a04069318e2295c51da5fc8848871cf44afc5ae2b847e10'
  from: '0x40c33e796be78148cec983c2202335a0962d172a'
  is: '0x000000000000000000000000000000000000000000000000000000000000007e'
  says: lifting a fresh key with its signature succeeds from the timelock
  for:
  - action
  - evidence-3
  - justification
- id: feed21
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  fn: feeds(address)(bool)
  args:
  - '0x15e6e59f95000e5039cbff5f23fda9c03d971f66'
  is: 'true'
  says: 0x15e6e59f is a lifted feed with id 21
  for:
  - notes
- id: feed21-code
  code: '0x15e6e59f95000e5039cbff5f23fda9c03d971f66'
  is: empty
  says: the feed 0x15e6e59f has no code at the block
  for:
  - notes
- id: recov-not-feed
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  fn: feeds(address)(bool)
  args:
  - '0xe9ea160b8ee7f1a61ef3d2e6e528c865b22c03cc'
  is: 'false'
  says: an address recovered in a poke is not a feed
  for:
  - notes
- id: replay-not-feed
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  fn: feeds(address)(bool)
  args:
  - '0x18b079b0db64d14149569932fcb8051198681cc9'
  is: 'false'
  says: the family replay's recovered address is not a feed here
  for:
  - notes
- id: no-1271
  bytecode: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  has: 1626ba7e
  absent: true
  says: the oracle's code has no ERC-1271 selector
  for:
  - notes
- id: op-feed-id
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  fn: opFeedId()(uint8)
  is: '149'
  says: an opPoke was made at some time, last by feed id 149
  for:
  - notes
- id: oppoked-none
  logs: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  topic: '0xb9dc937c5e394d0c8f76e0e324500b88251b4c909ddc56232df10e2ea42b3c63'
  from: 26437000
  to: 26438999
  count: 0
  says: no OpPoked event in the last 2,000 blocks before the block
  for:
  - notes
- id: poke-tx
  tx: '0x1e283782ff7a485834c073404bf6a8bfce144a1fa800d9110d8521eec143387d'
  to: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  ok: true
  says: a poke sent straight to the oracle succeeded at block 26,438,361
  for:
  - evidence-2
- id: poked-log
  logs: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  topic: '0x7045db5134e0c7ca4bff0c0e096616ef4ebb36b719cd00c5f0ba4f4475ecceee'
  from: 26437000
  to: 26438999
  min: 1
  says: the oracle emitted a Poked event in its last 2,000 blocks
  for:
  - evidence-2
- id: reward-src
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/ScribeOptimistic.sol
  lines:
  - 560
  - 563
  has: 'return balance > maxChallengeReward ? maxChallengeReward : balance;'
  says: the oracle's ETH balance funds the challenge reward
  for:
  - whose
- id: reward-pay
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/ScribeOptimistic.sol
  lines:
  - 274
  - 276
  has: if (_sendETH(payable(msg.sender), reward)) {
  says: a successful challenger is paid the reward
  for:
  - notes
- id: reward-call
  source: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  file: src/ScribeOptimistic.sol
  line: 583
  has: '(bool ok,) = to.call{value: amount}("");'
  says: the reward is sent with a call that sets no gas amount
  for:
  - notes
- id: challenge-reward
  call: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  fn: challengeReward()(uint256)
  is: '1000000000000000000'
  says: the challenge reward at the block is 1 ETH
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  is: '1000000000000000000'
  says: the oracle holds 1 ETH
  for:
  - whose
- id: tl-proposer-granted
  logs: '0x40c33e796be78148cec983c2202335a0962d172a'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x000000000000000000000000c8910d85511dfe915630bfccb6bf98973e67f827'
  from: 19567966
  to: 19567999
  count: 1
  says: the timelock granted PROPOSER_ROLE to the Safe 0xc8910d85 at block 19,567,984
  for:
  - action
  - evidence-3
- id: prop-role
  call: '0x40c33e796be78148cec983c2202335a0962d172a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xc8910d85511dfe915630bfccb6bf98973e67f827'
  is: 'true'
  says: the Safe 0xc8910d85 holds PROPOSER_ROLE at the block
  for:
  - action
  - evidence-3
- id: exec-open
  call: '0x40c33e796be78148cec983c2202335a0962d172a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x0000000000000000000000000000000000000000'
  is: 'true'
  says: 'the zero address holds EXECUTOR_ROLE: anyone can execute'
  for:
  - action
- id: prop-code
  code: '0xc8910d85511dfe915630bfccb6bf98973e67f827'
  is: contract
  says: the proposer is a contract
  for:
  - notes
- id: prop-version
  call: '0xc8910d85511dfe915630bfccb6bf98973e67f827'
  fn: VERSION()(string)
  is: 1.3.0
  says: the proposer is a Safe 1.3.0
  for:
  - evidence-3
- id: prop-threshold
  call: '0xc8910d85511dfe915630bfccb6bf98973e67f827'
  fn: getThreshold()(uint256)
  is: '2'
  says: the proposer Safe needs 2 owner signatures
  for:
  - evidence-3
- id: prop-nonce
  call: '0xc8910d85511dfe915630bfccb6bf98973e67f827'
  fn: nonce()(uint256)
  is: '32'
  says: 'the proposer Safe has executed 32 transactions: live'
  for:
  - evidence-3
- id: prop-acct-nonce
  nonce: '0xc8910d85511dfe915630bfccb6bf98973e67f827'
  is: 1
  says: the proposer contract has nonce 1
  for:
  - notes
- id: last-oppoke
  logs: '0xce701340261a3dc3541c5f8a6d2be689381c8fcc'
  topic: '0xb9dc937c5e394d0c8f76e0e324500b88251b4c909ddc56232df10e2ea42b3c63'
  from: 24369000
  to: 24370999
  count: 1
  says: the last OpPoked found, block 24,370,581 (2 Feb 2026)
  for:
  - what
- id: last-oppoke-tx
  tx: '0xd8b4eb740d88091391ba4261a8d47b5b3d9f131d533ebcbfe2d38cb1bd7ddd53'
  to: '0xca11bde05977b3631167028862be2a173976ca11'
  ok: true
  says: that opPoke transaction, sent through Multicall3; it emitted the OpPoked of last-oppoke
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce701340, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card presents opPoke as a route the oracle takes prices by, but the last OpPoked
    found is at block 24,370,581 (2 Feb 2026) and none came after through block 26,438,999; prices come only by
    poke. The card should say ''opPoke, last found on 2 Feb 2026'' so the reader knows the only affected route is
    unused. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chronicle oracle ''Chronicle_CBBTC_WETH_1'' (wat USDC/USD; 46 copies). opPoke recovers one feed''s
    ECDSA signature and reverts unless it is the stored feed key (a feed with real code reverts SignerNotFeed);
    poke and opChallenge use Schnorr against commitment addresses, unaffected. 25 feeds, none with code. The authed
    timelock 0x40c3...172a (7-day delay; proposer a 2-of-3 Safe; anyone executes) can drop and lift feeds (simulated).
    opPoke dormant: last found 2 Feb 2026. 1 ETH challenge bounty (operator). Re-rated LOW -> INFORMATIONAL PQ-17,
    liveness. Refuter objected only that opPoke''s dormancy was unstated; the reader added it with the refuter''s
    checks and resubmitted ACCEPTED.'
related: []
---

## What happens

This Chronicle oracle (wat USDC/USD) takes prices by poke, signed with Schnorr by 13 feeds, or by opPoke, ECDSA-signed by one feed; last opPoke found 2 Feb 2026. A feed whose account takes real code can no longer opPoke; its part in poke still counts, and an EIP-7702 delegation keeps opPoke.

## Evidence

- [_opPoke](https://etherscan.io/address/0xce701340261a3dc3541c5f8a6d2be689381c8fcc#code) recovers one ECDSA signature and reverts unless it matches a lifted feed's key; poke checks a Schnorr signature instead.
- [A poke](https://etherscan.io/tx/0x1e283782ff7a485834c073404bf6a8bfce144a1fa800d9110d8521eec143387d) updated the price at block 26,438,361.
- [An authed timelock](https://etherscan.io/address/0x40c33e796be78148cec983c2202335a0962d172a) with a 7-day delay can drop a feed and lift a new one; its proposer is a 2-of-3 Safe with Safe nonce 32.

## Reviewer notes

### Mechanism

_opPoke (ScribeOptimistic.sol lines 121-207) recovers one ECDSA signature over the opPoke message (line 161), takes the feed id from the top byte of the recovered address and reverts with SignerNotFeed unless the stored public key of that id hashes to the same address (lines 169-175). Under EIP-8151 the recovery returns nothing for a feed whose account has real code, so that feed's opPoke reverts; an EIP-7702 delegation still recovers. poke (Scribe.sol lines 86-116) and opChallenge instead verify a Schnorr signature of exactly bar (13) lifted feeds (lines 147-221): LibSchnorr aggregates the stored public keys and compares the ecrecover result with the signature's commitment address (LibSchnorr.sol line 101), not with any feed's account, so a feed that migrates still signs there. The feed keys are stored in _pubKeys; drop and lift are auth (Scribe.sol lines 366-446), and lift requires the new key's own ECDSA signature of the feed registration message (lines 392-406). The timelock 0x40c33e796be78148cec983c2202335a0962d172a is authed and has a minimum delay of 604,800 seconds and can call drop and lift at the block. PROPOSER_ROLE was granted at block 19,567,984 to the Safe 1.3.0 0xc8910d85511dfe915630bfccb6bf98973e67f827 (2 of 3 owners, Safe nonce 32), which holds it at the block; EXECUTOR_ROLE is held by the zero address, so anyone executes a ready operation.

### Checks

- Header facts: this address alone, at block 26,438,999; 46 addresses run this code.
- Ruled out: poke and opChallenge breaking: their Schnorr check compares the recovery with the signature's commitment; recovered addresses seen in the study's window, such as 0xe9ea160b8ee7f1a61ef3d2e6e528c865b22c03cc, are not feeds of this oracle.
- Ruled out: a feed that already has code: the 25 addresses that feeds() lists had no code at the block, read one by one (0x15e6e59f95000e5039cbff5f23fda9c03d971f66 is checked here).
- Ruled out: the family replay 0xcf74f238d1c3a7278c315411e3554926a10af0ace343b3c925317c97899bab71 is a Multicall3 transaction whose recovered address 0x18b079b0db64d14149569932fcb8051198681cc9 is not a feed of this oracle; it is not cited.
- Ruled out: lift: a key whose account has real code cannot be lifted, since lift recovers that key's own registration signature; that is a registration path, a different root issue, not filed here.
- Ruled out: no OpPoked event was found from this address in blocks 26,397,000 to 26,438,999 (2,000-block reads); opFeedId() is 149, so an opPoke was made at some earlier time.
- Ruled out: consistency: the format-1 cards chronicle-lido-lst-2days-1-08669c83 and chroniclevao-galaxy-clo-consumer-bc81091a (rotate-signer-before-migrating) rate Chronicle oracles LOW; this card is a migration notice, INFORMATIONAL.
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
