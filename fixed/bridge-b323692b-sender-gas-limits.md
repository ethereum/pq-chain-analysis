---
id: bridge-b323692b-sender-gas-limits
format: 2
title: TON bridge unlocks relayed with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: 214 of 424 unlocks found since 3 April 2026 had at most 5,850 gas to spare, below the 18,600 more;
  senders can raise it.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 574602
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have relayer 0xe0b125a9 and senders 0x3aaf1cb1 and 0x28de85e9 re-estimate unlock and vote gas limits under
  EIP-8151 rules.
evidence_level: onchain
checks:
- id: threshold
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  line: 56
  has: signatures.length >= (2 * oracleSet.length + 2) / 3,
  says: 'a vote needs signatures from (2n+2)/3 oracles: six of nine'
  for:
  - what
- id: loop
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  lines:
  - 62
  - 69
  has: checkSignature(digest, signatures[i]);
  says: every signature in the vote is checked, so each one costs a recovery
  for:
  - what
- id: unlock
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  lines:
  - 104
  - 107
  has: _generalVote(_id, signatures);
  says: unlock pays tokens out only after the oracle vote passes
  for:
  - what
  - whose
- id: rotate
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  lines:
  - 112
  - 121
  has: function voteForNewOracleSet(
  says: oracle changes go through the same vote
  for:
  - what
- id: recover-line
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/SignatureChecker.sol
  line: 36
  has: ecrecover(prefixedHash, v, r, s) == sig.signer,
  says: each signature is recovered with the plain ecrecover
  for:
  - what
- id: gas-all
  bytecode: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  has: 80840390855afa
  says: 'the call to the recovery precompile takes GAS: no fixed gas amount'
  for:
  - action
  - what
- id: set
  call: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  fn: getFullOracleSet()(address[])
  is:
  - '0x350c296d70318b050e1e85c315f411c5c4cb1c7b'
  - '0x11703c63ad0edbd152bc963b1065d25a84915c1c'
  - '0x6d5e361f7e15eba73e41904f4fb2a7d2ca045162'
  - '0x43931b8c29e34a8c16695408cd56327f511cf086'
  - '0x7a0d3c42f795ba2db707d421add31deda9f1fec1'
  - '0x88352632350690ef22f9a580e6b413c747c01fb2'
  - '0xeb8975966daf0c86721c14b8bb7dfb89fcbb99ca'
  - '0x48bf4a783ecfb7f9aacab68d28b06fdaff37ac43'
  - '0x954ae64bb0268b06ffefbb6f454867a5f2cb3177'
  says: the bridge has nine oracles
  for:
  - what
- id: tx-first
  tx: '0xaaeae65690ebec51797e4c57f1ecd47212cb0a6f8844ea1130ea205a9db1fc2b'
  to: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  ok: true
  says: 'an unlock from 0xe0b125a9, block 25,093,545: limit 164,729, least that passes 163,929 (eth_call bisect)'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-last
  tx: '0x9bdb92e59a4c230bce71e2ec19c11db46ef7d838355985d37c3dcea88b308b40'
  to: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  ok: true
  says: 'the relayer''s last unlock, block 25,265,843: limit 155,784, least that passes 155,089 (eth_call bisect)'
  for:
  - action
  - justification
  - what
- id: tx-min
  tx: '0x43fa9d77152802824ec2370af7f8151dfceb3f9b4412b8f9c50324833e1b11c9'
  to: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  ok: true
  says: 'a relayer unlock, block 25,093,645: limit 136,260, least that passes 135,795 (eth_call bisect)'
  for:
  - justification
  - what
- id: tx-vote
  tx: '0x0b905bf056218837dd18eefa50f28057693546bac082a9921ff855df29f1e738'
  to: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  ok: true
  says: 'the relayer''s oracle set vote, block 25,265,970: limit 232,670, least that passes 231,067 (eth_call bisect)'
  for:
  - action
  - evidence-2
- id: tx-switch
  tx: '0x4ef5beff043d0c398cd4e0f165548ed705f9939726c34f39343cfb9392dfc578'
  to: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  ok: true
  says: 'the relayer''s lock switch vote, block 25,265,925: limit 109,387, least that passes 108,650 (eth_call bisect)'
  for:
  - action
- id: tx-3aaf
  tx: '0x9e220205b357186f3506b26beedaaae806ec92e2a63962161f6d31050b3002f2'
  to: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  ok: true
  says: 'an unlock from 0x3aaf1cb1, block 24,937,758: limit 165,618, least that passes 164,808 (eth_call bisect)'
  for:
  - action
  - justification
  - what
- id: tx-28de
  tx: '0xd64feefa211ebb52d5c7007e86a78e42018ba802d82c6b86f35375f04707f9b2'
  to: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  ok: true
  says: 'an unlock from 0x28de85e9, block 25,548,569: limit 165,662, least that passes 164,851 (eth_call bisect)'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: first-log
  logs: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  topic: '0x7288db6a9257374290bd46846c6c7a988c10fad7aeba335d3ed9b30da2bea91c'
  from: 25093545
  to: 25093545
  min: 1
  says: the relayer's first unlock emitted an Unlock log
  for:
  - evidence-1
- id: rel-n0
  nonce: '0xe0b125a9effde05b17ac668d721169bbb69f5089'
  is: 390
  at: 25093544
  says: the relayer had sent 390 transactions before its first unlock
  for:
  - evidence-1
  - justification
  - what
- id: rel-n1
  nonce: '0xe0b125a9effde05b17ac668d721169bbb69f5089'
  is: 611
  at: 25265970
  says: it had sent 611 by its oracle set vote on 2026-06-07
  for:
  - evidence-2
  - justification
  - what
- id: rel-n2
  nonce: '0xe0b125a9effde05b17ac668d721169bbb69f5089'
  is: 611
  says: it sent nothing more up to the block
  for:
  - evidence-2
- id: o1
  code: '0x11703c63ad0edbd152bc963b1065d25a84915c1c'
  is: empty
  says: a signer of the 0x28de85e9 unlock has no code
  for:
  - evidence-3
  - what
- id: o2
  code: '0x350c296d70318b050e1e85c315f411c5c4cb1c7b'
  is: empty
  says: a signer of the 0x28de85e9 unlock has no code
  for:
  - evidence-3
  - what
- id: o3
  code: '0x6d5e361f7e15eba73e41904f4fb2a7d2ca045162'
  is: empty
  says: a signer of the 0x28de85e9 unlock has no code
  for:
  - evidence-3
  - what
- id: o4
  code: '0x7a0d3c42f795ba2db707d421add31deda9f1fec1'
  is: empty
  says: a signer of the 0x28de85e9 unlock has no code
  for:
  - evidence-3
  - what
- id: o5
  code: '0x88352632350690ef22f9a580e6b413c747c01fb2'
  is: empty
  says: a signer of the 0x28de85e9 unlock has no code
  for:
  - evidence-3
  - what
- id: o6
  code: '0x954ae64bb0268b06ffefbb6f454867a5f2cb3177'
  is: empty
  says: a signer of the 0x28de85e9 unlock has no code
  for:
  - evidence-3
  - what
- id: lock
  source: '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  file: contracts/Bridge.sol
  line: 83
  has: IERC20(token).safeTransferFrom(msg.sender, address(this), amount);
  says: lock takes the caller's tokens into the bridge, to be credited on TON
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb323692b6d4db96af1f52e4499a2bd0ded9af3c5'
  is: '465923267915'
  says: the bridge holds 465,923.27 USDT that users locked
  for:
  - whose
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
- who: r-b323692b-g, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and justification: the count is wrong. Unlock logs over blocks 24,780,000-26,438,999 give
    427 unlocks since April 2026; the three of 2026-04-01 (blocks 24,782,668, 24,783,262, 24,783,369, none tight)
    are missing. Write ''214 of the 427 unlocks found since April 2026'' (justification: ''214 of 427 unlocks found''),
    or keep 424 and say ''since 3 April 2026''.; what-1: unlocks need at least six of the nine oracles'' signatures,
    not exactly six (21 of the 427 carried seven or eight, e.g. 0x8b9a957b) (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review (other TON bridge; the failing transactions'' contract): unlocks and oracle
    votes recover at least six of nine oracle signatures (cold, +18,600 for six) with no fixed gas; 214 of 424 unlocks
    since 3 April 2026 tight (relayer 0xe0b125a9 212 plus two votes, 0x3aaf1cb1, 0x28de85e9; last tight 2026-07-16),
    confirmed by the refuter''s own full log scan and bisects. LOW PQ-18, liveness, candidate. Refuter''s count-start
    and signature-threshold wording fixes applied by the reader; resubmitted ACCEPTED.'
related: []
---

## What happens

This TON bridge releases tokens and changes oracles only on at least six of its nine oracles' signatures, each via ecrecover with no fixed gas amount. 214 of the 424 unlocks found since 3 April 2026 had limits at most 5,850 above gas used; six cold recoveries cost 18,600 more, so they would fail.

## Evidence

- [The first of relayer 0xe0b125a9's 212 unlocks](https://etherscan.io/tx/0xaaeae65690ebec51797e4c57f1ecd47212cb0a6f8844ea1130ea205a9db1fc2b), on 2026-05-14, set a limit 800 above the least that passes.
- [Its oracle set vote](https://etherscan.io/tx/0x0b905bf056218837dd18eefa50f28057693546bac082a9921ff855df29f1e738) on 2026-06-07, the relayer's last transaction found, set a limit 1,603 above the least that passes.
- [An unlock by 0x28de85e9](https://etherscan.io/tx/0xd64feefa211ebb52d5c7007e86a78e42018ba802d82c6b86f35375f04707f9b2) on 2026-07-16, the last tight one found, set a limit 811 above the least that passes.

## Reviewer notes

### Mechanism

unlock (Bridge.sol 101-110) and the three votes (112-148) run _generalVote (51-70): (2n+2)/3 = 6 sorted oracle signatures, each a plain ecrecover in checkSignature (SignatureChecker.sol 7-39), whose STATICCALL takes GAS (80840390855afa). Unlock logs in blocks 24,800,000-26,438,999 (2,000-block reads): 424, from 424 successful unlock transactions (first 24,819,060, last 26,139,119). Receipts: 212 from 0xe0b125a9 (25,093,545-25,265,843) 5,442-5,850 above gas used, one each from 0x3aaf1cb1 (5,787) and 0x28de85e9 (5,788), all with six signatures; the least passing limit is at least the gas used, so all 214 are under 18,600. The other 210, from 38 senders, had 32,700 or more. Bisects (block before, original sender, same calldata, value 0): relayer 0xaaeae656 800, 0x9bdb92e5 695, 0x43fa9d77 465, 0xe9fc21f8 873; 0x3aaf1cb1 810; 0x28de85e9 811; non-tight lowest 0xa92c00c8 27,723, 0xcc690b80 27,729 (six signatures), 0x10204e51 29,763 (seven). Relayer nonce 390 at 25,093,544, 611 at 25,265,970 and at the block: 221 transactions, 212 unlocks, three reverted unlocks, three Wrapped TON transfers, one call to 0x4c82d1fb, and two tight votes on 2026-06-07 (voteForSwitchLock 737, voteForNewOracleSet 1,603). The six oracles of the 0x28de85e9 unlock have no code: six cold recoveries.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery's STATICCALL takes GAS; a sender's limit, not a fixed-gas card.
- Ruled out: other signed steps: unlock calls only the token's transfer and balanceOf.
- Ruled out: the relayer's three failed unlocks (nonces 495, 592, 593) reverted with over 83,000 gas left, not on gas.
- Ruled out: the other 210 unlocks: 27,723 or more above the least that passes in the lowest measured, above 3,100 per signature.
- Ruled out: a stopped bridge: the last unlock found (block 26,139,119, 2026-10-07) succeeded; anyone can relay a signed vote. Locks are off (allowLock false); unlocks run.
- Ruled out: the oracles' notice is card bridge-b323692b-rotate-signer-before-migrating; the relayer's mints are on the 0x582d872a card.

### Questions

- The dossier lists no eip8151_more_gas run for this address, so that a higher limit lets an unlock pass rests on the code giving the recovery all but 1/64 of the remaining gas (GAS before the STATICCALL) and gives no figure for the action.
- Confirm with a logs read: Unlock logs (topic 0x7288db6a9257374290bd46846c6c7a988c10fad7aeba335d3ed9b30da2bea91c) of this bridge in blocks 24,800,000-26,438,999 number 424; with receipts, 212 from 0xe0b125a9 and one each from 0x3aaf1cb1 and 0x28de85e9 are the only ones under 18,600 above gas used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
