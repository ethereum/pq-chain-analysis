---
id: movetokenv2-3073f7aa-dvn-mint
format: 2
title: "Forged bridge messages mint MOVE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3073f7aaa4db83f95e9fff17424f71d4751a3073"
  name: "MOVETokenV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3073f7aaa4db83f95e9fff17424f71d4751a3073#code
  proxy_of: "0x2e2bc0e2920578e0d46d1f83787b01f1d8094695"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8365aa031806a1ac2b31a5d3b8323020fc85dfec"
value:
  usd: 43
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
  source: "0x2e2bc0e2920578e0d46d1f83787b01f1d8094695"
  file: "lib/devtools/packages/oft-evm-upgradeable/contracts/oft/OFTUpgradeable.sol"
  line: 94
  has: '_mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: self-token
  call: "0x3073f7aaa4db83f95e9fff17424f71d4751a3073"
  fn: "token()(address)"
  is: "0x3073f7aaa4db83f95e9fff17424f71d4751a3073"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x3073f7aaa4db83f95e9fff17424f71d4751a3073"
  fn: "symbol()(string)"
  is: "MOVE"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x3073f7aaa4db83f95e9fff17424f71d4751a3073"
  fn: "totalSupply()(uint256)"
  is: 903556066952884054
  says: "the supply here is 9,035,560,670 MOVE"
  for: [evidence-3, notes]
- id: peer
  call: "0x3073f7aaa4db83f95e9fff17424f71d4751a3073"
  fn: "peers(uint32)(bytes32)"
  args: [30325]
  is: "0x7e4fd97ef92302eea9b10f74be1d96fb1f1511cf7ed28867b0144ca89c6ebc3c"
  says: "a sender is set for Movement, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x3073f7aaa4db83f95e9fff17424f71d4751a3073", 30325]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Movement counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000003073f7aaa4db83f95e9fff17424f71d4751a30730000000000000000000000000000000000000000000000000000000000007675"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000124f800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Movement counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-06559ee3
  call: "0x06559ee34d85a88317bf0bfe307444116c631b67"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x3073f7aaa4db83f95e9fff17424f71d4751a3073"]
  is: "0xd7e22951de7af453aac5400d6e072e3b63beb7e2"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003073f7aaa4db83f95e9fff17424f71d4751a3073000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c20000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000007675000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000124f8000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd7e22951de7af453aac5400d6e072e3b63beb7e2"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000003073f7aaa4db83f95e9fff17424f71d4751a3073000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c20000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000007675000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000124f8000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000300000000000000000000000006559ee34d85a88317bf0bfe307444116c631b67000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: safe
  call: "0xd7e22951de7af453aac5400d6e072e3b63beb7e2"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that account is a Safe that needs three of its owners"
  for: [notes]
- id: safe-owners
  call: "0xd7e22951de7af453aac5400d6e072e3b63beb7e2"
  fn: "getOwners()(address[])"
  is: ["0xfdee343d9fa0d1c6fee0e763e59d628bfb656fa8", "0x82153abfc66883acf303534b34f5e27e0ff0db72", "0x1da2ed7e5828352bf0e188179cd9d0e15f84006b", "0x8bc3c3e914ace9a0e73a3e39a669148435de8bbf", "0x944907f1fb2afa7abea02b929df496d09567c640", "0x9467cdcaafe8502b1e805a7844fac465d08ec5b3", "0x450ba32bf877280403d556a4a40aa03be9349a4d"]
  says: "the Safe's 7 owners"
  for: [notes]
- id: safe-used
  call: "0xd7e22951de7af453aac5400d6e072e3b63beb7e2"
  fn: "nonce()(uint256)"
  is: 59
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
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b8001c3ec9aa1985f6c747e25c28324e4a361ec1", "0x0000000000000000000000003073f7aaa4db83f95e9fff17424f71d4751a3073"]
  from: 21705044
  to: 21705044
  count: 1
  has: "00000000000000000000000000000000000000000000000000000000029020c0"
  says: "all 43.00 USDC came from this account"
  for: [whose, notes]
- id: owner-not-sender
  call: "0x3073f7aaa4db83f95e9fff17424f71d4751a3073"
  fn: "owner()(address)"
  is: "0xd7e22951de7af453aac5400d6e072e3b63beb7e2"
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
  claims: "d2bf9548d3ef620819fa82697cb089be952bfc27ed74473d95ba7bf9812df288"
related: [dvn-06559ee3-dvn-ecdsa-signers, dvn-06559ee3-rotate-signer-before-migrating, dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

MOVE is a LayerZero token: it mints MOVE when a message from Movement says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers five keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x2e2bc0e2920578e0d46d1f83787b01f1d8094695#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Movement through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/83f6da8ffadd21bfc08c0ee763eca80242a4a199/message-minters/minters-run.txt), test keys in the verifiers' place mint 9,035,560,670 MOVE. Before, the supply was 9,035,560,670.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTUpgradeable.sol line 94. On the route run, Movement, that takes three required verifiers, no optional one: 0x06559ee3, 0x38027580, 0x589dedbd. Together they need five keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xd7e22951, a Safe that needs three of seven owners, sets the verifiers. The Safe has sent 59 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 1,115 bytes
- EIP-1967 implementation slot at block 26,738,500: 0x2e2bc0e2920578e0d46d1f83787b01f1d8094695
- EIP-1967 admin slot at block 26,738,500: 0x8365aa031806a1ac2b31a5d3b8323020fc85dfec
- Sourcify for 0x3073f7aaa4db83f95e9fff17424f71d4751a3073: verified, name TransparentUpgradeableProxy
- Sourcify for 0x2e2bc0e2920578e0d46d1f83787b01f1d8094695: verified, name MOVETokenV2
- value at block 26,738,500: 0.00 ETH + 2 priced tokens = $43
- `value.usd` is what the contract itself holds. The run minted 9,035,560,670 MOVE; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- The stablecoins here were sent by accounts that are not the owner, to a token contract that keeps no deposits. So the money is read as theirs (`users`).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found by listing every contract that mints on a message from another chain (#209); judgment, checks and runs written.
- 2026-12-30: whose money it holds shown from the transfers; the sentence on other routes dropped (#6579).
- 2026-12-30: #6579: confirmed by a second reader (not the finder): every fact and check re-read at the block; MEDIUM stands.
