---
id: exchange-33d6461a-signed-shortcut-lost
format: 2
title: Exchange depositors who take real code lose signed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor moves to real code; withdraw needs no signature, but sends ETH with only
  2,300 gas.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code
  copies: 3
  family: 4b35ffc79ef081a28e8840c7dfc96238
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 6543
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell depositors to withdraw, ETH first, before moving their accounts to real code.
evidence_level: source
checks:
- id: deposit
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 327
  has: addBalance(address(0), msg.sender, msg.value);
  says: deposited ETH is credited to the depositor's own balance
  for:
  - what
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  is: '3625592963000000000'
  says: the exchange holds 3.6256 ETH at the block
  for:
  - what
  - whose
- id: trade-maker
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 567
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: trade requires ECDSA to recover the maker
  for:
  - evidence-1
- id: trade-taker
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 574
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: trade requires ECDSA to recover the taker
  for:
  - evidence-1
- id: admin-withdraw
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 414
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) != user) throw;
  says: adminWithdraw requires ECDSA to recover the user it pays
  for:
  - evidence-1
  - justification
  - what
- id: cancel
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 809
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", cancelHash), v[1], rs[2], rs[3]) == cancelAddresses[3]);
  says: cancelOrder requires ECDSA to recover the user who cancels
  for:
  - notes
- id: withdraw-direct
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  lines:
  - 366
  - 372
  has: subBalance(token, msg.sender, amount);
  says: withdraw debits the caller's own balance and takes no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-send
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 375
  has: if (!msg.sender.send(amount)) throw;
  says: withdraw pays ETH with send, which forwards 2,300 gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  fn: owner()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the operator is 0x9544...6381
  for:
  - what
- id: owner-eoa
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the operator account has no code
  for:
  - what
- id: no-1271
  bytecode: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: owner-nonce
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  min: 921
  says: the owner is a used EOA, presumed live
  for:
  - what
- id: admin-only
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 410
  has: ) onlyAdmin returns (bool success) {
  says: signed withdrawals are submitted only by the operator's admins
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33d6461a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the card speaks of an operator that trades and withdraws as if live, but no recovery
    since block 9,292,978 and no call in 90 days; it must state the exchange is dormant and that the live owner
    could restart it (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19), impact funds-locked. The exchange''s operator
    submits withdrawals a depositor signed with ECDSA (adminWithdraw, line 414, onlyAdmin line 410), with no ERC-1271
    path; the direct withdraw (lines 366-376) needs no signature but pays ETH with send, 2,300 gas, so ETH stays
    unless the new code accepts that. Corrections by the reader: on the refuter''s objection, What happens now says
    the exchange is idle (no call in 90 days) and its owner (nonce 921) can still run it; and signed trading, which
    has no direct form, was taken off this card and added as its own row (entry-by-own-signature-only), so the card
    covers one issue. Title, justification and action rewritten; the refuter''s no-1271, admin-only and owner-nonce
    checks added.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw requires ecrecover == user (Exchange.sol:414); direct withdraw (366-379) needs no signature but pays ETH via send (375); no ERC-1271 in code"
  claims: "136ed950ce685e09758e69b0956831a8a5603fb6fe349013761a03e0b0cb728d"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the depositor sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; the operator's signed withdrawal is vouched by the depositor's wallet when the operator calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the depositor sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "136ed950ce685e09758e69b0956831a8a5603fb6fe349013761a03e0b0cb728d"
related: []
---

## What happens

This idle exchange holds depositors' ETH and tokens; its operator submits withdrawals they signed with ECDSA, and its owner can still run it. A depositor with real code loses signed withdrawals; direct withdraw sends ETH with 2,300 gas, so the ETH stays unless the new code accepts that.

## Evidence

- [trade](https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code) fills an order only if ECDSA recovers both the maker and the taker; adminWithdraw recovers the user the same way.
- [withdraw](https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code) pays the caller its own balance with no signature, and sends ETH with send, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

trade (lines 517-576, operator only) hashes each order and requires ecrecover of the eth-signed hash to equal the maker (line 567) and the taker (line 574); on mismatch it logs and returns 0. adminWithdraw (line 414) and cancelOrder (lines 805, 809) require the recovered address to equal the user named in the call; allowFuturesContractForUser (line 394) likewise. None asks ERC-1271. Direct alternatives: withdraw (lines 366-376) debits msg.sender and pays it, ETH by msg.sender.send (2,300 gas stipend); userAllowFuturesContract (lines 382-388) is the direct form of the signed futures opt-in. Trading and cancelling have no direct form, but a migrated maker's pending signed orders also stop filling. The operator (owner 0x9544...6381, an account without code, nonce 921 at the block) calls these by msg.sender, not by signature. Block 26,438,999: 3.6256 ETH held; owner's own ETH balance in the exchange is 0; inactivityReleasePeriod 500 is not checked by withdraw (the check is commented out).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271 or a code-size branch: no isValidSignature anywhere in the source; every recovery compares ecrecover to a named user.
- Ruled out: Fixed gas to the precompile: Solidity ecrecover forwards all gas; nothing fails with nobody migrating.
- Ruled out: A stored signer key: the operator acts by msg.sender (onlyAdmin, lines 91-93), never by signature, so no operator key stops counting.
- Ruled out: Signature rechecked later: orders, withdrawals and cancels are checked in the same call that uses them; nobody has acted irrevocably on a pending signature.
- Ruled out: Copies: the dossier counts 3 addresses with this code; this card is about this address only, which alone holds value.
- Ruled out: Signed trades and cancels (trade lines 567, 574; cancelOrder 805, 809) have no direct form: entry by the depositor's own signature, a separate issue filed as its own row (entry-by-own-signature-only), not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
