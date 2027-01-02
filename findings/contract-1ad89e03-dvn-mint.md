---
id: contract-1ad89e03-dvn-mint
format: 2
title: "Forged bridge messages mint SVBTC without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x1ad89e03f01880d16d63c33b3abb0e9fd680262b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1ad89e03f01880d16d63c33b3abb0e9fd680262b#code
  proxy_of:
  copies: 2
  family: '0x72ce0b803d74360ef94e7aff6a409a5c84178e898f2b3f6a331f2474cc5225a7'
  upgradeable: "no"
  admin: "0xb0ab6771f0d6f9fd6c15323ac4f1a392941b47ce"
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
- id: self-token
  call: "0x1ad89e03f01880d16d63c33b3abb0e9fd680262b"
  fn: "token()(address)"
  is: "0x1ad89e03f01880d16d63c33b3abb0e9fd680262b"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: symbol
  call: "0x1ad89e03f01880d16d63c33b3abb0e9fd680262b"
  fn: "symbol()(string)"
  is: "SVBTC"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x1ad89e03f01880d16d63c33b3abb0e9fd680262b"
  fn: "totalSupply()(uint256)"
  is: 881769324
  says: "the supply here is 8.81 SVBTC"
  for: [evidence-3, notes]
- id: peer
  call: "0x1ad89e03f01880d16d63c33b3abb0e9fd680262b"
  fn: "peers(uint32)(bytes32)"
  args: [30378]
  is: "0x72361beeb4e31aa7ac81680a85e947b5fef7ca0fe988658dbec9edf487e30092"
  says: "a sender is set for Sui, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x1ad89e03f01880d16d63c33b3abb0e9fd680262b", 30378]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Sui counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001ad89e03f01880d16d63c33b3abb0e9fd680262b00000000000000000000000000000000000000000000000000000000000076aa"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d80000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Sui counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-a59ba433
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-c9ca319f
  call: "0xc9ca319f6da263910fd9b037ec3d817a814ef3d8"
  fn: "quorum()(uint64)"
  is: 3
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x1ad89e03f01880d16d63c33b3abb0e9fd680262b"]
  is: "0xb0ab6771f0d6f9fd6c15323ac4f1a392941b47ce"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001ad89e03f01880d16d63c33b3abb0e9fd680262b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076aa00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d80000000000000000000000000000000000000000000000000000000000000000"
  from: "0xb0ab6771f0d6f9fd6c15323ac4f1a392941b47ce"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001ad89e03f01880d16d63c33b3abb0e9fd680262b000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076aa00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d80000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-threshold
  call: "0xb0ab6771f0d6f9fd6c15323ac4f1a392941b47ce"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "that account is a Safe that needs this many signatures"
  for: [notes]
- id: delegate-owners
  call: "0xb0ab6771f0d6f9fd6c15323ac4f1a392941b47ce"
  fn: "getOwners()(address[])"
  is: ["0xeda3099c9dee0837669d37dad0c009f21f594c5c", "0xe7c8f94ec3e83144a97ddbd8a67aab8bf1c0e15d", "0x28e9153b45d0fa3b463e1578b6d0d39e4d55d5ff"]
  says: "the Safe's owners"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes, evidence-1]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Peer, library and the three-verifier config re-ran ok (six keys by quorum); the delegate Safe (2 of 3, owners listed) can switch verifiers, others refused. MEDIUM fits; the mint rests on the run."
  claims: "e92bd7739e3d3a631474f6c79851923d40bba76ae5538f7e158d1b4812a93ef2"
related: [dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating, dvn-c9ca319f-dvn-ecdsa-signers, dvn-c9ca319f-rotate-signer-before-migrating]
---

## What happens

SVBTC is a LayerZero token: it mints SVBTC when a message from Sui says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys can double the supply with one message, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x1ad89e03f01880d16d63c33b3abb0e9fd680262b#code) has no verified source; the simulation below shows it mints the amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Sui through once three verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/9652ecba992326fdaebdd0057aba3b2fcfbfdb18/message-minters-below/run-3.txt), test keys in the verifiers' place mint 8.81 SVBTC. Before, the supply was 8.81.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints in its credit function (no source line is cited here; the run shows the mint). On the route run, Sui, that takes three required verifiers, no optional one: 0x589dedbd, 0xa59ba433, 0xc9ca319f. Together they need six keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xb0ab6771, a Safe that needs 2 of its 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 16,772 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xb0ab6771f0d6f9fd6c15323ac4f1a392941b47ce
- Sourcify and Routescan for 0x1ad89e03f01880d16d63c33b3abb0e9fd680262b: not verified
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 8.81 SVBTC; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
