---
id: aegistoken-5e006442-dvn-mint
format: 2
title: "Forged bridge messages mint AG without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa"
  name: "AegisToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x14806b4fca754ebb91ea1f2eb6ee73f140406bd8"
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
  source: "0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa"
  file: "dependencies/@layerzerolabs-oft-evm-4.0.1/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa"
  fn: "symbol()(string)"
  is: "AG"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "the supply here is 0 AG"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000005e006442e82d805c10c7701c5d9ff376a7aaaaaa"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000005e006442e82d805c10c7701c5d9ff376a7aaaaaa0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with one required verifier, and one of 3 optional"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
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
  args: ["0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa"]
  is: "0x778f198b6bdf763c150b32df6c1477f5c490a554"
  says: "this account may change the verifiers"
  for: [justification, action, what, evidence-2]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005e006442e82d805c10c7701c5d9ff376a7aaaaaa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x778f198b6bdf763c150b32df6c1477f5c490a554"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action, what, evidence-2]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000005e006442e82d805c10c7701c5d9ff376a7aaaaaa000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0x778f198b6bdf763c150b32df6c1477f5c490a554"
  is: "empty"
  says: "that account is a plain key"
  for: [notes, what, evidence-2]
- id: "delegate-sent"
  nonce: "0x778f198b6bdf763c150b32df6c1477f5c490a554"
  min: 185
  says: "transactions it has sent"
  for: [notes, what, evidence-2]
- id: "owner"
  call: "0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa"
  fn: "owner()(address)"
  is: "0x14806b4fca754ebb91ea1f2eb6ee73f140406bd8"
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
  says: "the other end of every open route that could be read mints and burns; none locks AG"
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
  note: "tools/verify_card.py, another model, from --prepare: 3 keys on all 21 routes (routes.txt; 589dedbd q2 + one q1 optional); delegate 0x778f198b is a plain key (empty code, nonce 185) whose setConfig passes, refused from another"
  claims: "796c807e0af83171085cacfe6a3fa7bd033e01ef9defad76e73332df8cdbd54f"
related: []
---

## What happens

This LayerZero bridge mints AG when a message from BNB Chain or 20 other chains says so. Three forged verifier keys on each route are enough, or one forged key of the delegate, a plain key that can switch the verifiers first. Either way a quantum attacker mints AG at will.

## Evidence

- [Its code](https://etherscan.io/address/0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa#code) mints whatever amount a delivered message states.
- [One plain key](https://etherscan.io/address/0x778f198b6bdf763c150b32df6c1477f5c490a554) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/67e6cbe6f4574a4bfe01c57a2a70042be5c5c2af/message-minters-below-31/run-1.txt), test keys in the verifiers' place mint 1,000 AG, with no supply here before; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Routes and the fewest keys each needs (routes): 21 chains: three keys. Who can change it: 0x778f198b, a plain key that has sent 185 transactions, sets the verifiers (switch; refused from another account); the owner 0x14806b4f, a Safe that needs 3 of its 7 owners, can name another delegate.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 10,524 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x14806b4fca754ebb91ea1f2eb6ee73f140406bd8
- Sourcify for 0x5e006442e82d805c10c7701c5d9ff376a7aaaaaa: verified, name AegisToken
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 1,000 new tokens, the supply here being 0; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v2 chain id from 30100 to 30459 read for a peer at block 26,740,000 (routes).
- Fewest keys: 3, through 21 chains; the switch: one key, fewer than any route needs.
- Runs: BNB Chain (run). Not run: a pause by the team.
- The other end of every open route that could be read is the token itself or a contract that mints and burns; none locks AG (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d5ba-dc5c-7390-a76c-4dba9746ddbb (#7552): every open route read; the front gives the fewest forged keys by either path, the weakest route or switching the verifiers first (#7194).
