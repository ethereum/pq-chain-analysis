---
id: publiclock-28ee5846-signed-shortcut-lost
format: 2
title: Tonytins lock key holders whose accounts take real code lose the signed cancel
status: confirmed
severity: INFORMATIONAL
justification: Only the signed cancel stops for a holder with real code; cancelling directly still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x28ee5846479b8d81389e24861d537fa170403b23'
  name: PublicLock
  code: verified
  code_url: https://etherscan.io/address/0x2d5487420fbeb5ba74eadf51084d4f71e1733983#code
  proxy_of: '0x2d5487420fbeb5ba74eadf51084d4f71e1733983'
  copies: 23
  family: 854d737b41c7028140a4e0d4a2ca3034
  upgradeable: 'no'
  admin: '0x341a3a994a150962f3e82b195873b736daeb4bb3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell key holders to cancel with cancelAndRefund from their own account once it takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2d5487420fbeb5ba74eadf51084d4f71e1733983'
  file: PublicLock.sol
  lines:
  - 2810
  - 2815
  has: ) == _keyOwner, 'INVALID_SIGNATURE'
  says: the off-chain approval is accepted only if ecrecover returns the key owner
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0x2d5487420fbeb5ba74eadf51084d4f71e1733983'
  file: PublicLock.sol
  lines:
  - 2910
  - 2919
  has: consumeOffchainApproval(getCancelAndRefundApprovalHash(_keyOwner, msg.sender), _signature, _keyOwner)
  says: cancelAndRefundFor cancels a key on its owner's signed approval
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x2d5487420fbeb5ba74eadf51084d4f71e1733983'
  file: PublicLock.sol
  lines:
  - 2897
  - 2903
  has: _cancelAndRefund(msg.sender, refund);
  says: cancelAndRefund lets the key owner cancel its own key without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: refund-to
  source: '0x2d5487420fbeb5ba74eadf51084d4f71e1733983'
  file: PublicLock.sol
  line: 2993
  has: _transfer(tokenAddress, _keyOwner, refund);
  says: the refund goes to the key owner
  for:
  - what
  - whose
- id: price
  call: '0x28ee5846479b8d81389e24861d537fa170403b23'
  fn: keyPrice()(uint256)
  args: []
  is: '1000000000000000000'
  says: a key costs 1e18 units of the lock's token
  for:
  - what
- id: token
  call: '0x28ee5846479b8d81389e24861d537fa170403b23'
  fn: tokenAddress()(address)
  args: []
  is: '0x89d24A6b4CcB1B6fAA2625fE562bDD9a23260359'
  says: keys are paid in the token at 0x89d24a6b…, the first (single-collateral) Dai
  for:
  - what
- id: symbol
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: symbol()(bytes32)
  args: []
  is: '0x4441490000000000000000000000000000000000000000000000000000000000'
  says: that token's symbol is DAI
  for:
  - what
- id: duration
  call: '0x28ee5846479b8d81389e24861d537fa170403b23'
  fn: expirationDuration()(uint256)
  args: []
  is: '2592000'
  says: a key lasts 30 days
  for:
  - what
- id: supply
  call: '0x28ee5846479b8d81389e24861d537fa170403b23'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no key has ever been sold or granted
  for:
  - what
- id: count
  source: '0x2d5487420fbeb5ba74eadf51084d4f71e1733983'
  file: PublicLock.sol
  line: 1898
  has: totalSupply++;
  says: totalSupply counts every key ever assigned
  for:
  - what
- id: alive
  call: '0x28ee5846479b8d81389e24861d537fa170403b23'
  fn: isAlive()(bool)
  args: []
  is: 'true'
  says: the lock is not disabled
  for:
  - what
- id: grant
  source: '0x2d5487420fbeb5ba74eadf51084d4f71e1733983'
  file: PublicLock.sol
  lines:
  - 2354
  - 2358
  has: onlyOwner
  says: the lock owner can grant keys
  for:
  - what
- id: owner
  call: '0x28ee5846479b8d81389e24861d537fa170403b23'
  fn: owner()(address)
  args: []
  is: '0x341A3A994A150962F3e82b195873B736dAEb4bB3'
  says: the lock's owner
  for:
  - what
