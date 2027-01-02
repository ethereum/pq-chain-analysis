---
id: blastupoft-901a0209-dvn-mint
format: 2
title: "Forged bridge messages mint BLASTUP without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x901a020915bc3577d85d29f68024b4c5e240b8cd"
  name: "BlastUPOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x901a020915bc3577d85d29f68024b4c5e240b8cd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1b5de808246f4eb02bc9b9b0f12d3c869d42919c"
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
  source: "0x901a020915bc3577d85d29f68024b4c5e240b8cd"
  file: "node_modules/@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x901a020915bc3577d85d29f68024b4c5e240b8cd"
  fn: "symbol()(string)"
  is: "BLASTUP"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x901a020915bc3577d85d29f68024b4c5e240b8cd"
  fn: "totalSupply()(uint256)"
  is: 32637878248820000000000000
  says: "the supply here is 32,637,878 BLASTUP"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x901a020915bc3577d85d29f68024b4c5e240b8cd"
  fn: "peers(uint32)(bytes32)"
  args: [30243]
  is: "0x000000000000000000000000082f716bece8cc6174e8bc82f65adaf1d8f122f0"
  says: "a sender is set for Blast, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x901a020915bc3577d85d29f68024b4c5e240b8cd", 30243]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Blast counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000901a020915bc3577d85d29f68024b4c5e240b8cd0000000000000000000000000000000000000000000000000000000000007623"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Blast counts with one required verifier, no optional one"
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
  args: ["0x901a020915bc3577d85d29f68024b4c5e240b8cd"]
  is: "0x0141a079703d3c4b8f89a0268c1e4901492f14c2"
  says: "this account may change the verifiers"
  for: [what, evidence-2, justification, action, notes]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000901a020915bc3577d85d29f68024b4c5e240b8cd000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076230000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0141a079703d3c4b8f89a0268c1e4901492f14c2"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000901a020915bc3577d85d29f68024b4c5e240b8cd000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076230000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x0141a079703d3c4b8f89a0268c1e4901492f14c2"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "that account is a key with an EIP-7702 delegation"
  for: [what, evidence-2, notes]
- id: "delegate-sent"
  nonce: "0x0141a079703d3c4b8f89a0268c1e4901492f14c2"
  min: 108
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x901a020915bc3577d85d29f68024b4c5e240b8cd"
  fn: "owner()(address)"
  is: "0x1b5de808246f4eb02bc9b9b0f12d3c869d42919c"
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
- id: "run-switch"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt"
  says: "the run on a fork: that key names another verifier, which mints; a stranger may not"
  for: [what, evidence-3, justification, notes]
- id: "run-switch-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/Min7496.t.sol"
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
  note: "tools/verify_card.py, another model, from --prepare: One route (Blast): one verifier, two keys; the delegate is a 7702 account whose key switches it, run on a fork. Blast locks 39.4M, but the executor refuses that chain at the block, and the notes say so."
  claims: "7ea71ee8bc6c4c59dad39f3c03909d36d1f1eb6e633c0734224b6315989d21ac"
related: []
---

## What happens

This LayerZero bridge mints BLASTUP when a message from Blast says so. Two forged verifier keys are enough, or one forged key of the account that can switch the verifiers first. Either way a quantum attacker mints BLASTUP at will.

## Evidence

- [Its code](https://etherscan.io/address/0x901a020915bc3577d85d29f68024b4c5e240b8cd#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x0141a079703d3c4b8f89a0268c1e4901492f14c2) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Blast through once one has signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/126e8524541c0181464b75871d6a8e07a419fcb7/minter-routes-7496/run.txt), that key names another verifier, which mints 10,000 BLASTUP. Test keys in the verifiers' place [mint too](https://github.com/ethereum/pq-chain-analysis/blob/963f04ce006a3995fa8ced7d0811f05012ddec5b/message-minters-below-22/run-1.txt); one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs: Blast: one verifier, two keys. Who can change it: 0x0141a079, a key with an EIP-7702 delegation that has sent 108 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,525 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x1b5de808246f4eb02bc9b9b0f12d3c869d42919c
- Sourcify for 0x901a020915bc3577d85d29f68024b4c5e240b8cd: verified, name BlastUPOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Runs: Blast (run) and the switch (run-switch). Not run: a pause by the team.
- Where forged BLASTUP can go: the contract on Blast locks 39,434,553 BLASTUP, but at the block LayerZero's executor refused to carry a message there (Executor_EidNotSupported), so they can't be sent home unless the verifiers' setter names another executor.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, the weakest route and where forged tokens can go (#7496).
