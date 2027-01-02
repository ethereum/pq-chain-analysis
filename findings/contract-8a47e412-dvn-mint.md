---
id: contract-8a47e412-dvn-mint
format: 2
title: "Forged bridge messages mint WNIBI without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x8a47e412a865198b9d5f10ff2e54f788f1696195"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8a47e412a865198b9d5f10ff2e54f788f1696195#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x29e2021753b0c79621347cb0e89106d662f2c9a2"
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
  source: "0x8a47e412a865198b9d5f10ff2e54f788f1696195"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x8a47e412a865198b9d5f10ff2e54f788f1696195"
  fn: "symbol()(string)"
  is: "WNIBI"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x8a47e412a865198b9d5f10ff2e54f788f1696195"
  fn: "totalSupply()(uint256)"
  is: 13512805973000000000000
  says: "the supply here is 13,512 WNIBI"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x8a47e412a865198b9d5f10ff2e54f788f1696195"
  fn: "peers(uint32)(bytes32)"
  args: [30109]
  is: "0x00000000000000000000000002f6fd682027a148d73777034cb85d14f231a678"
  says: "a sender is set for Polygon, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x8a47e412a865198b9d5f10ff2e54f788f1696195", 30109]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Polygon counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000008a47e412a865198b9d5f10ff2e54f788f1696195000000000000000000000000000000000000000000000000000000000000759d"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d180000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Polygon counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-8fafae7d"
  call: "0x8fafae7dd957044088b3d0f67359c327c6200d18"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x8a47e412a865198b9d5f10ff2e54f788f1696195"]
  is: "0xfc73d5808061164415cf72bbf53014373dd7f63b"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000008a47e412a865198b9d5f10ff2e54f788f1696195000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d180000000000000000000000000000000000000000000000000000000000000000"
  from: "0xfc73d5808061164415cf72bbf53014373dd7f63b"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000008a47e412a865198b9d5f10ff2e54f788f1696195000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d180000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xfc73d5808061164415cf72bbf53014373dd7f63b"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0xfc73d5808061164415cf72bbf53014373dd7f63b"
  min: 74
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x8a47e412a865198b9d5f10ff2e54f788f1696195"
  fn: "owner()(address)"
  is: "0x29e2021753b0c79621347cb0e89106d662f2c9a2"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/MintersBelow11.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/run.txt"
  says: "the run on a fork: that key names another verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/Five7467.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Four routes, each two verifiers and four keys; the plain-key delegate switches them, run on a fork. Nibiru locks 384,219 but the executor refuses that chain, as the notes say. Code is a Similar Match only."
  claims: "ad256b5839473d4744eb617bb84c0446cc59e146923a03108fc53240251af6b9"
related: []
---

## What happens

This LayerZero bridge mints WNIBI when a message from another chain says so. Four forged verifier keys are enough, or one forged key of the account that can switch the verifiers first. Either way a quantum attacker mints WNIBI at will.

## Evidence

- [Its code](https://etherscan.io/address/0x8a47e412a865198b9d5f10ff2e54f788f1696195#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0xfc73d5808061164415cf72bbf53014373dd7f63b) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Polygon through once two have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/004b1509885b0ac2f554e4b592664112aee0fe7e/minter-routes-7467-beea/run.txt), that key names another verifier, which mints 10,000 WNIBI. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/e6cc4e433187f57ef110286a170759a5d92ba992/message-minters-below-13/run-1.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs: Polygon, Arbitrum, Base and Nibiru: two verifiers, four keys. Who can change it: 0xfc73d580, a plain account that has sent 74 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,493 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x29e2021753b0c79621347cb0e89106d662f2c9a2
- Sourcify and Etherscan (a Similar Match only) for 0x8a47e412a865198b9d5f10ff2e54f788f1696195: not verified; Etherscan shows only a Similar Match of 0xe78647cce7770a0dc4dd716bdbbb9e4d6e0e80ad, a lead
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: Polygon (run) and the switch (run-switch). Not run: the other routes, and a pause by the team.
- Where forged WNIBI can go: the contract on Nibiru locks 384,219 WNIBI, but at the block LayerZero's executor refused to carry a message there (Executor_EidNotSupported), so they can't be sent home unless the verifiers' setter names another executor.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7428).
