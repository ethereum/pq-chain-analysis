---
id: deus-2d3a1adc-dvn-mint
format: 2
title: "Forged bridge messages mint DEUS without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x2d3a1adc8c81d79251876ed686c996554fb31c1f"
  name: "DEUS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2d3a1adc8c81d79251876ed686c996554fb31c1f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x3dd1fbde214894432baa10e60879e143de697b88"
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
  source: "0x2d3a1adc8c81d79251876ed686c996554fb31c1f"
  file: "DEUS.sol"
  line: 1875
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x2d3a1adc8c81d79251876ed686c996554fb31c1f"
  fn: "symbol()(string)"
  is: "DEUS"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x2d3a1adc8c81d79251876ed686c996554fb31c1f"
  fn: "totalSupply()(uint256)"
  is: 1720261000000000000
  says: "the supply here is 1.72 DEUS"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x2d3a1adc8c81d79251876ed686c996554fb31c1f"
  fn: "peers(uint32)(bytes32)"
  args: [30184]
  is: "0x000000000000000000000000940a319b75861014a220d9c6c144d108552b089b"
  says: "a sender is set for Base, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x2d3a1adc8c81d79251876ed686c996554fb31c1f", 30184]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Base counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa90000000000000000000000002d3a1adc8c81d79251876ed686c996554fb31c1f00000000000000000000000000000000000000000000000000000000000075e8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-38027580"
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-3a4636e9"
  call: "0x3a4636e9ab975d28d3af808b4e1c9fd936374e30"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x2d3a1adc8c81d79251876ed686c996554fb31c1f"]
  is: "0x3dd1fbde214894432baa10e60879e143de697b88"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002d3a1adc8c81d79251876ed686c996554fb31c1f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3dd1fbde214894432baa10e60879e143de697b88"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f900000000000000000000000002d3a1adc8c81d79251876ed686c996554fb31c1f000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000075e80000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d0000000000000000000000003a4636e9ab975d28d3af808b4e1c9fd936374e30000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x3dd1fbde214894432baa10e60879e143de697b88"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0x3dd1fbde214894432baa10e60879e143de697b88"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [what, notes]
- id: "owner"
  call: "0x2d3a1adc8c81d79251876ed686c996554fb31c1f"
  fn: "owner()(address)"
  is: "0x3dd1fbde214894432baa10e60879e143de697b88"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/MintersBelow24.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: delegate-owners
  call: "0x3dd1fbde214894432baa10e60879e143de697b88"
  fn: "getOwners()(address[])"
  is: ["0xd8f8e00e9d9ab9600a910f133f8959737e143e84", "0x441873845621c28e90add422c444273d67f2f1cb", "0x55d9c48ddcd72fd4503e307dad643d9bf7955270"]
  says: "the Safe's owners"
  for: [what, notes]
- id: delegate-owner-1
  code: "0xd8f8e00e9d9ab9600a910f133f8959737e143e84"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: delegate-owner-2
  code: "0x441873845621c28e90add422c444273d67f2f1cb"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: run-switch
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/run.txt"
  says: "the run on a fork: that account names itself the only verifier, and a message it invented mints"
  for: [what, justification, notes]
- id: run-switch-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/M7507.t.sol"
  says: "the test that made it"
  for: [notes]
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/b8b12176d532662c8950763748dd767f9fe10742/minter-homes-7507/README.md"
  says: "every route's verifiers, and what the other chains' ends mint or lock"
  for: [notes]
- id: delegate-modules
  call: "0x3dd1fbde214894432baa10e60879e143de697b88"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 20]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "that Safe has no module"
  for: [notes]
- id: delegate-guard
  storage: "0x3dd1fbde214894432baa10e60879e143de697b88"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "and no guard, so its owners' signatures are enough"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DEUS: three routes, three verifiers, four keys; a 2-of-3 Safe with no module or guard may switch them, run with it; no end locks DEUS"
  claims: "5af97f0804bfca48bc0c7680130f0f679e7c21dd445cd3b270038b4a00aaff1b"
related: ["deus-2d3a1adc-signed-shortcut-lost"]
---

## What happens

This contract is the LayerZero bridge of DEUS: it mints DEUS when a message from Base says so. The message counts once three verifiers have signed it with ECDSA keys. With four keys, or two keys of its owner Safe, which can first switch the verifiers, a quantum attacker mints DEUS at will.

## Evidence

- [Its code](https://etherscan.io/address/0x2d3a1adc8c81d79251876ed686c996554fb31c1f#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Base through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt), test keys in the verifiers' place mint 1.72 DEUS, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at DEUS.sol line 1875.

Peers are set for 3 chains; the run uses Base. Who can change it: 0x3dd1fbde, a Safe that needs 2 of 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,793 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x3dd1fbde214894432baa10e60879e143de697b88
- Sourcify for 0x2d3a1adc8c81d79251876ed686c996554fb31c1f: verified, name DEUS
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every route was read: none asks for fewer than four keys (home). Not run: the other routes.
- Where forged DEUS can go: On Base, Peaq and Solana the other ends mint too and lock none (home).
- Another way in: two of that Safe's keys can name other verifiers and have any message mint (switch, run-switch), and are ECDSA too. That Safe has no module or guard. That is fewer than the four keys the verifiers need.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, every route and where the forged tokens can go (#7507).
