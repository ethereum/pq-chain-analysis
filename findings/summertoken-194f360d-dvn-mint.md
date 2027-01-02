---
id: summertoken-194f360d-dvn-mint
format: 2
title: "Forged bridge messages mint SUMR without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x194f360d130f2393a5e9f3117a6a1b78abea1624"
  name: "SummerToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x194f360d130f2393a5e9f3117a6a1b78abea1624#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x447bf9d1485abdc4c1778025dfdfbe8b894c3796"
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
  source: "0x194f360d130f2393a5e9f3117a6a1b78abea1624"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x194f360d130f2393a5e9f3117a6a1b78abea1624"
  fn: "symbol()(string)"
  is: "SUMR"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x194f360d130f2393a5e9f3117a6a1b78abea1624"
  fn: "totalSupply()(uint256)"
  is: 11775046257338778559436590
  says: "the supply here is 11,775,046 SUMR"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x194f360d130f2393a5e9f3117a6a1b78abea1624"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000194f360d130f2393a5e9f3117a6a1b78abea1624"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x194f360d130f2393a5e9f3117a6a1b78abea1624", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000194f360d130f2393a5e9f3117a6a1b78abea1624000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a4fe5a5b"
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x194f360d130f2393a5e9f3117a6a1b78abea1624"]
  is: "0x447bf9d1485abdc4c1778025dfdfbe8b894c3796"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000194f360d130f2393a5e9f3117a6a1b78abea1624000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x447bf9d1485abdc4c1778025dfdfbe8b894c3796"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000194f360d130f2393a5e9f3117a6a1b78abea1624000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x447bf9d1485abdc4c1778025dfdfbe8b894c3796"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "owner"
  call: "0x194f360d130f2393a5e9f3117a6a1b78abea1624"
  fn: "owner()(address)"
  is: "0x447bf9d1485abdc4c1778025dfdfbe8b894c3796"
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
  says: "the other end of every open route that could be read mints and burns; none locks SUMR"
  for: [notes]
- id: "home-data"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/peers.txt"
  says: "what the other chains answered"
  for: [notes]
- id: "library-sonic"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x194f360d130f2393a5e9f3117a6a1b78abea1624", 30332]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Sonic counts, LayerZero's default"
  for: [evidence-2, notes]
- id: "peer-sonic"
  call: "0x194f360d130f2393a5e9f3117a6a1b78abea1624"
  fn: "peers(uint32)(bytes32)"
  args: [30332]
  is: "0x0000000000000000000000004e0037f487bbb588bf1b7a83bde6c34fed6099e3"
  says: "a sender is set for Sonic"
  for: [what, notes]
- id: "verifiers-sonic"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000194f360d130f2393a5e9f3117a6a1b78abea1624000000000000000000000000000000000000000000000000000000000000767c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d180000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Sonic counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-8fafae7d"
  call: "0x8fafae7dd957044088b3d0f67359c327c6200d18"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "run-weak"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/run-weak.txt"
  says: "the run on a fork on that route: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-weak-test"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/Weak7552.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "gov-proposer"
  call: "0x447bf9d1485abdc4c1778025dfdfbe8b894c3796"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x94f29e66fe35ee2bc03ec9d8c3fb6d9e183f3572"]
  is: true
  says: "SUMR's governor may ask the timelock for a call"
  for: [what, evidence-2, notes]
- id: "old-proposer-gone"
  call: "0x447bf9d1485abdc4c1778025dfdfbe8b894c3796"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xb0f53fc4e15301147de9b3e49c3db942e3f118f2"]
  is: false
  says: "the last other proposer was revoked"
  for: [notes]
- id: "tl-executor"
  call: "0x447bf9d1485abdc4c1778025dfdfbe8b894c3796"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: true
  says: "the executor role is held by the zero address, which opens execution to every account"
  for: [notes]
- id: "tl-delay"
  call: "0x447bf9d1485abdc4c1778025dfdfbe8b894c3796"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "the timelock waits a day before it runs a call"
  for: [what, evidence-2, notes]
- id: "roles"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/roles.txt"
  says: "every role the timelock granted or revoked, from its logs"
  for: [notes]
- id: "gov-token"
  call: "0x94f29e66fe35ee2bc03ec9d8c3fb6d9e183f3572"
  fn: "token()(address)"
  is: "0x194f360d130f2393a5e9f3117a6a1b78abea1624"
  says: "the governor counts votes in SUMR"
  for: [notes]
- id: "gov-peer"
  call: "0x94f29e66fe35ee2bc03ec9d8c3fb6d9e183f3572"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x0000000000000000000000004ceee1b6289624d381383c1bb42b118d5f2c3274"
  says: "the governor takes messages from its peer on Base"
  for: [what, notes]
