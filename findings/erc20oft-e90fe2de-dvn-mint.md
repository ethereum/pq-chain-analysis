---
id: erc20oft-e90fe2de-dvn-mint
format: 2
title: "Forged bridge messages mint TREVEE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac"
  name: "ERC20OFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1ae6dcbc88d6f81a7bcfccc7198397d776f3592e"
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
  source: "0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac"
  file: "lib/devtools/packages/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac"
  fn: "symbol()(string)"
  is: "TREVEE"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac"
  fn: "totalSupply()(uint256)"
  is: 7484899767972000000000000
  says: "the supply here is 7,484,899 TREVEE"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac"
  fn: "peers(uint32)(bytes32)"
  args: [30332]
  is: "0x0000000000000000000000004e5ec2974e564fe2a81ca37a1d6ad07c8d283585"
  says: "a sender is set for Sonic, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac", 30332]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Sonic counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e90fe2de4a415ad48b6dcec08ba6ae98231948ac000000000000000000000000000000000000000000000000000000000000767c"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Sonic counts with four required verifiers, no optional one"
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
  args: ["0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac"]
  is: "0x0792dcb7080466e4bbc678bdb873fe7d969832b8"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e90fe2de4a415ad48b6dcec08ba6ae98231948ac000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0792dcb7080466e4bbc678bdb873fe7d969832b8"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000e90fe2de4a415ad48b6dcec08ba6ae98231948ac000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000767c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [what, notes]
- id: "delegate-code"
  code: "0x0792dcb7080466e4bbc678bdb873fe7d969832b8"
  is: "contract"
  says: "that account is a contract"
  for: [what, notes]
- id: "delegate-threshold"
  call: "0x0792dcb7080466e4bbc678bdb873fe7d969832b8"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [what, notes]
- id: "owner"
  call: "0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac"
  fn: "owner()(address)"
  is: "0x1ae6dcbc88d6f81a7bcfccc7198397d776f3592e"
  says: "the owner, who sets the senders and the delegate"
  for: [what, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/MintersBelow28.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "verifiers-plasma"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000e90fe2de4a415ad48b6dcec08ba6ae98231948ac00000000000000000000000000000000000000000000000000000000000076af"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Plasma counts with four required verifiers, no optional one"
  for: [what, notes]
- id: "delegate-owners"
  call: "0x0792dcb7080466e4bbc678bdb873fe7d969832b8"
  fn: "getOwners()(address[])"
  is: ["0x5ecbaf07907e0cd0f87317a331eea621d23db792", "0xf35dee924f483bc234f09cbfbc8b4488fd06be20", "0x8a0146c1c32cf6b62f94e775cc878366fae6e2f6"]
  says: "the three owners of the delegate Safe"
  for: [what, notes]
- id: "owner-code"
  code: "0x1ae6dcbc88d6f81a7bcfccc7198397d776f3592e"
  is: "contract"
  says: "the owner is a contract, a Safe"
  for: [notes]
- id: "owner-threshold"
  call: "0x1ae6dcbc88d6f81a7bcfccc7198397d776f3592e"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "the owner Safe needs 4 of its 7 owners"
  for: [notes]
- id: "owner-owners"
  call: "0x1ae6dcbc88d6f81a7bcfccc7198397d776f3592e"
  fn: "getOwners()(address[])"
  is: ["0x9eb808da3f681cec9ab5b146a5315971fe4d5060", "0xe9c9b648b899e1662fab21e983725ed3f299f4e9", "0x3df8cc3923b55a92d992d9a3f119d3923f960986", "0x9d2da9a98af5cbaed356e190c2e05dca21aba63e", "0x99d865f14de5f43edd129a7cd9425c01518af2f2", "0xf35dee924f483bc234f09cbfbc8b4488fd06be20", "0xbd1a6c18f284a161efd3e01bd9e9b6e69c35b574"]
  says: "the seven owners of the owner Safe"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d5e2-622a-77ab-a89e-00083917df3d, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: both routes need six keys and the delegate Safe two; the switch passes from the Safe and is refused from another; the owner Safe needs four."
  claims: "e3ab40124b494b47b4e9a6f7c8c1f969158c04067cec1782a582e495690bf7de"
related: []
---

## What happens

This contract is the LayerZero bridge of TREVEE: it mints TREVEE on a message from Sonic or Plasma. Four verifiers sign it with ECDSA keys. A quantum attacker who recovers two keys of the delegate Safe, which can switch the verifiers first, or six verifier keys, mints TREVEE at will.

## Evidence

- [Its code](https://etherscan.io/address/0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Sonic through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/167a92da2b0a632e46b29a5b8ddfb01d69ebb223/message-minters-below-28/run-1.txt), test keys in the verifiers' place mint 7,484,899 TREVEE, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 2 chains; the run uses Sonic. Both routes need six keys (four required verifiers with quorums 2, 2, 1 and 1). Who can change it: 0x0792dcb7, a Safe that needs 2 of 3 owners, sets the verifiers; the owner 0x1ae6dcbc is a Safe that needs 4 of its 7 owners, so the delegate Safe's two keys are fewer than both.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 14,412 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x1ae6dcbc88d6f81a7bcfccc7198397d776f3592e
- Sourcify for 0xe90fe2de4a415ad48b6dcec08ba6ae98231948ac: verified, name ERC20OFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- Fewest keys: two. 0x0792dcb7, the delegate Safe (2 of 3 owners), can name other verifiers at once (switch); that is fewer than the six keys either route needs. The owner Safe 0x1ae6dcbc needs 4 of its 7 owners to set the delegate, more than two.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader; the front names the fewest keys and who can switch the verifiers first (#7535).
