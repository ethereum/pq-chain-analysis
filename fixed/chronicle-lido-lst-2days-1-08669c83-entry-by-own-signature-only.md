---
id: chronicle-lido-lst-2days-1-08669c83-entry-by-own-signature-only
format: 2
title: Chronicle_LIDO_LST_2DAYS_1 cannot lift a feed key whose account has real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a feed key's account takes real code; the authed timelock can lift another key instead.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  name: Chronicle_LIDO_LST_2DAYS_1
  code: verified
  code_url: https://etherscan.io/address/0x08669c836f41aead03e3ef81a59f3b8e72ec417a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1805
  basis: held
activity:
  txs_90d: 8425
impact: liveness
action: Lift only feed keys whose accounts have no real code, through the authed timelock.
evidence_level: source
checks:
- id: wat
  call: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  fn: wat()(bytes32)
  is: '0x4c49444f5f4c53542f3244415953000000000000000000000000000000000000'
  says: wat is LIDO_LST/2DAYS
  for:
  - what
- id: lift-recover
  source: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  file: src/Scribe.sol
  lines:
  - 396
  - 406
  has: require(feed == recovered);
  says: lift recovers an ECDSA registration signature and requires it to equal the lifted key's address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lift-auth
  source: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  file: src/Scribe.sol
  lines:
  - 366
  - 369
  has: auth
  says: lift is called by an authed account, so the feed's signature gates the authed account's act
  for:
  - action
  - evidence-1
  - justification
  - what
- id: challenge-drop
  source: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  file: src/ScribeOptimistic.sol
  line: 271
  has: _drop(address(this), opFeedId);
  says: a successful opChallenge drops the opPoke's feed, which can come back only by lift
  for:
  - what
- id: drop-deletes
  source: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  file: src/Scribe.sol
  lines:
  - 439
  - 446
  has: delete _pubKeys[feedId];
  says: drop deletes the feed's public key, the same key used in poke's Schnorr check
  for:
  - what
- id: lifts-seen
  logs: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  topic: '0x2c44ddc69b8b0966ef9e8edb873b850fb2eff06ca6e2bc37c9adf3551ec39e54'
  from: 19312000
  to: 19313999
  count: 19
  says: 19 FeedLifted events, each after a lift recovery, in blocks 19,312,000 to 19,313,999
  for:
  - evidence-2
  - what
- id: lift-tx
  tx: '0x6c41ccdc10e175ddfd44ae0e6b6a2dd1455bcde245da179a03e6d4a529bc6536'
  to: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  ok: true
  says: the lift of 19 feeds at block 19,313,182 succeeded
  for:
  - evidence-2
  - what
- id: poke-open
  source: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  file: src/Scribe.sol
  lines:
  - 80
  - 84
  has: _poke(pokeData, schnorrData);
  says: poke is external with no auth or caller check
  for:
  - what
- id: schnorr-commit
  source: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  file: src/libs/LibSchnorr.sol
  line: 101
  has: return commitment == recovered;
  says: the Schnorr recovery is compared with the nonce commitment, not a feed's address
  for:
  - what
- id: direct-poke-recent
  call: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  data: '0x00000082000000000000000000000000000000000000000000000000004fb3450737b045000000000000000000000000000000000000000000000000000000006afce6000000000000000000000000000000000000000000000000000000000000000060c94e34d09ada54270e20878d4c41b9615d492176c3f4c7afa3087d1427976810000000000000000000000000ab8f759e7fe6e138abc9ee2d547e06f3a12f69de0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000d15164b608d95a5a8ced7dae6fb00000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000deadbeef'
  at: 26438137
  is: 0x
  says: 'a plain address posting the data of the poke at 26,438,138 succeeds the block before: poke is open to anyone'
  for:
  - what
- id: oppoke-feed
  source: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  file: src/ScribeOptimistic.sol
  lines:
  - 173
  - 175
  has: revert SignerNotFeed(signer);
  says: opPoke reverts unless the recovered signer is a lifted feed
  for:
  - notes
- id: last-oppoke-tx
  tx: '0x1693fb20de884609f4b719a789071cbed87caec4e44bebd5ae211feb4ee83d6f'
  to: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  ok: true
  says: the last opPoke found, block 24,369,180, sent by 0xe21fa766 and signed by feed id 149
  for:
  - notes
- id: tl-authed
  call: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  fn: authed(address)(bool)
  args:
  - '0x40c33e796be78148cec983c2202335a0962d172a'
  is: 'true'
  says: the timelock 0x40c33e79 is authed on the oracle
  for:
  - action
  - evidence-3
  - justification
- id: tl-delay
  call: '0x40c33e796be78148cec983c2202335a0962d172a'
  fn: getMinDelay()(uint256)
  is: '604800'
  says: the timelock's minimum delay is 7 days
  for:
  - evidence-3
