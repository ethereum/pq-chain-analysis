---
id: oftburnmint-d0c3a7d0-dvn-mint
format: 2
title: "Forged bridge messages mint USDGO without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint unbacked tokens; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162"
  name: "OFTBurnMint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162#code
  proxy_of: "0x0559fff83d7e54325631d9a0dbd0f4fdae7f1bff"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x832eea34290c739cd94648d2f43196ffe7373ac5"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x0559fff83d7e54325631d9a0dbd0f4fdae7f1bff"
  file: "OFTBurnMintExtendedRBACUpgradeable.sol"
  line: 131
  has: "_mint(creditTo, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "inflow"
  call: "0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162"
  fn: "getRateLimitUsages(uint256)(uint256,uint256,uint256,uint256)"
  args: [30168]
  is: [0, 1000000000000, 0, 1000000000000]
  says: "from Solana, up to 1,000,000 USDGO may arrive now; the window is a day"
  for: [what, notes]
- id: "inflow-window"
  call: "0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162"
  fn: "rateLimits(uint256)((uint96,uint96,uint40,uint24,uint96,uint32,uint96,uint32))"
  args: [30168]
  is: [5000000, 0, 1798211351, 7, 1000000000000, 86400, 1000000000000, 86400]
  says: "the inbound limit is 1,000,000 USDGO per 86,400 seconds"
  for: [notes]
- id: "token"
  call: "0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162"
  fn: "token()(address)"
  is: "0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5"
  fn: "symbol()(string)"
  is: "USDGO"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x4cf5920df52f5b1f246e2e38e1786ae1cf03ecf5"
  fn: "totalSupply()(uint256)"
  is: 52403000000
  says: "the supply here is 52,403 USDGO"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162"
  fn: "peers(uint32)(bytes32)"
  args: [30168]
  is: "0x28c6dfac1d4cf1ac4a2ee6ac885e3f1f5e880000ee1cfc51018cab6a7fd019db"
  says: "a sender is set for Solana, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162", 30168]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Solana counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000d0c3a7d0d90adffddf97ed25d0e430e9b2e0b16200000000000000000000000000000000000000000000000000000000000075d8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000231a5c32e8792c327f4ecdc15aa3b6e82bc7f105000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Solana counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-231a5c32"
  call: "0x231a5c32e8792c327f4ecdc15aa3b6e82bc7f105"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162"]
  is: "0xd93826bb299765c87d13aeba2a7e5d9b27a03956"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d0c3a7d0d90adffddf97ed25d0e430e9b2e0b162000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000231a5c32e8792c327f4ecdc15aa3b6e82bc7f105000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd93826bb299765c87d13aeba2a7e5d9b27a03956"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000d0c3a7d0d90adffddf97ed25d0e430e9b2e0b162000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075d80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000231a5c32e8792c327f4ecdc15aa3b6e82bc7f105000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xd93826bb299765c87d13aeba2a7e5d9b27a03956"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0xd93826bb299765c87d13aeba2a7e5d9b27a03956"
  min: 24
  says: "transactions it has sent"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/MintersBelow6.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "limit-run"
  call: "0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000075d828c6dfac1d4cf1ac4a2ee6ac885e3f1f5e880000ee1cfc51018cab6a7fd019db00000000000000000000000000000000000000000000000000000000000f4240010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000c73790010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000c7379001000000e8d4a510000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  is: "0x"
  says: "a delivered message for 1,000,000 USDGO is accepted"
  for: [what, notes]
- id: "limit-over"
  call: "0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000075d828c6dfac1d4cf1ac4a2ee6ac885e3f1f5e880000ee1cfc51018cab6a7fd019db00000000000000000000000000000000000000000000000000000000000f4240010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000c73790010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000c7379001000000e8d4a510010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts: true
  says: "one unit more is refused"
  for: [what, notes]
- id: "admin-owner"
  call: "0x832eea34290c739cd94648d2f43196ffe7373ac5"
  fn: "owner()(address)"
  is: "0xd93826bb299765c87d13aeba2a7e5d9b27a03956"
  says: "the same plain key owns the proxy admin, so it can replace the code"
  for: [notes]
- id: "role-admin"
  call: "0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162"
  fn: "defaultAdmin()(address)"
  is: "0xd93826bb299765c87d13aeba2a7e5d9b27a03956"
  says: "the same plain key is the admin of every role, limits included"
  for: [notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/0f97c1a694d1c476e2b061293037118b04113f88/minter-homes-3/README.md"
  says: "the limits run to the edge, and what the other ends hold"
  for: [notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every re-runnable check holds at the block: two verifiers of three keys in all, 1,000,000 USDGO accepted and one unit more refused, and the one key that can switch the verifiers"
  claims: "16d715556c6d463b178297e31eb6df86e4d5d9513445fa562791a6a14b6366b7"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the plain key 0xd93826bb as the one switch key; switch passes from it and reverts from another; two verifiers give three keys; the one-key run mints."
  claims: "1d25d1d7b87ad109c2fee6e40ac2dbd88c8f1fc58420f2411d7466b7df9f7d04"
related: []
---

## What happens

This LayerZero bridge mints USDGO on messages from Solana. One counts once two verifiers sign it with ECDSA keys. With three keys, or just the plain key 0xd93826bb, which can first switch the verifiers, a quantum attacker mints up to 1,000,000 USDGO a day, the route's limit.

## Evidence

- [Its code](https://etherscan.io/address/0x0559fff83d7e54325631d9a0dbd0f4fdae7f1bff#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Solana through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/run-1.txt), test keys in the verifiers' place mint 52,403 USDGO, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and, in its own `_credit`, applies the route's inbound limit (line 122) before it mints at OFTBurnMintExtendedRBACUpgradeable.sol line 131. The limit from Solana is 1,000,000 USDGO a day, none of it used; the run minted 52,403. The same `_credit` may send a receiver who is not allowlisted to an escrow; the run's stranger was paid directly.

Peers are set for 2 chains; the run uses Solana. Who can change it: 0xd93826bb, a plain account that has sent 24 transactions, sets the verifiers.

- Where forged USDGO can go: nowhere that pays out something else, by the contracts. On Solana and Morph the other ends mint too, and hold none locked (home). What the issuer redeems off chain was not read.
- A shorter way in: 0xd93826bb's own key can name other verifiers (switch), lift the limits (role-admin) and replace the code (admin-owner). It is ECDSA too, and one key is fewer than the three the verifiers need.
- The route from Morph has its own limit of 1,000,000 a day; its verifiers were not read.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 834 bytes
- EIP-1967 implementation slot at block 26,740,000: 0x0559fff83d7e54325631d9a0dbd0f4fdae7f1bff
- EIP-1967 admin slot at block 26,740,000: 0x832eea34290c739cd94648d2f43196ffe7373ac5
- Etherscan for 0xd0c3a7d0d90adffddf97ed25d0e430e9b2e0b162: verified, name TransparentUpgradeableProxy
- Sourcify for 0x0559fff83d7e54325631d9a0dbd0f4fdae7f1bff: verified, name OFTBurnMint
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0xd93826bb can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: the limit run to the edge, the admin key's powers and where the token goes added; "at will" removed from the justification; confirmed for #7399.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
