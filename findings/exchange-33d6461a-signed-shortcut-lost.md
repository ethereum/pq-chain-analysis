---
id: exchange-33d6461a-signed-shortcut-lost
format: 2
title: "This exchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-2, justification, what, notes]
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
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "1fa28ef5cd0d33b85f49f9b33dbcd3d61a2b324cab7951cdaa9b2399e82a6f59"
related: []
---

## What happens

Both signatures can be vouched for. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade](https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code) fills an order only if ECDSA recovers both the maker and the taker; adminWithdraw recovers the user the same way.
- [withdraw](https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code) pays the caller its own balance with no signature, and sends ETH with send, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

Both signatures can be vouched for. withdraw pays ETH with send, which forwards 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
