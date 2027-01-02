---
id: myoft-bf59dbc1-dvn-mint
format: 2
title: "Forged bridge messages mint EDEL without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9a1f4408252d524419c2d8ccb4845e47799c1376"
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
  source: "0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"
  fn: "symbol()(string)"
  is: "EDEL"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"
  fn: "totalSupply()(uint256)"
  is: 13207103294419000000000000
  says: "the supply here is 13,207,103 EDEL"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x000000000000000000000000bf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000bf59dbc154421a7b37f4f2841e11f4ed2a1dee7c0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-58249a2e"
  call: "0x58249a2ec05c1978bf21df1f5ec1847e42455cf4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"]
  is: "0x9a1f4408252d524419c2d8ccb4845e47799c1376"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bf59dbc154421a7b37f4f2841e11f4ed2a1dee7c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x9a1f4408252d524419c2d8ccb4845e47799c1376"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000bf59dbc154421a7b37f4f2841e11f4ed2a1dee7c000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff400000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x9a1f4408252d524419c2d8ccb4845e47799c1376"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x9a1f4408252d524419c2d8ccb4845e47799c1376"
  min: 67
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"
  fn: "owner()(address)"
  is: "0x9a1f4408252d524419c2d8ccb4845e47799c1376"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "home-peer"
  call: "0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x00000000000000000000000088c4c42ed68584ff02f5a00d5d3d985108a3961c"
  says: "the contract on Base that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "the contract on Base locks 57.8 million EDEL and pays all of it out on a genuine message from here"
  for: [what, notes]
- id: "peer-weak"
  call: "0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x00000000000000000000000088c4c42ed68584ff02f5a00d5d3d985108a3961c"
  says: "a sender is set for Robinhood Chain, so its messages are accepted too"
  for: [what, notes]
- id: "library-weak"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the same library decides whether a message from Robinhood Chain counts"
  for: [evidence-2, notes]
- id: "verifiers-weak"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000bf59dbc154421a7b37f4f2841e11f4ed2a1dee7c00000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000058249a2ec05c1978bf21df1f5ec1847e42455cf4000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Robinhood Chain counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "run-setter"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run-setters.txt"
  says: "the run on a fork: that key names a verifier and mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-setter-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/Setters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "run-weak"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt"
  says: "the run on a fork for Robinhood Chain: minted with two test keys, refused with one"
  for: [what, evidence-3, justification, notes]
- id: "run-weak-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/WeakRoutes.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EDEL: three verifiers, three keys; the key 0x9a1f4408 can switch them; the run mints the supply again; Base's contract pays out its locked tokens"
  claims: "62ed314881f31afcdbaac698096f9e1c5441ca5be6c7d3af16b18ecdbff2b115"
- who: "skylenet:T-01a2d4de-20f4-7587-964c-4d45cb859238, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Robinhood Chain's route needs two keys (two verifiers, quorum 1 each); plain-key delegate 0x9a1f4408 switches verifiers; runs mint 1,000,000 EDEL with one key or two test keys and refuse one short."
  claims: "4ecb79afde33384724dd08ea4faf7b8714cdd73f70e73ae3bafcf049b10d768c"
related: []
---

## What happens

This LayerZero bridge mints EDEL when a message from another chain says so. Two forged verifier keys on the route from Robinhood Chain are enough, or one forged key of the account that can switch the verifiers first. Sent home to Base, forged EDEL releases the 57.8 million EDEL locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x9a1f4408252d524419c2d8ccb4845e47799c1376) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Robinhood Chain through once two have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run-setters.txt), that key names a verifier of its own and mints 1,000,000 EDEL. Forging the two verifiers' keys [does the same](https://github.com/ethereum/pq-chain-analysis/blob/c4979507276e7ca1fe2055ccb34519984186cbf8/minter-routes/run.txt); with one of them, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 4 chains. Three of them need three verifiers, three keys; Robinhood Chain (30416) needs two, two keys. Who can change it: 0x9a1f4408, a plain account that has sent 67 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x9a1f4408252d524419c2d8ccb4845e47799c1376
- Sourcify for 0xbf59dbc154421a7b37f4f2841e11f4ed2a1dee7c: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: BNB Chain (run), Robinhood Chain (run-weak) and the setter (run-setter). Not run: Solana, Base, and a pause by the team.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the two keys the weakest route needs.
- Where forged EDEL can go: its home contract on Base locks 57.8 million EDEL and pays out to whoever sends EDEL home. That message is genuine, so no further key is needed (home, read on that chain on 1 January 2027). So a forger takes the originals too, not only new tokens.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).
- 2027-01-02: the weakest open route and the setter's key give the number of keys (#7435).
