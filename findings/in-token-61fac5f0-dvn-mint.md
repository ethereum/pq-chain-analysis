---
id: in-token-61fac5f0-dvn-mint
format: 2
title: "Forged bridge messages mint IN without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x61fac5f038515572d6f42d4bcb6b581642753d50"
  name: "IN_Token"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x61fac5f038515572d6f42d4bcb6b581642753d50#code
  proxy_of: "0x3fe162dd973df944c43c8b7642e4e433dfe83dbe"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6fa56f0c01ed6898b9447ff0351e0b70c8756717"
value:
  usd: 10
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: mint
  source: "0x3fe162dd973df944c43c8b7642e4e433dfe83dbe"
  file: "@layerzerolabs/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x61fac5f038515572d6f42d4bcb6b581642753d50"
  fn: "token()(address)"
  is: "0x61fac5f038515572d6f42d4bcb6b581642753d50"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x61fac5f038515572d6f42d4bcb6b581642753d50"
  fn: "symbol()(string)"
  is: "IN"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x61fac5f038515572d6f42d4bcb6b581642753d50"
  fn: "totalSupply()(uint256)"
  is: 869252083493522000000000000
  says: "the supply here is 869,252,083 IN"
  for: [evidence-3, notes]
- id: peer
  call: "0x61fac5f038515572d6f42d4bcb6b581642753d50"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x00000000000000000000000061fac5f038515572d6f42d4bcb6b581642753d50"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x61fac5f038515572d6f42d4bcb6b581642753d50", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000061fac5f038515572d6f42d4bcb6b581642753d500000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000000000000000000000000000000000000000000400000000000000000000000015fadad87913c3bb95f8f9f2e2b287e71ba7817d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with two required verifiers and two of four optional ones"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-d56e4eab
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-15fadad8
  call: "0x15fadad87913c3bb95f8f9f2e2b287e71ba7817d"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-3a4636e9
  call: "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x61fac5f038515572d6f42d4bcb6b581642753d50"]
  is: "0x9ebafd1bf4cd0cddcbf049b0927464f72be2ec8d"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000061fac5f038515572d6f42d4bcb6b581642753d50000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000000000000000000000000000000000000000000400000000000000000000000015fadad87913c3bb95f8f9f2e2b287e71ba7817d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x9ebafd1bf4cd0cddcbf049b0927464f72be2ec8d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000061fac5f038515572d6f42d4bcb6b581642753d50000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc000000000000000000000000000000000000000000000000000000000000000400000000000000000000000015fadad87913c3bb95f8f9f2e2b287e71ba7817d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000771d10d0c86e26ea8d3b778ad4d31b30533b9cbf000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0x9ebafd1bf4cd0cddcbf049b0927464f72be2ec8d"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that account is a Safe that needs four of its owners"
  for: [notes]
- id: safe-owners
  call: "0x9ebafd1bf4cd0cddcbf049b0927464f72be2ec8d"
  fn: "getOwners()(address[])"
  is: ["0x5a3f7029f4bf680537ef346c0964924cefc18e49", "0x956f9678a884585c9b3ae4d4888dcbb4b48be9b5", "0x0c2f665cc23662a2375eecc4ec9ff0f6d9f2ca48", "0x47bceff9f98716976d124284f8b1d440dfbacddc", "0xfb98923e1237249233e1df16f35d014e5949b3f2", "0x58986aedaeefaaf4a7bcdc52aaa0e6d4921e9432", "0x1e7e04c037c9d078b938d752682d1650a3857d8d"]
  says: "the Safe's 7 owners"
  for: [notes]
- id: safe-used
  call: "0x9ebafd1bf4cd0cddcbf049b0927464f72be2ec8d"
  fn: "nonce()(uint256)"
  is: 42
  says: "transactions the Safe has sent"
  for: [notes]
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: sent-1
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9d1e08c7793af67e9d92fe308d5697fb81d3e43", "0x00000000000000000000000061fac5f038515572d6f42d4bcb6b581642753d50"]
  from: 23090893
  to: 23090893
  count: 1
  has: "000000000000000000000000000000000000000000000000000000000091eeb6"
  says: "all 9.56 USDT came from this account"
  for: [whose, notes]
- id: owner-not-sender
  call: "0x61fac5f038515572d6f42d4bcb6b581642753d50"
  fn: "owner()(address)"
  is: "0x9ebafd1bf4cd0cddcbf049b0927464f72be2ec8d"
  says: "the token's owner is another account"
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint line, required verifiers and quorums, the delegate that switches them, the pinned fork run, and whose: transfers from non-owner accounts (deposit code for the vault), all re-read"
  claims: "c0a3130ba80b976cc55f43b8bf3291e9d751dba9591071f2c182e635278cadfc"
related: [dvn-15fadad8-dvn-ecdsa-signers, dvn-3a4636e9-dvn-ecdsa-signers, dvn-3a4636e9-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

IN is a LayerZero token: it mints IN when a message from BNB Chain says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x3fe162dd973df944c43c8b7642e4e433dfe83dbe#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 869,252,083 IN. Before, the supply was 869,252,083.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, BNB Chain, that takes two required verifiers and two of four optional ones: 0x589dedbd, 0xd56e4eab, 0x15fadad8, 0x3a4636e9. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0x9ebafd1b, a Safe that needs four of seven owners, sets the verifiers. The Safe has sent 42 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 2,739 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x3fe162dd973df944c43c8b7642e4e433dfe83dbe
- EIP-1967 admin slot at block 26,738,500: 0x6fa56f0c01ed6898b9447ff0351e0b70c8756717
- Sourcify for 0x61fac5f038515572d6f42d4bcb6b581642753d50: verified, name TransparentUpgradeableProxy
- Sourcify for 0x3fe162dd973df944c43c8b7642e4e433dfe83dbe: verified, name IN_Token
- value at block 26,738,500: 0.00 ETH + 1 priced token = $10
- `value.usd` is what the contract itself holds. The run minted 869,252,083 IN; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The stablecoins here were sent by accounts that are not the owner, to a token contract that keeps no deposits. So the money is read as theirs (`users`).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: whose money it holds shown from the transfers; the sentence on other routes dropped (#6579).
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands.
