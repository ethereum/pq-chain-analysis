---
id: exchange-33d6461a-entry-by-own-signature-only
format: 2
title: "This exchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, evidence-2, justification, what, notes]
- id: team
  source: '0x33d6461a9dba4c234fc01bc4a2df59bf26720e66'
  file: Exchange.sol
  line: 19
  has: // The DMEX base Contract
  says: the verified source names the contract DMEX's
  for:
  - project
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "a6bc96264ccf19338e69ca58f4db19d9b86d744b0b44205b8a94cac94ebd6fe4"
related: []
---

## What happens

Both signatures can be vouched for. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade](https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code) settles a pair only if ECDSA recovers both the maker and the taker; cancelOrder needs the owner's ECDSA signature.
- [withdraw](https://etherscan.io/address/0x33d6461a9dba4c234fc01bc4a2df59bf26720e66#code) pays the caller its own balance with no signature, and sends ETH with send, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

Both signatures can be vouched for. withdraw pays ETH with send, which forwards 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