- id: lift-tl
  call: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  data: '0x0760861b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8000000000000000000000000000000000000000000000000000000000000001bf6c0d2b395598f8f27204dfd94f48cad3f2eb0164bd7b0bd336f636459f67e170c1a3d542c23c8222a04069318e2295c51da5fc8848871cf44afc5ae2b847e10'
  from: '0x40c33e796be78148cec983c2202335a0962d172a'
  is: '0x000000000000000000000000000000000000000000000000000000000000007e'
  says: lifting a fresh key with its own signature succeeds from the timelock
  for:
  - action
  - evidence-3
  - justification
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
- id: no-1271
  bytecode: '0x08669c836f41aead03e3ef81a59f3b8e72ec417a'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the oracle's code
  for:
  - notes
- id: feed21-code
  code: '0x15e6e59f95000e5039cbff5f23fda9c03d971f66'
  is: empty
  says: the lifted feed 0x15e6e59f has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-08669c83-4, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Chronicle Scribe LIDO_LST/2DAYS, re-filed under entry-by-own-signature-only after the verifier
    on #149: lift (authed only) registers a feed key only with that key''s own ECDSA signature (the key named in
    the call), so a key whose account takes real code cannot be lifted or re-lifted; lifted feeds keep signing poke,
    and opPoke is only a shortcut of poke. LOW -> INFORMATIONAL PQ-21, liveness. The refuter''s last answer (agree)
    had offered PQ-21 as the alternative; card text unchanged.'
related: []
---

## What happens

This Chronicle oracle (wat LIDO_LST/2DAYS) lifts a feed key only with that key's own ECDSA signature, sent by an authed account. A key whose account takes real code cannot be lifted or re-lifted; lifted feeds keep signing poke, and opPoke is only a shortcut of poke.

## Evidence

- [lift](https://etherscan.io/address/0x08669c836f41aead03e3ef81a59f3b8e72ec417a#code) recovers an ECDSA registration signature and requires it to equal the lifted key's address.
- [A lift of 19 feeds](https://etherscan.io/tx/0x6c41ccdc10e175ddfd44ae0e6b6a2dd1455bcde245da179a03e6d4a529bc6536) at block 19,313,182 recovered each key's registration signature.
- [An authed timelock](https://etherscan.io/address/0x40c33e796be78148cec983c2202335a0962d172a) with a 7-day delay can lift a key; its proposer is a 2-owner-threshold Safe, and anyone executes.

## Reviewer notes

### Mechanism

lift (Scribe.sol lines 366-406) is auth; _lift computes the address of the submitted public key, recovers an ECDSA signature of feedRegistrationMessage and requires the two to be equal (lines 400-406), then stores the key under the id taken from the address's top byte. Under EIP-8151 the recovery returns nothing for a key whose account has real code, so such a key cannot be lifted, nor lifted again after drop (lines 439-446) or after a successful opChallenge's self-drop (ScribeOptimistic.sol line 271). An EIP-7702 delegation still recovers. Lifted keys keep working in poke (Scribe.sol 80-116), which has no caller check and verifies a Schnorr signature of bar (13) feeds, comparing the ecrecover result with the nonce commitment (LibSchnorr.sol line 101), not with a feed's account. opPoke (ScribeOptimistic.sol 121-207) also recovers one feed's ECDSA signature, but posts the same Schnorr-signed data that anyone can send to poke, so it is only a shortcut. The timelock 0x40c33e796be78148cec983c2202335a0962d172a is authed, has a minimum delay of 604,800 seconds and can call lift at the block; PROPOSER_ROLE was granted at block 19,567,984 to the Safe 0xc8910d85511dfe915630bfccb6bf98973e67f827 (threshold 2, Safe nonce 32), which holds it at the block; the zero address holds EXECUTOR_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: opPoke as the notice: a feed whose account takes real code loses opPoke, but poke, open to anyone, posts the same Schnorr-signed value (a plain address posting the 26,438,138 poke's data succeeds at 26,438,137); last opPoke found at block 24,369,180 (2 Feb 2026), sent by 0xe21fa766d808bd735b41cfd6b13cdb90b97f41ff and signed by feed id 149.
- Ruled out: poke and opChallenge breaking: their Schnorr check compares the recovery with the nonce commitment, not a feed's account.
- Ruled out: dropping a feed ahead of its migration: drop deletes the feed's public key, which is also its Schnorr key in poke, so the action does not ask for it.
- Ruled out: a feed that already has code: the 25 addresses feeds() lists had no code at the block (0x15e6e59f95000e5039cbff5f23fda9c03d971f66 is checked here).
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e selector.
- Ruled out: a gas failure with nobody migrating: the poke replay passes under EIP-8151 alone, and three real pokes pass by eth_call at the block before with 3,100 below their limits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
