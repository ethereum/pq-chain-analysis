---
id: indirectoftv2withfee-d8ba3a43-dvn-mint
format: 2
title: "Forged LayerZero messages mint RJV without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint RJV up to its cap; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89"
  name: "IndirectOFTV2WithFee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaa21dcd5a008d126161d2546f13aee344c3e413b"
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
  source: "0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89"
  file: "contracts/oft/fee/IndirectOFTV2WithFee.sol"
  line: 51
  has: "IMintableBurnable(innerToken).mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89"
  fn: "token()(address)"
  is: "0xa1f410f13b6007fca76833ee7eb58478d47bc5ef"
  says: "the token it mints, RJV"
  for: [what]
- id: "cap-rule"
  source: "0xa1f410f13b6007fca76833ee7eb58478d47bc5ef"
  file: "/contracts/RejuveToken.sol"
  line: 52
  has: "require((totalSupply() + amount) <= MAX_SUPPLY, \"Mint: Cannot mint more than initial supply\");"
  says: "the token mints no more than its cap"
  for: [what, evidence-3, notes]
- id: "cap"
  call: "0xa1f410f13b6007fca76833ee7eb58478d47bc5ef"
  fn: "MAX_SUPPLY()(uint256)"
  is: 1000000000000000
  says: "the cap is 1,000,000,000 RJV"
  for: [what, evidence-3, notes]
- id: "supply"
  call: "0xa1f410f13b6007fca76833ee7eb58478d47bc5ef"
  fn: "totalSupply()(uint256)"
  is: 517788273564446
  says: "the supply here is 517,788,273 RJV"
  for: [evidence-3, notes]
- id: "remote"
  call: "0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [102]
  is: "0x335095094b8bf3d435dd7bde6298ebd8499f2665d8ba3a437ae3e95a9be47dc2bf46a05723deed89"
  says: "a sender is trusted on BNB Chain"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000d8ba3a437ae3e95a9be47dc2bf46a05723deed890000000000000000000000000000000000000000000000000000000000000066"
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
  call: "0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89"
  fn: "owner()(address)"
  is: "0xaa21dcd5a008d126161d2546f13aee344c3e413b"
  says: "its owner"
  for: [justification, action, notes]
- id: "owner-safe"
  call: "0xaa21dcd5a008d126161d2546f13aee344c3e413b"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "a Safe that needs two signatures"
  for: [notes]
- id: "switch"
  call: "0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xaa21dcd5a008d126161d2546f13aee344c3e413b"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [justification, action]
- id: "switch-other"
  call: "0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89"
  data: "0xcbed8b9c000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000660000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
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
- id: home
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/05a609d482d4cddd69e1b0a92a2290fe8f55e49e/minter-homes-7458/README.md"
  says: "the other end, on BNB Chain, burns and mints RJV; it locks none"
  for: [notes]
- id: owner-list
  call: "0xaa21dcd5a008d126161d2546f13aee344c3e413b"
  fn: "getOwners()(address[])"
  is: ["0x96ee226a8f49e815b87e307c295350d07e921f4d", "0xc114d7a75b20df6222b86d552c53de754d965834", "0xb10e5a27a9f4c8efdeb1ae1b415a0fba019a609e"]
  says: "the owners of that Safe"
  for: [what, notes]
- id: owner-list-1
  code: "0x96ee226a8f49e815b87e307c295350d07e921f4d"
  is: empty
  says: "this owner is a plain ECDSA key"
  for: [what, notes]
- id: owner-list-2
  code: "0xc114d7a75b20df6222b86d552c53de754d965834"
  is: empty
  says: "this owner is a plain ECDSA key"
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
  note: "tools/verify_card.py, another model, from --prepare: RJV: four verifiers, six keys on its one route, capped at 1B; a 2-of-3 Safe can switch them; the run mints all the cap leaves; the BNB Chain end locks nothing"
  claims: "0fa6bcdb02922b8078753cb81acb64cdc6fb055f83facf5a97faa006ca3b62f6"
related: []
---

## What happens

This LayerZero v1 bridge mints RJV when a message from BNB Chain says so, up to the token's cap. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker needs six keys to mint at will, or two keys of the owner Safe, which can first switch the verifiers.

## Evidence

- [Its code](https://etherscan.io/address/0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89#code) mints whatever amount a delivered transfer states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from BNB Chain through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt), test keys in the verifiers' place mint 482,211,726 RJV, all the cap leaves; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f, which takes a packet once the app's DVNs verify it; the executor then calls commitVerification, which delivers it through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (IndirectOFTV2WithFee.sol line 51), which stops at a cap of 1,000,000,000 (RejuveToken.sol line 52), so 482,211,726 can still be minted. The route from BNB Chain needs four verifiers: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; together they need six keys. A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: the owner, a Safe that needs two of three signatures, sets the verifiers through the app's setConfig. So a shorter way in is two keys of that Safe.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 17,911 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xaa21dcd5a008d126161d2546f13aee344c3e413b
- Sourcify for 0xd8ba3a437ae3e95a9be47dc2bf46a05723deed89: verified, name IndirectOFTV2WithFee
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- BNB Chain is the only chain it trusts, among LayerZero v1's ids 101 to 419.
- Where forged RJV can go: nowhere that pays out something else. The other end, on BNB Chain, burns and mints too (home).

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by a second reader, who read every route, the shorter way in and where forged tokens can go (#7458).
