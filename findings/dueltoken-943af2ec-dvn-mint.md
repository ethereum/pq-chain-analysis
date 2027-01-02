---
id: dueltoken-943af2ec-dvn-mint
format: 2
title: "Forged LayerZero messages mint DUEL without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint DUEL at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  name: "DUELToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x943af2ece93118b973c95c2f698ee9d15002e604#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2e85dc2ced5fe2d6d9024d7b0ef2bff1c060c52b"
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Require a verifier that checks post-quantum signatures on every route, once one exists."
evidence_level: executed
checks:
- id: "mint"
  source: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  file: "contracts/lzoft/oft/v2/OFTV2.sol"
  line: 53
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  fn: "token()(address)"
  is: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  says: "it is the token itself, DUEL"
  for: [what]
- id: "supply"
  call: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  fn: "totalSupply()(uint256)"
  is: 6622116475995879000000000000
  says: "the supply here is 6,622,116,475 DUEL"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [102]
  is: "0xa1ed0bd9a4776830c5b7ba004f26427b71152ca5943af2ece93118b973c95c2f698ee9d15002e604"
  says: "a sender is trusted on BNB Chain"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x943af2ece93118b973c95c2f698ee9d15002e604"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x943af2ece93118b973c95c2f698ee9d15002e604"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000943af2ece93118b973c95c2f698ee9d15002e6040000000000000000000000000000000000000000000000000000000000000066"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from BNB Chain counts once four verifiers confirm it"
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
- id: "owner"
  call: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  fn: "owner()(address)"
  is: "0x2e85dc2ced5fe2d6d9024d7b0ef2bff1c060c52b"
  says: "its owner"
  for: [justification, action, notes]
- id: "owner-key"
  code: "0x2e85dc2ced5fe2d6d9024d7b0ef2bff1c060c52b"
  is: "empty"
  says: "the owner is a plain key"
  for: [notes]
- id: "owner-sent"
  nonce: "0x2e85dc2ced5fe2d6d9024d7b0ef2bff1c060c52b"
  min: 314
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2e85dc2ced5fe2d6d9024d7b0ef2bff1c060c52b"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x118cdaa70000000000000000000000001111111111111111111111111111111111111111"
  says: "anyone else is refused"
  for: [notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt"
  says: "the run on a fork: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/Lz1Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: remote-base
  call: "0x943af2ece93118b973c95c2f698ee9d15002e604"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [184]
  is: "0x16f1759fabbcc66d3f21eb8e4ad0d75b83a804e1943af2ece93118b973c95c2f698ee9d15002e604"
  says: "a sender is trusted on Base too"
  for: [notes]
- id: verifiers-base
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000943af2ece93118b973c95c2f698ee9d15002e60400000000000000000000000000000000000000000000000000000000000000b8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts once the same four verifiers confirm it"
  for: [notes]
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/05a609d482d4cddd69e1b0a92a2290fe8f55e49e/minter-homes-7458/README.md"
  says: "the other ends, on BNB Chain and Base, burn and mint DUEL; none locks it"
  for: [notes]
- id: stray
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000a9d1e08c7793af67e9d92fe308d5697fb81d3e43", "0x000000000000000000000000943af2ece93118b973c95c2f698ee9d15002e604"]
  from: 18970595
  to: 18970595
  min: 1
  has: "000000000000000000000000000000000000000000000000000000000026bcdb"
  says: "0xa9d1e08c sent this contract 2.54 USDC, all it holds that has a price"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: DUEL: four verifiers, six keys on each route; one plain key can switch them; the run mints the supply again; the $3 is one stray payment"
  claims: "f2bbd8a517817c5bf539a9463d55d2e7a0480aeda92bbc99be83b726b2f1720e"
related: []
---

## What happens

This LayerZero v1 bridge mints DUEL when a message from BNB Chain says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker needs six keys to mint at will, or just the owner's one, which can first switch the verifiers.

## Evidence

- [Its code](https://etherscan.io/address/0x943af2ece93118b973c95c2f698ee9d15002e604#code) mints whatever amount a delivered transfer states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt), test keys in the verifiers' place mint 6,622,116,475 DUEL, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f, which takes a packet once the app's DVNs verify it; the executor then calls commitVerification, which delivers it through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (OFTV2.sol line 53). The route from BNB Chain needs four verifiers: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; together they need six keys. A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: the owner, a plain key that has sent 314 transactions, sets the verifiers through the app's setConfig. So a shorter way in is that one key.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 19,814 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x2e85dc2ced5fe2d6d9024d7b0ef2bff1c060c52b
- Sourcify for 0x943af2ece93118b973c95c2f698ee9d15002e604: verified, name DUELToken
- value at block 26,740,000: 0.00 ETH + 1 priced token = $3
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: the route from Base, which the same four verifiers guard (remote-base, verifiers-base). A sender is also set for Ethereum's own id, 101, with the same verifiers; there is no contract at that address here.
- Where forged DUEL can go: nowhere that pays out something else. BNB Chain and Base burn and mint too (home).
- Whose money: the $3 is USDC from 0xa9d1e08c, in one payment that nothing asked for (stray). That account is not the owner, so it is read as a user's.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who read every route, the shorter way in and where forged tokens can go (#7458).
