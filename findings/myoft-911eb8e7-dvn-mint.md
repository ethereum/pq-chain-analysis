---
id: myoft-911eb8e7-dvn-mint
format: 2
title: "Forged bridge messages mint wTURTLE without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x911eb8e70d2bff89c16df04af557c4de546838df"
  name: "MyOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x911eb8e70d2bff89c16df04af557c4de546838df#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0d3ef4e46ee6223ad7d97d95cb89d7fda8804f03"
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
  source: "0x911eb8e70d2bff89c16df04af557c4de546838df"
  file: "@layerzerolabs/oft-evm/contracts/OFT.sol"
  line: 85
  has: "_mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "symbol"
  call: "0x911eb8e70d2bff89c16df04af557c4de546838df"
  fn: "symbol()(string)"
  is: "wTURTLE"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0x911eb8e70d2bff89c16df04af557c4de546838df"
  fn: "totalSupply()(uint256)"
  is: 215325699355791000000000000
  says: "the supply here is 215,325,699 wTURTLE"
  for: [evidence-3, notes]
- id: "peer"
  call: "0x911eb8e70d2bff89c16df04af557c4de546838df"
  fn: "peers(uint32)(bytes32)"
  args: [30359]
  is: "0x000000000000000000000000d5fc2b122b9c085cd196d94bf83f64972371b8aa"
  says: "a sender is set for Cronos, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0x911eb8e70d2bff89c16df04af557c4de546838df", 30359]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", false]
  says: "the library that decides whether a message from Cronos counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000911eb8e70d2bff89c16df04af557c4de546838df0000000000000000000000000000000000000000000000000000000000007697"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Cronos counts with three required verifiers, no optional one"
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
- id: "delegate"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "delegates(address)(address)"
  args: ["0x911eb8e70d2bff89c16df04af557c4de546838df"]
  is: "0x1d28456f4b846dc625f30c820a58da60e08b7760"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000911eb8e70d2bff89c16df04af557c4de546838df000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076970000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1d28456f4b846dc625f30c820a58da60e08b7760"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000911eb8e70d2bff89c16df04af557c4de546838df000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c200000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000076970000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-code"
  code: "0x1d28456f4b846dc625f30c820a58da60e08b7760"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "that account is a key with an EIP-7702 delegation"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0x1d28456f4b846dc625f30c820a58da60e08b7760"
  min: 322
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0x911eb8e70d2bff89c16df04af557c4de546838df"
  fn: "owner()(address)"
  is: "0x0d3ef4e46ee6223ad7d97d95cb89d7fda8804f03"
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
- id: "home-peer"
  call: "0x911eb8e70d2bff89c16df04af557c4de546838df"
  fn: "peers(uint32)(bytes32)"
  args: [30359]
  is: "0x000000000000000000000000d5fc2b122b9c085cd196d94bf83f64972371b8aa"
  says: "the contract on Cronos that this one sends to"
  for: [what, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/8853f2d842c7bbb8f53feb86e68f061dbede18a2/minter-homes-3/README.md"
  says: "the contract on Cronos locks 215.3 million TURTLE and pays all of it out on a genuine message from here"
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
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: wTURTLE: three verifiers, five keys; the key 0x1d28456f can switch them; the run mints the supply again; Cronos's contract pays out its locked tokens"
  claims: "a84c3061f209f13179339f42aacefe2f63c44baa7fadd2f628a95a945f81eab4"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the plain key 0x1d28456f as the one switch key; switch passes from it and reverts from another; three verifiers give five keys; the one-key run mints."
  claims: "271db5b366cb367395de6739efb2e64a62d34680590f7fc0416f144d3b561f41"
related: []
---

## What happens

This LayerZero bridge mints wTURTLE on messages from Cronos. One counts once three verifiers sign it with ECDSA keys. With five keys, or the plain key 0x1d28456f, which can first switch the verifiers, a quantum attacker mints wTURTLE at will, and takes the 215.3 million TURTLE locked on Cronos.

## Evidence

- [Its code](https://etherscan.io/address/0x911eb8e70d2bff89c16df04af557c4de546838df#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Cronos through once three verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/77ba8c6f7805cfb1ff14780de4eaeb6c58e1b206/message-minters-below-7/run-1.txt), test keys in the verifiers' place mint 215,325,699 wTURTLE, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The token then checks the sender it has on file for that chain and mints at OFT.sol line 85.

A sender is set for one chain; the run uses Cronos. Who can change it: 0x1d28456f, a key with an EIP-7702 delegation that has sent 322 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 12,539 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x0d3ef4e46ee6223ad7d97d95cb89d7fda8804f03
- Sourcify for 0x911eb8e70d2bff89c16df04af557c4de546838df: verified, name MyOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the five keys the verifiers need.
- Where forged wTURTLE can go: its home contract on Cronos locks 215.3 million TURTLE and pays out to whoever sends wTURTLE home. That message is genuine, so no further key is needed (home, read on that chain on 2 January 2027). So a forger takes the originals too, not only new tokens.
- Fewest keys: one. 0x1d28456f can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who added where the forged tokens can go and another way in (#7391).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
