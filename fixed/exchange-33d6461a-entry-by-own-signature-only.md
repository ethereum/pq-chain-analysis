---
id: exchange-33d6461a-entry-by-own-signature-only
format: 2
title: Exchange depositors on real code can no longer trade or cancel orders
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor moves to real code; it then cannot trade, and its ETH leaves only by a
  2,300-gas send.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  name: Exchange
  project: dmex
  code: verified
  code_url: https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 6543
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Tell depositors to withdraw their ETH before moving their accounts to real code, unless that code accepts
  a 2,300-gas send.
evidence_level: source
checks:
- id: trade-maker
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 567
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker)
  says: trade requires ECDSA to recover the maker named in the call
  for:
  - evidence-1
  - justification
  - what
- id: trade-taker
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 574
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker)
  says: trade requires ECDSA to recover the taker named in the call
  for:
  - evidence-1
  - justification
  - what
- id: trade-admin
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 522
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: only the owner or an admin submits trades
  for:
  - what
- id: cancel-admin
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 799
  has: ) onlyAdmin {
  says: only the owner or an admin submits cancels
  for:
  - what
- id: cancel-order
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 805
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", orderHash), v[0], rs[0], rs[1]) == cancelAddresses[2]);
  says: cancelOrder requires ECDSA to recover the order's user
  for:
  - evidence-1
  - what
- id: cancel-user
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 809
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", cancelHash), v[1], rs[2], rs[3]) == cancelAddresses[3]);
  says: cancelOrder requires ECDSA to recover the user who cancels
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: deposit
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 327
  has: addBalance(address(0), msg.sender, msg.value);
  says: deposited ETH is credited to the depositor's own balance
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  is: '3625592963000000000'
  says: the exchange holds 3.6256 ETH at the block
  for:
  - whose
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
- id: team
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 19
  has: // The DMEX base Contract
  says: the verified source names the contract DMEX's
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33d6461a-e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-21), impact funds-locked. On the DMEX exchange, trade
    (lines 567, 574) needs the maker''s and taker''s ECDSA signatures and cancelOrder (805, 809) the order owner''s,
    with no direct form and no ERC-1271 path, so a depositor with real code can no longer trade or cancel; its ETH
    leaves only by withdraw''s 2,300-gas send. The signed-withdrawal issue is the separate card exchange-33d6461a-signed-shortcut-lost.
    Project dmex rests on source line 19. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade needs ECDSA of maker and taker (Exchange.sol:567,574) and cancelOrder the owner's (805,809), all onlyAdmin, no 1271; withdraw (366-379) is direct with send"
  claims: "cb765b4f1b1c2a97b5c0b52c6ccb316787d10229807172626927b4bf2c949375"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the depositor sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send; the operator who submits a signed order calls the depositor's wallet first, whose code vouches for the signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the depositor sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "cb765b4f1b1c2a97b5c0b52c6ccb316787d10229807172626927b4bf2c949375"
related: []
---

## What happens

The operator settles a trade here only if both the maker and the taker signed their orders with ECDSA, and cancels an order only with its owner's signature. A depositor whose account takes real code can no longer trade or cancel; it can still withdraw, but ETH by a 2,300-gas send.

## Evidence

- [trade](https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code) settles a pair only if ECDSA recovers both the maker and the taker; cancelOrder needs the owner's ECDSA signature.
- [withdraw](https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code) pays the caller its own balance with no signature, and sends ETH with send, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

trade (from line 517) is onlyAdmin (line 522; onlyAdmin, lines 91-93, admits the owner or an admin). It hashes the maker and taker orders and returns 0 with LogError unless ecrecover of each eth-signed hash equals the maker (line 567) and the taker (line 574); batchOrderTrade (lines 750-765) only loops over trade. cancelOrder (from line 768, onlyAdmin line 799) requires ecrecover of the order hash to equal the order user (line 805) and of the cancel hash to equal the cancelling user (line 809), and the two to be the same (line 812). No function places, fills or cancels an order by the user's own call, and the code has no ERC-1271 selector. A depositor whose account takes real code (an EIP-7702 delegation still recovers) can be neither maker nor taker, and its earlier signed orders stop filling. Deposits credit msg.sender (line 327); withdraw (lines 366-379) needs no signature, debits the caller and pays ETH with msg.sender.send (line 375, 2,300-gas stipend) and tokens with transfer. The owner 0x9544...6381 is an account without code, nonce 921 at the block. The exchange holds 3.6256 ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct form of trading or cancelling: trade, batchOrderTrade and cancelOrder are onlyAdmin and all compare ecrecover to the user named in the call (lines 567, 574, 805, 809); no other function moves balances between users except the futures contract hooks.
- Ruled out: the futures contract 0x0c74f22130c985fa02e7105d6095fb782e9eb08c (fistFuturesContract, enabled at the block) can set balances and reserves through onlyFuturesContract hooks (lines 262-297); that is futures trading in another contract with its own code, not a spot trade here, and it is not read for this card.
- Ruled out: ERC-1271 or a code-size branch: selector 1626ba7e is absent from the code and the source has no isValidSignature.
- Ruled out: a fixed gas amount: Solidity 0.4 ecrecover forwards the remaining gas; nothing here fails with nobody migrating.
- Ruled out: a signature rechecked later (PQ-15): orders and cancels are checked in the same call that uses them.
- Ruled out: signed withdrawals (adminWithdraw, line 414) and the futures opt-in (line 394, direct form userAllowFuturesContract): withdrawals are the separate card exchange-33d6461a-signed-shortcut-lost and are not repeated here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
