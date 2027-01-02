---
id: pumptokenoft-adc9c900-dvn-mint
format: 2
title: "Forged bridge messages mint pumpBTC.bera without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8"
  name: "PumpTokenOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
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
  source: "0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8"
  fn: "symbol()(string)"
  is: "pumpBTC.bera"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8"
  fn: "totalSupply()(uint256)"
  is: 19883947545
  says: "the supply here is 198 pumpBTC.bera"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8"
  fn: "peers(uint32)(bytes32)"
  args: [30362]
  is: "0x0000000000000000000000001fcca65fb6ae3b2758b9b2b394cb227eae404e1e"
  says: "a sender is set for Bera, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8", 30362]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Bera counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000adc9c900b05f39f48bb6f402a1bae60929f4f9a8000000000000000000000000000000000000000000000000000000000000769a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Bera counts with one required verifier, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8"]
  is: "0xee8b9e072212f51b1a0c105e83b86bdc104f36b2"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000adc9c900b05f39f48bb6f402a1bae60929f4f9a8000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xee8b9e072212f51b1a0c105e83b86bdc104f36b2"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000adc9c900b05f39f48bb6f402a1bae60929f4f9a8000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000769a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xee8b9e072212f51b1a0c105e83b86bdc104f36b2"
  is: "empty"
  says: "that account is a plain key"
  for: [notes, what, evidence-2]
- id: "delegate-sent"
  nonce: "0xee8b9e072212f51b1a0c105e83b86bdc104f36b2"
  min: 342
  says: "transactions it has sent"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8"
  fn: "owner()(address)"
  is: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/MintersBelow31.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "routes"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/routes.txt"
  says: "every chain with a peer at the block, the verifiers each route needs and the fewest of their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/rt.py"
  says: "the script that read them"
  for: [notes]
- id: "home"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/README.md"
  says: "the other end of every open route that could be read mints and burns; none locks pumpBTC.bera"
  for: [notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/peers.txt"
  says: "what the other chains answered"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bera route needs one DVN of quorum 2 (2 keys); delegate 0xee8b9e07 is a plain key (nonce 342), switch passes from it and is refused elsewhere; run mints 198 pumpBTC.bera"
  claims: "980b38780398949cc2c05e4a8e40369b046309945411ea91fdd1ac8f5e435ce9"
related: []
---

## What happens

This LayerZero bridge mints pumpBTC.bera when a message from Bera says so. Two forged verifier keys are enough, or one forged key of the delegate, a plain key that can switch the verifiers first. Either way a quantum attacker mints pumpBTC.bera at will.

## Evidence

- [Its code](https://etherscan.io/address/0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0xee8b9e072212f51b1a0c105e83b86bdc104f36b2) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Bera through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 198 pumpBTC.bera, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): Bera: two keys. Who can change it: 0xee8b9e07, a plain key that has sent 342 transactions, sets the verifiers (switch; refused from another account); the owner 0x77a0545d, a Safe that needs 2 of its 3 owners, can name another delegate.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 22,389 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777
- Sourcify for 0xadc9c900b05f39f48bb6f402a1bae60929f4f9a8: verified, name PumpTokenOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes).
- Fewest keys: 2, through Bera; the switch: one key, fewer than any route needs.
- Runs: Bera (run). Not run: a pause by the team.
- The other end of every open route that could be read is the token itself or a contract that mints and burns; none locks pumpBTC.bera (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7552): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194).