- id: owner-eoa
  nonce: '0x341a3a994a150962f3e82b195873b736daeb4bb3'
  is: 215
  says: the owner has sent 215 transactions, so it is a live key
  for:
  - what
- id: owner-code
  code: '0x341a3a994a150962f3e82b195873b736daeb4bb3'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: record-call
  source: '0x2d5487420fbeb5ba74eadf51084d4f71e1733983'
  file: PublicLock.sol
  line: 2678
  has: unlockProtocol.recordKeyPurchase(inMemoryKeyPrice,
  says: every purchase reports the key price to Unlock before charging
  for:
  - what
- id: record-fails
  call: '0x3d5409cce1d45233de1d4ebdee74b8e004abdd13'
  from: '0x28ee5846479b8d81389e24861d537fa170403b23'
  data: '0x939d9f1f0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: Unlock's recordKeyPurchase reverts for this lock at a price of 1e18
  for:
  - what
- id: record-free
  call: '0x3d5409cce1d45233de1d4ebdee74b8e004abdd13'
  from: '0x28ee5846479b8d81389e24861d537fa170403b23'
  data: '0x939d9f1f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: the same call succeeds at a price of 0
  for:
  - what
- id: reprice
  source: '0x2d5487420fbeb5ba74eadf51084d4f71e1733983'
  file: PublicLock.sol
  lines:
  - 1649
  - 1657
  has: onlyOwner
  says: the owner can change the key price while the lock is alive
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-28ee5846, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the lock cannot sell a key at its 1-Dai price: purchase calls Unlock''s recordKeyPurchase,
    which reverts for this lock at the pinned block; the card should say only the owner can grant a key (or reprice),
    not that it can still sell one (the card was edited after this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: PublicLock cancelAndRefundFor is ECDSA-only, direct cancelAndRefund
    open. The refuter''s objection (keys cannot be bought at today''s price) is resolved: What happens now says
    keys come only from an owner grant or price change, with checks.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b834b27e583091f7b60433ed154279737e541c7649beeff1ba1e0e9692952954"
related: []
---

## What happens

This lock has no keys; a purchase at its 1-Dai price fails, so a key can come only from an owner grant or a price change. A holder's ECDSA signature lets an account it names cancel its key and refund the holder. A holder whose account takes real code loses that; cancelling directly still works.

## Evidence

- [cancelAndRefundFor](https://etherscan.io/address/0x2d5487420fbeb5ba74eadf51084d4f71e1733983#code) needs a signature that ecrecover maps to the key holder; cancelAndRefund lets the holder cancel directly.

## Reviewer notes

### Mechanism

The address is a minimal clone of the PublicLock (version 5) implementation. cancelAndRefundFor (lines 2910-2919) runs the consumeOffchainApproval modifier, which requires ECDSA.recover of the signed approval hash to equal _keyOwner (lines 2810-2815), then cancels the key; _cancelAndRefund pays the refund to the key owner (line 2993). cancelAndRefund (lines 2897-2903) does the same for msg.sender without a signature. The refund value requires a valid key. At the block totalSupply is 0 (it only increments, line 1898), isAlive is true, so no key exists yet. purchase calls Unlock's recordKeyPurchase with the key price before charging (line 2678); at the block that call, made from this lock, reverts at 1e18 and succeeds at 0, so no purchase at today's price goes through. The owner can change the price (updateKeyPrice, lines 1649-1657) and, an account with no code and 215 transactions, can grant keys (grantKeys, lines 2354-2358). Keys are priced at 1e18 units of the token at 0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359, whose symbol is DAI. The signed path is dormant: no holder exists to sign.

### Checks

- Header facts: this address alone, at block 26,438,999; 23 addresses run this code.
- Ruled out: an ERC-1271 path for a key holder with code: the modifier only compares the recovered address (lines 2810-2815).
- Ruled out: a closed path: isAlive is true and the owner is live; it can grant keys or change the price, and a holder could then cancel by signature.
- Ruled out: a second recovery: ECDSA.recover is called only in the modifier, which only cancelAndRefundFor uses.
- Ruled out: other copies: 22 more addresses run this code; this card covers this address only.
- Ruled out: a rated issue: the recovery is a Solidity ecrecover that forwards all gas, and no transaction called this address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