- id: "gov-delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x94f29e66fe35ee2bc03ec9d8c3fb6d9e183f3572"]
  is: "0x0f0fa89471259433b6955827226f19999d93c568"
  says: "this account may change the governor's verifiers"
  for: [what, evidence-2, notes]
- id: "gov-switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000094f29e66fe35ee2bc03ec9d8c3fb6d9e183f3572000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000c73790010000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0f0fa89471259433b6955827226f19999d93c568"
  is: "0x"
  says: "called by that account, the endpoint takes a verifier for the governor's route from Base"
  for: [what, evidence-2, justification, action, notes]
- id: "gov-switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f9000000000000000000000000094f29e66fe35ee2bc03ec9d8c3fb6d9e183f3572000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000c73790010000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "key-code"
  code: "0x0f0fa89471259433b6955827226f19999d93c568"
  is: "empty"
  says: "that account is a plain key"
  for: [what, evidence-2, notes]
- id: "key-sent"
  nonce: "0x0f0fa89471259433b6955827226f19999d93c568"
  min: 180
  says: "transactions it has sent, so its key has signed"
  for: [what, evidence-2, notes]
- id: "run-gov"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/run-gov.txt"
  says: "on a fork: the key sets the governor's verifier, whose word queues SUMR's switch; a day later the new verifier alone mints"
  for: [what, evidence-2, justification, action, notes]
- id: "run-gov-test"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/Weak7552.t.sol"
  says: "the test that made it"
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
  note: "tools/verify_card.py, another model, from --prepare: Sonic needs 4 keys (library-sonic: 0xc02ab410; 2 DVNs, quorum 2 each); key 0x0f0fa894 (no code, nonce 180) sets the governor's DVNs; run-gov switches SUMR after 86,400 s and mints"
  claims: "d21caad2cd43d5ae6e7d46299c83f334dfbd875c95dea33e4f70dd61d0d617e7"
- who: "skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sonic needs 4 keys (library-sonic: 0xc02ab410; 2 DVNs, quorum 2 each); key 0x0f0fa894 (no code, nonce 180) sets the governor's DVNs; run-gov switches SUMR after 86,400 s and mints"
  claims: "07878309d1d0aae517e0515285441cecb2eea3a421500f777b188f8eb84b9e02"
related: []
---

## What happens

This LayerZero bridge mints SUMR when a message from Arbitrum, Base or Sonic says so. Four forged verifier keys on the Sonic route are enough, or one forged key of its governor's delegate, a plain key that can have the verifiers switched a day later. Either way a quantum attacker mints SUMR at will.

## Evidence

- [Its code](https://etherscan.io/address/0x194f360d130f2393a5e9f3117a6a1b78abea1624#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x0f0fa89471259433b6955827226f19999d93c568), the delegate of SUMR's governor, can have [its timelock](https://etherscan.io/address/0x447bf9d1485abdc4c1778025dfdfbe8b894c3796) switch the verifiers a day later. [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) now lets a message from Sonic through once two verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/05a33d1ecb4da6beccc90e58889380ec2e97e2a7/minter-homes-7552/run-weak.txt), test keys in the verifiers' place on the route from Sonic mint 11,775,046 SUMR, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): Sonic: four keys; Arbitrum and Base: six keys. Who can change it: 0x447bf9d1, a timelock that waits 86,400 seconds (tl-delay), sets the verifiers (switch; refused from another account). Its one proposer is SUMR's governor 0x94f29e66 (gov-proposer, old-proposer-gone, roles); its executor role is held by the zero address, which opens execution to every account after the delay (tl-executor). The governor queues in the timelock whatever a message from its peer on Base names (gov-peer, run-gov), and its own verifiers are set by its delegate 0x0f0fa894, a plain key that has sent 180 transactions (gov-delegate, gov-switch, refused from another account; key-code, key-sent). So one key switches SUMR's verifiers a day later (run-gov).

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 24,556 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x447bf9d1485abdc4c1778025dfdfbe8b894c3796
- Sourcify for 0x194f360d130f2393a5e9f3117a6a1b78abea1624: verified, name SummerToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes).
- Fewest keys: 4, through Sonic; the switch: one key, the governor's delegate, and a day.
- The governor 0x94f29e66 has no verified source on an explorer; Summer.fi publishes it as SummerGovernorV2.sol, and the fork run (run-gov) drives its deployed code, not that file.
- Runs: Arbitrum (run) and Sonic, the weakest (run-weak), and the switch through the governor (run-gov). Not run: a pause by the team.
- The other end of every open route that could be read is the token itself or a contract that mints and burns; none locks SUMR (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7552): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194).
