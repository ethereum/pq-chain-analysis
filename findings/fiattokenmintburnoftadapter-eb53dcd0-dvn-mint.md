---
id: fiattokenmintburnoftadapter-eb53dcd0-dvn-mint
format: 2
title: "Forged bridge messages mint MXNB without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint tokens at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xeb53dcd00cb466f11158870a89cdaa1bea3159b3"
  name: "FiatTokenMintBurnOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeb53dcd00cb466f11158870a89cdaa1bea3159b3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xcf3783abaf4a11da1382f0c49748fa87a1b6b739"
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
  source: "0xeb53dcd00cb466f11158870a89cdaa1bea3159b3"
  file: "@layerzerolabs/oft-evm/contracts/MintBurnOFTAdapter.sol"
  line: 111
  has: "minterBurner.mint(_to, _amountLD);"
  says: "a delivered transfer mints the amount the message states"
  for: [what, evidence-1]
- id: "token"
  call: "0xeb53dcd00cb466f11158870a89cdaa1bea3159b3"
  fn: "token()(address)"
  is: "0xf197ffc28c23e0309b5559e7a166f2c6164c80aa"
  says: "the token this adapter mints"
  for: [what]
- id: "symbol"
  call: "0xf197ffc28c23e0309b5559e7a166f2c6164c80aa"
  fn: "symbol()(string)"
  is: "MXNB"
  says: "the token's symbol"
  for: [what]
- id: "supply"
  call: "0xf197ffc28c23e0309b5559e7a166f2c6164c80aa"
  fn: "totalSupply()(uint256)"
  is: 1973054184398
  says: "the supply here is 1,973,054 MXNB"
  for: [evidence-3, notes]
- id: "peer"
  call: "0xeb53dcd00cb466f11158870a89cdaa1bea3159b3"
  fn: "peers(uint32)(bytes32)"
  args: [30106]
  is: "0x000000000000000000000000be86b9f53a50dd04afb087900a85c1b11ba3c26e"
  says: "a sender is set for Avalanche, so its messages are accepted"
  for: [what, notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xeb53dcd00cb466f11158870a89cdaa1bea3159b3", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the library that decides whether a message from Avalanche counts"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000eb53dcd00cb466f11158870a89cdaa1bea3159b3000000000000000000000000000000000000000000000000000000000000759a"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Avalanche counts with four required verifiers, no optional one"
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
  args: ["0xeb53dcd00cb466f11158870a89cdaa1bea3159b3"]
  is: "0xcf3783abaf4a11da1382f0c49748fa87a1b6b739"
  says: "this account may change the verifiers"
  for: [what, justification, action]
- id: "switch"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000eb53dcd00cb466f11158870a89cdaa1bea3159b3000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xcf3783abaf4a11da1382f0c49748fa87a1b6b739"
  is: "0x"
  says: "called by that account, the endpoint takes a list of verifiers for this route"
  for: [what, justification, action]
- id: "switch-other"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  data: "0x6dbd9f90000000000000000000000000eb53dcd00cb466f11158870a89cdaa1bea3159b3000000000000000000000000c02ab410f0734efa3f14628780e6e695156024c2000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000759a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "from another account it refuses"
  for: [notes]
- id: "delegate-key"
  code: "0xcf3783abaf4a11da1382f0c49748fa87a1b6b739"
  is: "empty"
  says: "that account is a plain key"
  for: [what, notes]
- id: "delegate-sent"
  nonce: "0xcf3783abaf4a11da1382f0c49748fa87a1b6b739"
  min: 32
  says: "transactions it has sent"
  for: [notes]
- id: "owner"
  call: "0xeb53dcd00cb466f11158870a89cdaa1bea3159b3"
  fn: "owner()(address)"
  is: "0xcf3783abaf4a11da1382f0c49748fa87a1b6b739"
  says: "the owner, who sets the senders and the delegate"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt"
  says: "the run on a fork: minted with test keys, and refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/MintersBelow2.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: "home"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/d130515743b22f79ae1f9d187b0d36dbf94774ed/minter-homes/README.md"
  says: "no contract on the other chains that were read locks MXNB: each burns and mints"
  for: [notes]
- id: "cap"
  call: "0xf197ffc28c23e0309b5559e7a166f2c6164c80aa"
  fn: "minterAllowance(address)(uint256)"
  args: ["0xeb53dcd00cb466f11158870a89cdaa1bea3159b3"]
  is: 99996818664405611
  says: "the token lets this adapter mint 99,996,818,664 MXNB more, a cap its team set"
  for: [what, notes]
- id: "cap-setter"
  call: "0xf197ffc28c23e0309b5559e7a166f2c6164c80aa"
  fn: "masterMinter()(address)"
  is: "0xcf3783abaf4a11da1382f0c49748fa87a1b6b739"
  says: "the account that sets that cap is the delegate's"
  for: [notes]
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
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MXNB: four verifiers, six keys; the key 0xcf3783ab can switch them and sets the mint cap; the run mints the supply again; no peer locks tokens"
  claims: "e0da1221c81de1c74d4b4bf127aa49e0c27d2b1fa45c35ac58219a05096fe292"
- who: "skylenet:T-01a2d574-8f2e-76a5-99cd-7219541d6875, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Front names the owner's plain key 0xcf3783ab as the one switch key; switch passes from it and reverts from another; four verifiers give six keys; the one-key run mints."
  claims: "8d100970c57a8e58b782e05a03b0867325809a7a227ec8e3df57d3aa853c7015"
related: []
---

## What happens

This LayerZero bridge mints MXNB on messages from Avalanche. One counts once four verifiers sign it with ECDSA keys. With six keys, or just its owner's plain key, which can first switch the verifiers, a quantum attacker mints up to 100 billion MXNB, the cap its team set.

## Evidence

- [Its code](https://etherscan.io/address/0xeb53dcd00cb466f11158870a89cdaa1bea3159b3#code) mints whatever amount a delivered message states.
- [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) lets a message from Avalanche through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/352375a88505867ab8b52dfebfbc219c88d8a07a/message-minters-below-6/run-1.txt), test keys in the verifiers' place mint 1,973,054 MXNB, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The LayerZero endpoint delivers a message once the receive library has the approvals the settings ask for. The adapter then checks the sender it has on file for that chain and mints at MintBurnOFTAdapter.sol line 111.

Peers are set for 5 chains; the run uses Avalanche. Who can change it: 0xcf3783ab, a plain account that has sent 32 transactions, sets the verifiers.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 11,274 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xcf3783abaf4a11da1382f0c49748fa87a1b6b739
- Etherscan for 0xeb53dcd00cb466f11158870a89cdaa1bea3159b3: verified, name FiatTokenMintBurnOFTAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. The run minted the supply again; what the tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the other routes, and a pause by the team.
- A shorter way in: the account's own key can name other verifiers at once (switch), and is ECDSA too. That is fewer than the six keys the verifiers need.
- Where forged MXNB can go: nowhere that pays out something else. On Avalanche, Polygon, Arbitrum, Base and Arc the other ends burn and mint too, and hold none locked (home).
- The cap: the token lets this adapter mint 99,996,818,664 MXNB more, about 50,000 times the supply here. Its setter is the same account, 0xcf3783ab (cap, cap-setter). The issuer may pay out MXNB off chain; that was not read.
- Fewest keys: one. 0xcf3783ab owns this contract and can switch the verifiers, name itself and have any message mint (switch, run-one-key).

### History

- 2027-01-01: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-01: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-01: confirmed by a second reader, who added where the forged tokens can go and the shorter way in (#7379).
- 2027-01-02: the front names the one key that can switch the verifiers (#7194).
