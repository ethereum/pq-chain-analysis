---
id: flowmintburnoftadapter-c1b45896-dvn-mint
format: 2
title: "Forged bridge messages mint WFLOW without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc1b45896b5fc9422a8f779653808297bb4f546f9"
  name: "FlowMintBurnOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc1b45896b5fc9422a8f779653808297bb4f546f9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe975e6acd49c1870c4c4e9dff07c75f3b0cfbf8a"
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
  source: "0xc1b45896b5fc9422a8f779653808297bb4f546f9"
  file: "@layerzerolabs/oft-evm/contracts/MintBurnOFTAdapter.sol"
  line: 111
  has: "minterBurner.mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0xc1b45896b5fc9422a8f779653808297bb4f546f9"
  fn: "token()(address)"
  is: "0x5c147e74d63b1d31aa3fd78eb229b65161983b2b"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0x5c147e74d63b1d31aa3fd78eb229b65161983b2b"
  fn: "symbol()(string)"
  is: "WFLOW"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x5c147e74d63b1d31aa3fd78eb229b65161983b2b"
  fn: "totalSupply()(uint256)"
  is: 2905181240109000000000000
  says: "the supply here is 2,905,181 WFLOW"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xc1b45896b5fc9422a8f779653808297bb4f546f9"
  fn: "peers(uint32)(bytes32)"
  args: [30336]
  is: "0x000000000000000000000000d296588850bee2770136464ffdddd78c32f2a07c"
  says: "a sender is set for Flow, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xc1b45896b5fc9422a8f779653808297bb4f546f9", 30336]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Flow counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000c1b45896b5fc9422a8f779653808297bb4f546f90000000000000000000000000000000000000000000000000000000000007680"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Flow counts with three required verifiers, no optional one"
  for: [what, evidence-2, justification]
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
  args: ["0xc1b45896b5fc9422a8f779653808297bb4f546f9"]
  is: "0xe975e6acd49c1870c4c4e9dff07c75f3b0cfbf8a"
  says: "this account may change the verifiers"
  for: [justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c1b45896b5fc9422a8f779653808297bb4f546f9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe975e6acd49c1870c4c4e9dff07c75f3b0cfbf8a"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000c1b45896b5fc9422a8f779653808297bb4f546f9000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076800000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0xe975e6acd49c1870c4c4e9dff07c75f3b0cfbf8a"
  is: "contract"
  says: "that account is a contract"
  for: [notes]
- id: "delegate-threshold"
  call: "0xe975e6acd49c1870c4c4e9dff07c75f3b0cfbf8a"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "it is a Safe that needs 2 of its 3 owners"
  for: [notes]
- id: "owner"
  call: "0xc1b45896b5fc9422a8f779653808297bb4f546f9"
  fn: "owner()(address)"
  is: "0xe975e6acd49c1870c4c4e9dff07c75f3b0cfbf8a"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/MintersBelow3.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "delegate-owners"
  call: "0xe975e6acd49c1870c4c4e9dff07c75f3b0cfbf8a"
  fn: "getOwners()(address[])"
  is: ["0xc5c08a8bda188e3bb76f94fa0f6b9836232e1140", "0xcba72f6742c610576d2a40f1d2795e44057ad713", "0xdafe8210b136d48d3e6828b6602a2fb63e4eba3c"]
  says: "the owners of that Safe"
  for: [notes]
- id: "delegate-owner-1"
  code: "0xc5c08a8bda188e3bb76f94fa0f6b9836232e1140"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-2"
  code: "0xcba72f6742c610576d2a40f1d2795e44057ad713"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "delegate-owner-3"
  code: "0xdafe8210b136d48d3e6828b6602a2fb63e4eba3c"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [notes]
- id: "home-peer"
  call: "0xc1b45896b5fc9422a8f779653808297bb4f546f9"
  fn: "peers(uint32)(bytes32)"
  args: [30336]
  is: "0x000000000000000000000000d296588850bee2770136464ffdddd78c32f2a07c"
  says: "the contract on Flow that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8853f2d842c7bbb8f53feb86e68f061dbede18a2/minter-homes-3/README.md"
  says: "the contract on Flow locks 2.9 million FLOW and pays all of it out on a genuine message from here"
  for: [what, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: WFLOW: three verifiers, four keys; a 2-of-3 Safe of keys can switch them; the run mints the supply again; Flow's contract pays out its locked coins"
  claims: "f6312838b08df51c9595504ff13a7610135d6592f58ea89fbecbea49c08f9bd1"
related: []
---

## What happens

This contract is the LayerZero bridge of WFLOW: it mints WFLOW when a message from Flow says so. The message counts once three verifiers have signed it with ECDSA keys. A quantum attacker who recovers four keys mints WFLOW at will. Sent home to Flow, they release the 2.9 million FLOW locked there.

## Evidence

- [Its code](https://etherscan.io/address/0xc1b45896b5fc9422a8f779653808297bb4f546f9#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Flow through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt), test keys in the verifiers' place mint 2,905,181 WFLOW, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at MintBurnOFTAdapter.sol line 111.

A sender is set for one chain; the run uses Flow. Who can change it: 0xe975e6ac, a Safe that needs 2 of 3 owners, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 11,510 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xe975e6acd49c1870c4c4e9dff07c75f3b0cfbf8a
- Sourcify for 0xc1b45896b5fc9422a8f779653808297bb4f546f9: verified, name FlowMintBurnOFTAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: two keys of that Safe can name other verifiers at once (switch), and are ECDSA too. That is fewer than the four keys the verifiers need.
- Where forged WFLOW can go: its home contract on Flow locks 2.9 million FLOW and pays out to whoever sends WFLOW home. That message is genuine, so no further key is needed (home, read on that chain on 2 January 2027). So a forger takes the originals too, not only new tokens.

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added where the forged tokens can go and another way in (#7391).
