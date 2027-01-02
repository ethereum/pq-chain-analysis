---
id: kimoft-285c48f6-dvn-mint
format: 2
title: "Forged bridge messages mint KIM without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x285c48f6beb6b7476bc05b2b8cf3fab93578e466"
  name: "KimOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x285c48f6beb6b7476bc05b2b8cf3fab93578e466#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6f1130e4b96c681e2721667ddffca99dd6824a2d"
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
  source: "0x285c48f6beb6b7476bc05b2b8cf3fab93578e466"
  file: "node_modules/@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x285c48f6beb6b7476bc05b2b8cf3fab93578e466"
  fn: "symbol()(string)"
  is: "KIM"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x285c48f6beb6b7476bc05b2b8cf3fab93578e466"
  fn: "totalSupply()(uint256)"
  is: 2050000000000000000
  says: "the supply here is 2.05 KIM"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x285c48f6beb6b7476bc05b2b8cf3fab93578e466"
  fn: "peers(uint32)(bytes32)"
  args: [30111]
  is: "0x0000000000000000000000005d1942345d63562fd38d17c28dcd22e7b3e9cfb4"
  says: "a sender is set for Optimism, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x285c48f6beb6b7476bc05b2b8cf3fab93578e466", 30111]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Optimism counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000285c48f6beb6b7476bc05b2b8cf3fab93578e466000000000000000000000000000000000000000000000000000000000000759f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Optimism counts with one required verifier, no optional one"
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
  args: ["0x285c48f6beb6b7476bc05b2b8cf3fab93578e466"]
  is: "0x6f1130e4b96c681e2721667ddffca99dd6824a2d"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000285c48f6beb6b7476bc05b2b8cf3fab93578e466000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x6f1130e4b96c681e2721667ddffca99dd6824a2d"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000285c48f6beb6b7476bc05b2b8cf3fab93578e466000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759f0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x6f1130e4b96c681e2721667ddffca99dd6824a2d"
  is: "empty"
  says: "that account is a plain key"
  for: [notes]
- id: "delegate-sent"
  nonce: "0x6f1130e4b96c681e2721667ddffca99dd6824a2d"
  min: 646
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x285c48f6beb6b7476bc05b2b8cf3fab93578e466"
  fn: "owner()(address)"
  is: "0x6f1130e4b96c681e2721667ddffca99dd6824a2d"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5ab00c84fa2fd9b679d534faee9aff5a1c66af97/message-minters-below-36/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/5ab00c84fa2fd9b679d534faee9aff5a1c66af97/message-minters-below-36/MintersBelow36.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract is the LayerZero bridge of KIM: it mints KIM when a message from Optimism says so. The message counts once one verifier has signed it with two ECDSA keys. A quantum attacker who recovers two keys mints KIM at will.

## Evidence

- [Its code](https://etherscan.io/address/0x285c48f6beb6b7476bc05b2b8cf3fab93578e466#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Optimism through once one verifier has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/5ab00c84fa2fd9b679d534faee9aff5a1c66af97/message-minters-below-36/run-1.txt), test keys in the verifiers' place mint 2.05 KIM, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 4 chains; the run uses Optimism. Who can change it: 0x6f1130e4, a plain account that has sent 646 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,491 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x6f1130e4b96c681e2721667ddffca99dd6824a2d
- Sourcify for 0x285c48f6beb6b7476bc05b2b8cf3fab93578e466: verified, name KimOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
