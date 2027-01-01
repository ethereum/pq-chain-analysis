---
id: exchange-2a0c0dbe-forgeable-trade-signature
format: 2
title: "IDEX v1 sells users' deposits on trade signatures a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "Forged user and admin keys drain deposits; users can withdraw, or the owner can drop the admins and move its account."
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208"
  name: "Exchange"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6b770f1a6bff9151f437f2eab907fff132dd86a5"
value:
  usd: 24297059
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ask depositors to withdraw, remove every admin with setAdmin, then move the owner account to post-quantum keys."
evidence_level: executed
checks:
- {"id": "maker", "source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 164, "has": "!= tradeAddresses[2]) throw;", "says": "a trade needs only the maker's ECDSA signature and the admin as sender", "for": ["what", "evidence-1"]}
- {"id": "taker", "source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 166, "has": "!= tradeAddresses[3]) throw;", "says": "the taker's signature is checked the same way", "for": ["evidence-1", "notes"]}
- {"id": "price", "source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 177, "has": "tokens[tradeAddresses[1]][tradeAddresses[2]] = safeSub(", "says": "the trade takes the maker's balance at the price the order names", "for": ["what", "notes"]}
- {"id": "admin-only", "source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 89, "has": "if (msg.sender != owner && !admins[msg.sender]) throw;", "says": "trades must be sent by the owner or an admin", "for": ["what", "evidence-2", "justification"]}
- {"id": "drop", "source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 85, "has": "admins[admin] = isAdmin;", "says": "the owner can remove an admin", "for": ["justification", "action"]}
- {"id": "exit", "source": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "file": "Exchange.sol", "line": 113, "has": "tokens[token][msg.sender] = safeSub(tokens[token][msg.sender], amount);", "says": "withdraw pays a user from its own balance, with no signature", "for": ["justification", "action", "notes"]}
- {"id": "owner", "call": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "fn": "owner()(address)", "is": "0x6b770f1a6bff9151f437f2eab907fff132dd86a5", "says": "the owner, which can send trades", "for": ["notes", "justification", "action"]}
- {"id": "sender", "call": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "fn": "admins(address)(bool)", "args": ["0xa7a7899d944fe658c4b0a1803bab2f490bd3849e"], "is": true, "says": "the account that sent the last trades is still an admin", "for": ["notes"]}
- {"id": "wait", "call": "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208", "fn": "inactivityReleasePeriod()(uint256)", "is": 240, "says": "a user withdraws after 240 idle blocks", "for": ["notes"]}
- {"id": "eth", "call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208"], "is": 15492688834846810330987, "says": "the exchange holds 15,492 ETH", "for": ["whose", "evidence-3"]}
- {"id": "owner-code", "code": "0x6b770f1a6bff9151f437f2eab907fff132dd86a5", "is": "empty", "says": "the owner has no code", "for": ["notes", "action"]}
- {"id": "admin-code", "code": "0xa7a7899d944fe658c4b0a1803bab2f490bd3849e", "is": "empty", "says": "the admin has no code", "for": ["notes", "action"]}
- id: owner-live
  nonce: '0x6b770f1a6bff9151f437f2eab907fff132dd86a5'
  min: 3
  says: the owner has sent transactions, so its key is live
  for:
  - notes
  - action
- id: admin-live
  nonce: '0xa7a7899d944fe658c4b0a1803bab2f490bd3849e'
  min: 5000000
  says: the admin that sent the last trades has sent millions of transactions
  for:
  - notes
- id: drop-admin-owner
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  fn: setAdmin(address,bool)()
  args:
  - '0xa7a7899d944fe658c4b0a1803bab2f490bd3849e'
  - false
  from: '0x6b770f1a6bff9151f437f2eab907fff132dd86a5'
  is: []
  says: the owner can remove an admin with a direct call
  for:
  - notes
  - justification
  - action
- id: drop-admin-stranger
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  fn: setAdmin(address,bool)()
  args:
  - '0xa7a7899d944fe658c4b0a1803bab2f490bd3849e'
  - false
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: anyone else is refused
  for:
  - notes
- id: set-owner-owner
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  fn: setOwner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x6b770f1a6bff9151f437f2eab907fff132dd86a5'
  is: []
  says: the owner can hand its role to another account, a contract included
  for:
  - notes
  - action
- id: set-owner-stranger
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  fn: setOwner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: anyone else is refused
  for:
  - notes
- id: withdraw-no-signature
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  data: '0xf3fef3a300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x000000000000000000000000000000000000cafe'
  override: &id001
    '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208':
      stateDiff:
        '0xe8622d919b41c34de44b8b198e89d24940107e9b55f7f454ef199b5dba926850': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with a 1 ETH balance planted, an account withdraws it with a plain call and no signature
  for:
  - notes
  - justification
  - action
- id: withdraw-capped
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  data: '0xf3fef3a300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640001'
  from: '0x000000000000000000000000000000000000cafe'
  override: *id001
  reverts: true
  says: it cannot withdraw more than its own balance
  for:
  - notes
- id: admin-lengthens-wait
  call: '0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208'
  data: '0xdd93c74a00000000000000000000000000000000000000000000000000000000000f4240'
  from: '0xa7a7899d944fe658c4b0a1803bab2f490bd3849e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an admin key can stretch the exit wait to 1,000,000 blocks, the contract's maximum
  for:
  - notes
- id: holds-qnt
  call: "0x4a220e6096b25eadb88358cb44068a3248254675"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208"]
  is: "130295855144109500202424"
  says: "the exchange holds 130,296 QNT"
  for: [evidence-3, notes]
- id: sends-qnt
  call: "0x4a220e6096b25eadb88358cb44068a3248254675"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee000000000000000000000000000000000000000000001b975a3adc8a6002fdb8"
  from: "0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the exchange send all of them"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade ecrecovers maker (164) and taker (166), admin-only sender (89), trade price from the order (177); owner and admin read as plain accounts on node; 15,492.69 ETH held; withdraw needs no signature."
  claims: "edb0310992a7515c2ad108abd09b8eeb921166539a6aeaf2020c1df3bdbf9db8"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 12 checks hold; the new owner-code and admin-code read no code at both, and the PQ-19 card on this address is a different issue"
  claims: "7f3cb32dedc71e32a6b7bfc93a82b3c19332abefdb385591f033948367f6d712"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: the live owner removes an admin or hands over its role by direct calls, a stranger is refused; withdraw needs no signature; MEDIUM as no operator is named; value $24,297,059 recomputed."
  claims: "b4c16578437327b1cdba8dcf41373fbf16bb8775db56302bf2d85581e45eec8a"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: QNT 130,296 matches the node; ETH $24.2M and QNT $14.8M are the two largest holdings; my sum of the unpriced tokens at DefiLlama's block-26,738,500 price is $17.19M, the card's 'about $17M'."
  claims: "7453996b3d252fbe632f34eb40f685a9528bcc1f912f185363c2dac6eebdea97"
related:
- exchange-2a0c0dbe-signed-shortcut-lost
---

## What happens

This closed exchange still holds users' deposits. A trade needs an admin as sender and two ECDSA signatures, and takes whatever price the order names. A quantum computer that forges the admin's and a user's keys sells that user's balance for a worthless token.

## Evidence

- [trade](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) checks the maker's and the taker's signatures with ecrecover and nothing else about them.
- [onlyAdmin](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208#code) lets the owner or a listed admin send that trade; these are ordinary accounts.
- The [exchange](https://etherscan.io/address/0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208) holds 130,296 QNT, and 15,492 ETH that its depositors have not withdrawn.

## Reviewer notes

### Mechanism

trade recovers the maker (line 164) and the taker (166). The attacker is the taker, with its own key. The order names a token of the attacker's as payment, so the maker's ETH moves to the attacker's balance (177-178), which withdraw pays out after the idle wait. adminWithdraw is no use to a thief: it pays the user itself.

### Checks

- Executed on a fork of block 26,700,000 with test keys. The owner's account sent a trade that sold a test depositor's 100 ETH for a worthless token, and the attacker withdrew the 100 ETH. The depositor's account ran code by then: its old key still worked. Refused: another key's signature, and a sender that is no admin.
- So a theft needs two forged accounts: one admin or the owner, and each victim. A depositor that moves its account to post-quantum keys stays exposed until it withdraws.
- Fix: withdraw needs no signature, so every depositor can leave after 240 idle blocks. The owner can also end the path: remove the admins, then move its own account. Accounts have to migrate, so MEDIUM.
- exchange-2a0c0dbe-signed-shortcut-lost is about a depositor whose account has code under EIP-8151; this card is about a forged key.
- eth_getCode at block 26,700,000: 7,325 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x6b770f1a6bff9151f437f2eab907fff132dd86a5
- Sourcify for 0x2a0c0dbecc7e4d658f48e01e3fa353f44050c208: verified, name Exchange
- value at block 26,700,000: 15,492.69 ETH + 14 priced tokens = $24,297,059
- `value.usd` leaves out tokens our tool does not price, about $17M in all; the QNT is about $14.8M of it. The prices are DefiLlama's at block 26,738,500, which no check re-runs.

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written; the forged trade executed on a fork.
- 2026-12-26: finder: checks added for facts the notes stated without one.
- 2026-12-27: second reading (#5786): MEDIUM stands; fixer checks added.
- 2026-12-31: the QNT it holds named (#209).
