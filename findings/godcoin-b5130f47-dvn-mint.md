---
id: godcoin-b5130f47-dvn-mint
format: 2
title: "Forged bridge messages mint GOD without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xb5130f4767ab0acc579f25a76e8f9e977cb3f948"
  name: "GodCoin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb5130f4767ab0acc579f25a76e8f9e977cb3f948#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xffa65e9693f1635415d66984c8837f7df2d41893"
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
  source: "0xb5130f4767ab0acc579f25a76e8f9e977cb3f948"
  file: "@layerzerolabs/lz-evm-oapp-v2/contracts/oft/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0xb5130f4767ab0acc579f25a76e8f9e977cb3f948"
  fn: "symbol()(string)"
  is: "GOD"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xb5130f4767ab0acc579f25a76e8f9e977cb3f948"
  fn: "totalSupply()(uint256)"
  is: 727943547941899000000000000
  says: "the supply here is 727,943,547 GOD"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xb5130f4767ab0acc579f25a76e8f9e977cb3f948"
  fn: "peers(uint32)(bytes32)"
  args: [30110]
  is: "0x000000000000000000000000b5130f4767ab0acc579f25a76e8f9e977cb3f948"
  says: "a sender is set for Arbitrum, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xb5130f4767ab0acc579f25a76e8f9e977cb3f948", 30110]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Arbitrum counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000b5130f4767ab0acc579f25a76e8f9e977cb3f948000000000000000000000000000000000000000000000000000000000000759e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts with two required verifiers, no optional one"
  for: [what, evidence-2, justification]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "quorum-d56e4eab"
  call: "0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, notes]
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0xb5130f4767ab0acc579f25a76e8f9e977cb3f948"]
  is: "0xffa65e9693f1635415d66984c8837f7df2d41893"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b5130f4767ab0acc579f25a76e8f9e977cb3f948000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xffa65e9693f1635415d66984c8837f7df2d41893"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000b5130f4767ab0acc579f25a76e8f9e977cb3f948000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000d56e4eab23cb81f43168f9f45211eb027b9ac7cc0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xffa65e9693f1635415d66984c8837f7df2d41893"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0xffa65e9693f1635415d66984c8837f7df2d41893"
  min: 67
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xb5130f4767ab0acc579f25a76e8f9e977cb3f948"
  fn: "owner()(address)"
  is: "0xffa65e9693f1635415d66984c8837f7df2d41893"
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
  note: "tools/verify_card.py, another model, from --prepare: GOD: three routes, two verifiers, four keys; the owner's plain key may switch them and the run mints with it alone; no end locks GOD"
  claims: "09344e2fd69d6bf4a018dc67c66ba2ef9c9b02de0a728273313c7686be87ff94"
related: []
---

## What happens

This contract is the LayerZero bridge of GOD: it mints GOD when a message from Arbitrum says so. The message counts once two verifiers have signed it with ECDSA keys. With four keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker mints GOD at will.

## Evidence

- [Its code](https://etherscan.io/address/0xb5130f4767ab0acc579f25a76e8f9e977cb3f948#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Arbitrum through once two verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/8e809afa1e9fe08fabf05bcc14b68134f6ae5072/message-minters-below-24/run-1.txt), test keys in the verifiers' place mint 727,943,547 GOD, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

Peers are set for 3 chains; the run uses Arbitrum. Who can change it: 0xffa65e96, a plain account that has sent 67 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,828 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xffa65e9693f1635415d66984c8837f7df2d41893
- Sourcify for 0xb5130f4767ab0acc579f25a76e8f9e977cb3f948: verified, name GodCoin
- value at block 26,740,000: 0.00 ETH + 1 priced token = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every route was read: none asks for fewer than four keys (home). Not run: the other routes.
- Where forged GOD can go: On Arbitrum, Arbitrum Nova and Base the other ends mint too and lock none (home).
- Another way in: 0xffa65e96 alone can name other verifiers and have any message mint (switch, run-switch), and is ECDSA too. That is fewer than the four keys the verifiers need.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added the other way in, every route and where the forged tokens can go (#7507).
