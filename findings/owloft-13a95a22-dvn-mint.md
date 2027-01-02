---
id: owloft-13a95a22-dvn-mint
format: 2
title: "Forged bridge messages mint OWL without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x13a95a22cecc185873507813d7deccc51e5e38b6"
  name: "OwlOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x13a95a22cecc185873507813d7deccc51e5e38b6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa770790bf2924c04bec8cccaa0cefaab52fd8569"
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
  source: "0x13a95a22cecc185873507813d7deccc51e5e38b6"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x13a95a22cecc185873507813d7deccc51e5e38b6"
  fn: "symbol()(string)"
  is: "OWL"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x13a95a22cecc185873507813d7deccc51e5e38b6"
  fn: "totalSupply()(uint256)"
  is: 100017315824930000000000000
  says: "the supply here is 100,017,315 OWL"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x13a95a22cecc185873507813d7deccc51e5e38b6"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000000844aa2628441d955cd032e2a839d5b9ab227acc"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x13a95a22cecc185873507813d7deccc51e5e38b6", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000013a95a22cecc185873507813d7deccc51e5e38b60000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x13a95a22cecc185873507813d7deccc51e5e38b6"]
  is: "0xa770790bf2924c04bec8cccaa0cefaab52fd8569"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000013a95a22cecc185873507813d7deccc51e5e38b6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa770790bf2924c04bec8cccaa0cefaab52fd8569"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000013a95a22cecc185873507813d7deccc51e5e38b6000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xa770790bf2924c04bec8cccaa0cefaab52fd8569"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "owner"
  call: "0x13a95a22cecc185873507813d7deccc51e5e38b6"
  fn: "owner()(address)"
  is: "0xa770790bf2924c04bec8cccaa0cefaab52fd8569"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/MintersBelow22.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "peer-weak"
  call: "0x13a95a22cecc185873507813d7deccc51e5e38b6"
  fn: "peers(uint32)(bytes32)"
  args: [30416]
  is: "0x000000000000000000000000a13ba0d1463235ad230728d0a131d43fb3bd133c"
  says: "a sender is set for Robinhood Chain, so its messages are accepted too"
  for: [what, notes]
- id: "library-weak"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x13a95a22cecc185873507813d7deccc51e5e38b6", 30416]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the same library decides whether a message from Robinhood Chain counts"
  for: [evidence-2, notes]
- id: "verifiers-weak"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa900000000000000000000000013a95a22cecc185873507813d7deccc51e5e38b600000000000000000000000000000000000000000000000000000000000076d0"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Robinhood Chain counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification, notes]
- id: "quorum-373a6e5c"
  call: "0x373a6e5c0c4e89e24819f00aa37ea370917aaff4"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate-delay"
  call: "0xa770790bf2924c04bec8cccaa0cefaab52fd8569"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "it is a timelock that waits two days"
  for: [what, evidence-2, notes]
- id: "propose"
  call: "0xa770790bf2924c04bec8cccaa0cefaab52fd8569"
  data: "0x01d5062a0000000000000000000000001a44076050125825900e736c501f859c50fe728c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xfd87752af1dac08db68919a898a1dd913b33ae26"
  is: "0x"
  says: "this Safe can ask it to call the endpoint"
  for: [what, evidence-2, notes]
- id: "propose-other"
  call: "0xa770790bf2924c04bec8cccaa0cefaab52fd8569"
  data: "0x01d5062a0000000000000000000000001a44076050125825900e736c501f859c50fe728c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000002a3000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: "delegate-threshold"
  call: "0xfd87752af1dac08db68919a898a1dd913b33ae26"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that Safe needs two owners"
  for: [what, evidence-2, notes]
- id: "delegate-owners"
  call: "0xfd87752af1dac08db68919a898a1dd913b33ae26"
  fn: "getOwners()(address[])"
  is: ["0xc0bed519a6475a623f60813171a5c4a7af1019a1", "0xa94423f780eb92c654704f48b6e0180c94d75119"]
  says: "the two owners of that Safe"
  for: [what, notes]
- id: "delegate-owner-1"
  code: "0xc0bed519a6475a623f60813171a5c4a7af1019a1"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "delegate-owner-2"
  code: "0xa94423f780eb92c654704f48b6e0180c94d75119"
  is: empty
  says: "this owner is a plain key"
  for: [what, notes]
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt"
  says: "the run on a fork: a call from that timelock names another verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/Min7496.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "run-weak"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt"
  says: "the run on a fork for Robinhood Chain: minted with three test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/README.md"
  says: "the contract on BNB Chain pays out all it locks on a genuine message from here"
  for: [what, notes]
- id: "send-limit"
  call: "0x13a95a22cecc185873507813d7deccc51e5e38b6"
  fn: "rateLimits(uint32)(uint256,uint256,uint256,uint256)"
  args: [30102]
  is: [0, 1793442707, 10000000000000000000000000, 86400]
  says: "at most 10 million OWL leave for BNB Chain in a day"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Seven routes read: Robinhood Chain needs three keys, the rest four. The setter is a two-day timelock whose one proposer is a 2-of-2 Safe; schedule passes from it only. The daily send limit of 10M is read."
  claims: "eabb6023bfaf0ea6c17a7f8cefc33c8c9467849b8a76b5e94093bc3d00e6cc64"
related: []
---

## What happens

This LayerZero bridge mints OWL when a message from another chain says so. Three forged verifier keys on the route from Robinhood Chain are enough, or two of the Safe that can have a timelock switch them, two days later. Sent home to BNB Chain, forged OWL releases up to 10 million OWL a day.

## Evidence

- [Its code](https://etherscan.io/address/0x13a95a22cecc185873507813d7deccc51e5e38b6#code) mints whatever amount a delivered message states.
- [A timelock](https://etherscan.io/address/0xa770790bf2924c04bec8cccaa0cefaab52fd8569) may replace the verifiers two days after a 2-of-2 Safe asks. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Robinhood Chain through once two have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt), a call from that timelock names another verifier, which mints 10,000 OWL. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs: BNB Chain, Avalanche, Polygon, Arbitrum, Optimism and Base: two verifiers, four keys. Robinhood Chain: two verifiers, three keys. Who can change it: 0xa770790b, a timelock that waits two days, sets the verifiers. Its one proposer is the Safe 0xfd87752a (2 of 2).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,663 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xa770790bf2924c04bec8cccaa0cefaab52fd8569
- Sourcify for 0x13a95a22cecc185873507813d7deccc51e5e38b6: verified, name OwlOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: BNB Chain (run), Robinhood Chain (run-weak) and the switch (run-switch: the call is sent as the timelock, its signatures are not forged there). Not run: the other routes, and a pause by the team.
- Where forged OWL can go: its home contract on BNB Chain locks 115,017,315 OWL and pays them to whoever sends OWL home. That message is genuine, so no further key is needed (home). Sending from here is limited to 10 million a day (send-limit).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7496).
