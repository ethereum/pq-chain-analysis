---
id: debttokenwithlz-1958853a-dvn-mint
format: 2
title: "Forged bridge messages mint satUSD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x1958853a8be062dc4f401750eb233f5850f0d0d2"
  name: "DebtTokenWithLz"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1958853a8be062dc4f401750eb233f5850f0d0d2#code
  proxy_of: "0xa32313c04df2e12dcbc0b4b5ad234a2cc69d6c8d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd3e87b4b76e6f8bff454aafc2ad3271c5b317d47"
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
  call: "0x1958853a8be062dc4f401750eb233f5850f0d0d2"
  fn: "token()(address)"
  is: "0x1958853a8be062dc4f401750eb233f5850f0d0d2"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: mint
  source: "0xa32313c04df2e12dcbc0b4b5ad234a2cc69d6c8d"
  file: src/core/libs/OFTPermitUpgradeable.sol
  line: 107
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1, notes]
- id: symbol
  call: "0x1958853a8be062dc4f401750eb233f5850f0d0d2"
  fn: "symbol()(string)"
  is: "satUSD"
  says: "the token's symbol"
  for: [what]
- id: supply
  call: "0x1958853a8be062dc4f401750eb233f5850f0d0d2"
  fn: "totalSupply()(uint256)"
  is: 931896685848008042729973
  says: "the supply here is 931,896 satUSD"
  for: [evidence-3, notes]
- id: peer
  call: "0x1958853a8be062dc4f401750eb233f5850f0d0d2"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x00000000000000000000000070654aad8b7734dc319d0c3608ec7b32e03fa162"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: library
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x1958853a8be062dc4f401750eb233f5850f0d0d2", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: verifiers
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001958853a8be062dc4f401750eb233f5850f0d0d200000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Base counts with two required verifiers and one of five optional ones"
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
- id: quorum-38027580
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x1958853a8be062dc4f401750eb233f5850f0d0d2"]
  is: "0xd3e87b4b76e6f8bff454aafc2ad3271c5b317d47"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: switch
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001958853a8be062dc4f401750eb233f5850f0d0d2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0xd3e87b4b76e6f8bff454aafc2ad3271c5b317d47"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: switch-other
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000001958853a8be062dc4f401750eb233f5850f0d0d2000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: delegate-key
  code: "0xd3e87b4b76e6f8bff454aafc2ad3271c5b317d47"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: delegate-sent
  nonce: "0xd3e87b4b76e6f8bff454aafc2ad3271c5b317d47"
  min: 437
  says: "transactions it has sent"
  for: [notes]
- id: run
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes, evidence-1]
- id: run-test
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/MintersBelow.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: peer-arbitrum
  call: "0x1958853a8be062dc4f401750eb233f5850f0d0d2"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000b4818bb69478730ef4e33cc068dd94278e2766cb"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: verifiers-arbitrum
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000001958853a8be062dc4f401750eb233f5850f0d0d2000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000006000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003b0531eb02ab4ad72e7a531180beef9493a00dd20000000000000000000000008fafae7dd957044088b3d0f67359c327c6200d18000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000c9ca319f6da263910fd9b037ec3d817a814ef3d8000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  says: "a message from Arbitrum counts with two required verifiers and one of six others"
  for: [what, justification, notes]
- id: quorum-3b0531eb
  call: "0x3b0531eb02ab4ad72e7a531180beef9493a00dd2"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: run-cheapest
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/keys.txt"
  says: "the run on a fork with the fewest keys: four mint, and one verifier short is refused"
  for: [what, justification, notes]
- id: run-cheapest-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/Cheapest.t.sol"
  says: "the test that made it"
  for: [notes]
- id: routes
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8c1f22ae751d86166068635b6cedc345aec0e020/minter-routes/routes.txt"
  says: "every LayerZero route into it at the block, with its verifiers and the keys each needs"
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: satUSD mints at OFTPermitUpgradeable.sol:107 (check added); our rerun of the test minted 931,896 on five test keys and refused one verifier short; the delegate is a plain key."
  claims: "a1cce41e4f642242afe5c93160e2e2b3e5ea5baa8858b7c442efc380c04587c3"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 inbound routes re-read: min 4 keys (Arbitrum, 2+1 required + 1 optional); plain delegate/owner key 0xd3e87b4b, nonce 437, switches (stranger refused): 1 key. Run: 4 mint, one short refused."
  claims: "56d4b91c2ec051ecbc9f6dde868dec2439fc16095fc00c8ea04c1ba8d70f9a66"
related: [dvn-38027580-dvn-ecdsa-signers, dvn-38027580-rotate-signer-before-migrating, dvn-589dedbd-ecdsa-signer-quorum, dvn-589dedbd-rotate-signer-before-migrating, dvn-a59ba433-dvn-ecdsa-signers, dvn-a59ba433-rotate-signer-before-migrating]
---

## What happens

satUSD is minted on LayerZero messages from other chains. One from Arbitrum counts once three verifiers sign it with ECDSA keys; no other route needs fewer. With four of those keys, or the owner's one key, which can first switch the verifiers, a quantum attacker mints satUSD at will.

## Evidence

- [Its code](https://etherscan.io/address/0x1958853a8be062dc4f401750eb233f5850f0d0d2#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once three verifiers have signed it.
- In [a simulation](https://github.com/skylenet/pq-chain-analysis/blob/0b3be3cb92845775960c70f1c64d530fbc17450b/message-minters-below/run-1.txt), test keys in the verifiers' place mint 931,896 satUSD. Before, the supply was 931,896.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFTPermitUpgradeable.sol line 107. On the route run, Base, that takes two required verifiers and one of five optional ones: 0x589dedbd, 0xa59ba433, 0x38027580. Together they need five keys. Each verifier is a contract that recovers its own signers with ECDSA.

Who can change it: 0xd3e87b4b, a plain account, sets the verifiers. It has sent 437 transactions.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,738,500: 163 bytes
- EIP-1967 implementation slot at block 26,738,500: 0xa32313c04df2e12dcbc0b4b5ad234a2cc69d6c8d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,738,500: 0xd3e87b4b76e6f8bff454aafc2ad3271c5b317d47
- the verified source of 0xa32313c04df2e12dcbc0b4b5ad234a2cc69d6c8d can upgrade: _authorizeUpgrade in DebtTokenWithLz does not always revert
- Routescan for 0x1958853a8be062dc4f401750eb233f5850f0d0d2: verified, name ERC1967Proxy
- Routescan for 0xa32313c04df2e12dcbc0b4b5ad234a2cc69d6c8d: verified, name DebtTokenWithLz
- value at block 26,738,500: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted 931,896 satUSD; what they would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: a pause by the team.
- Fewest keys: four, through Arbitrum, with 0x589dedbd, 0xa59ba433, 0x3b0531eb (run-cheapest). The account that can switch the verifiers needs one, fewer than that (switch).

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26738500.
- 2026-12-30: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2026-12-30: confirmed for #6671 by a second reader, who reran the test on another node session: the supply minted again, one verifier short refused.
- 2027-01-02: the front counts the fewest forged keys by either path: the weakest route, or switching the verifiers first (#7194).
