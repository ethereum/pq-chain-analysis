---
id: mintablelayerzeroadapter-319a3d45-dvn-mint
format: 2
title: "Forged bridge messages mint STONEUSD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29"
  name: "MintableLayerZeroAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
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
- id: mint
  source: "0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29"
  file: "src/MintableLayerZeroAdapter.sol"
  line: 81
  has: 'IToken(address(innerToken)).mint(_to, _amountLD);'
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: token
  call: "0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29"
  fn: "token()(address)"
  is: "0x6a6e3a4396993a4ec98a6f4a654cc0819538721e"
  says: "the token this adapter mints"
  for: [what]
- id: symbol
  call: "0x6a6e3a4396993a4ec98a6f4a654cc0819538721e"
  fn: "symbol()(string)"
  is: "STONEUSD"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x6a6e3a4396993a4ec98a6f4a654cc0819538721e"
  fn: "totalSupply()(uint256)"
  is: 947981611103907492317965
  says: "the supply here is 947,981 STONEUSD"
  for: [evidence-3, notes]
- id: peer
  call: "0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000000030cfc34904ec4faaf125620a6b52aaac6028af"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000319a3d45e45a7d6906ad8704f538b9e81c1c0a290000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts with four required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-3a4636e9
  call: "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-589dedbd
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: quorum-d56e4eab
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29"]
  is: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000319a3d45e45a7d6906ad8704f538b9e81c1c0a29000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000319a3d45e45a7d6906ad8704f538b9e81c1c0a29000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000032000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000ff000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  min: 1290
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/MintersBelow.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: app-owner
  call: "0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29"
  fn: "owner()(address)"
  is: "0xc1364ad857462e1b60609d9e56b5e24c5c21a312"
  says: "that account owns this contract too"
  for: [what, notes]
- id: run-one-key
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/run-one-key.txt"
  says: "the run on a fork: that account names itself the only verifier and a message it invented mints"
  for: [what, justification, notes]
- id: run-one-key-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d52fe26da7aabcaa47d5b531e3a31481d3f7b21f/minter-routes/OneKey.t.sol"
  says: "the test that made it"
  for: [notes]
sources:
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The adapter mints STONEUSD at line 81; our rerun minted the 947,981 supply again on seven test keys and refused one verifier short; the delegate is a plain key."
  claims: "3869dfeeeae6db3831af1250f4a1988680f07b3808ffaf9e3b0094de6f2c3b70"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Routes need 7, 7, 8 keys, so seven is the minimum; the delegate and owner 0xc1364ad8 is one plain key with 1,290 transactions; switch passes, a stranger reverts; one-key run mints."
  claims: "6913c73b79589061b5a2322e8c26ea3a651165e96334537e64a6fc74b76453e0"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-3a4636e9-dvn-ecdsa-signers, dvn-3a4636e9-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating]
---

## What happens

This LayerZero bridge mints STONEUSD on messages from BNB Chain. One counts once four verifiers sign it with ECDSA keys. With seven keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker doubles the supply, at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt), test keys in the verifiers' place mint 947,981 STONEUSD. Before, the supply was 947,981.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at MintableLayerZeroAdapter.sol line 81. On the route run, BNB Chain, that takes four required verifiers, no optional one: 0x38027580, 0x3a4636e9, 0x589dedbd, 0xd56e4eab. Together they need seven keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xc1364ad8, a plain account, sets the verifiers. It has sent 1,290 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 20,277 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,738,500: 0xc1364ad857462e1b60609d9e56b5e24c5c21a312
- Sourcify for 0x319a3d45e45a7d6906ad8704f538b9e81c1c0a29: verified, name MintableLayerZeroAdapter
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 947,981 STONEUSD; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: one. 0xc1364ad8 owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: confirmed for #6671 by a second reader, who reran the test on another node session: the supply minted again, one verifier short refused.
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
