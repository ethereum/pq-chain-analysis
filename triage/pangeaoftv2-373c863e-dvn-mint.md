---
id: pangeaoftv2-373c863e-dvn-mint
format: 2
title: "Forged bridge messages mint ONECOIN through verifiers pinned at launch"
status: candidate
severity: HIGH
justification: "Forged verifier keys mint tokens at will, and no account can change the verifiers of a route already set."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  name: "PangeaOFTV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x373c863e4c34db35b58c98dd15a018e1ab53f6ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move holders to a token whose verifiers check post-quantum signatures, since these routes cannot be changed."
evidence_level: executed
checks:
- id: "mint"
  source: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  file: "lib/layerzero/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "symbol()(string)"
  is: "ONECOIN"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "totalSupply()(uint256)"
  is: 1115355574642008613
  says: "the supply the token reports is 1,115,355,574 ONECOIN"
  for: [evidence-3, notes]
- id: "self-token"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "token()(address)"
  is: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  says: "the application is the token itself, so it mints rather than paying from an escrow"
  for: [what]
- id: "local-supply"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "localSupply()(uint256)"
  is: 752555162307816000
  says: "the balances on Ethereum add up to 752,555,162 ONECOIN"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "peers(uint32)(bytes32)"
  args: [30102]
  is: "0x0000000000000000000000006b6b3e166ec666ea16525265c533360b769e56ea"
  says: "a sender is set for BNB Chain, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x373c863e4c34db35b58c98dd15a018e1ab53f6ea", 30102]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from BNB Chain counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000373c863e4c34db35b58c98dd15a018e1ab53f6ea0000000000000000000000000000000000000000000000000000000000007596"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  says: "a message from BNB Chain counts with 0 required verifiers, and two of 5 optional"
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
- id: "quorum-5fa03555"
  call: "0x5fa03555f186e53a644405817e1beac894bd6562"
  fn: "quorum()(uint64)"
  is: 1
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
  args: ["0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"]
  is: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000373c863e4c34db35b58c98dd15a018e1ab53f6ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000373c863e4c34db35b58c98dd15a018e1ab53f6ea000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075960000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b0000000000000000000000005fa03555f186e53a644405817e1beac894bd6562000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  is: "contract"
  says: "that account is a contract: the launch factory"
  for: [notes]
- id: "factory-pins"
  source: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  file: "src/v2/LaunchFactoryBaseV2.sol"
  lines: [112, 113]
  has: "can never touch a route already set"
  says: "the factory's source says it sets a route's verifiers once, at launch or for a new chain, and never again"
  for: [what, justification, notes]
- id: "factory-joiner"
  source: "0x42cbf0f8a66b04e9537b58e9f5921abf610fbb8a"
  file: "src/v2/UniswapLaunchFactoryV2.sol"
  line: 25
  has: "address public immutable joiner;"
  says: "the only other code the factory runs is a companion fixed at deployment"
  for: [justification, notes]
- id: "owner-no-delegate"
  bytecode: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  has: "ca5eb5e1"
  absent: true
  says: "the owner's code has no setDelegate selector, so it cannot name another delegate"
  for: [what, justification, notes]
- id: "owner-sealed"
  call: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  fn: "sealed_()(bool)"
  is: true
  says: "its peers are sealed"
  for: [notes]
- id: "owner"
  call: "0x373c863e4c34db35b58c98dd15a018e1ab53f6ea"
  fn: "owner()(address)"
  is: "0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/MintersBelow6.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

ONECOIN is a LayerZero token: it mints ONECOIN when a message from BNB Chain says so. The message counts once two of five verifiers have signed it with ECDSA keys, and nobody can change them. A quantum attacker who recovers two keys mints to itself at every holder's expense.

## Evidence

- [Its code](https://etherscan.io/address/0x373c863e4c34db35b58c98dd15a018e1ab53f6ea#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from BNB Chain through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/e4881eb8e35f4e3c0739cc15daee63f46e6275ef/message-minters-below-9/run-1.txt), test keys in the verifiers' place mint 1,115,355,574 ONECOIN. Before, the balances on Ethereum added up to 752,555,162. One verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85. On the route run, BNB Chain, that takes no required verifier and two of five optional ones; the two with a quorum of one need two keys. totalSupply() returns a figure the platform reports; localSupply() is the sum of the balances here, which a mint moves.

Peers are set for 4 chains. Who can change it: the endpoint lets the delegate, the launch factory 0x42cbf0f8, set the verifiers. Its source says it sets a route once and never touches it again, and the only other code it runs is a companion fixed at deployment; it has no proxy slots. The owner, a LaunchOwnerV2 contract 0xbc0070db, has no setDelegate and its peers are sealed. Nothing read here shows an account that can change the verifiers of this route.

Rating: nobody can change the verification, and a forged message mints to one account. Under the minter ruling on #7302, that is HIGH; CRITICAL would need a check that forged tokens redeem pooled value, which was not made.

### Checks

- eth_getCode at block 26,740,000: 13,095 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xbc0070db1a6223f2cbc5b985598edb1d36e2d9aa
- Sourcify for 0x373c863e4c34db35b58c98dd15a018e1ab53f6ea: verified, name PangeaOFTV2
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- The run forged the first two optional verifiers (four keys); the two with a quorum of one are the cheapest.
- Not run: the other routes, and a pause by the team.

### Questions

- Forged ONECOIN could be sold into the launch's locked pool for what it holds. Does that count as redeeming pooled value, which would make it CRITICAL? Not checked.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
