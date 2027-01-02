---
id: tokenoft-580e933d-dvn-mint
format: 2
title: "Forged LayerZero messages mint GSWIFT without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint GSWIFT at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x580e933d90091b9ce380740e3a4a39c67eb85b4c"
  name: "TokenOFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x580e933d90091b9ce380740e3a4a39c67eb85b4c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xea64d0cbea417b6fb8bafc32165b9ac2bdb74aad"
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
  source: "0x580e933d90091b9ce380740e3a4a39c67eb85b4c"
  file: "@layerzerolabs/solidity-examples/contracts/token/oft/OFT.sol"
  line: 34
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x580e933d90091b9ce380740e3a4a39c67eb85b4c"
  fn: "token()(address)"
  is: "0x580e933d90091b9ce380740e3a4a39c67eb85b4c"
  says: "it is the token itself, GSWIFT"
  for: [what]
- id: "supply"
  call: "0x580e933d90091b9ce380740e3a4a39c67eb85b4c"
  fn: "totalSupply()(uint256)"
  is: 68627764301469450863474286
  says: "the supply here is 68,627,764 GSWIFT"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x580e933d90091b9ce380740e3a4a39c67eb85b4c"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [110]
  is: "0xbdfdb3665c7d8374d86d54203e31f5c46c9f1712580e933d90091b9ce380740e3a4a39c67eb85b4c"
  says: "a sender is trusted on Arbitrum"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x580e933d90091b9ce380740e3a4a39c67eb85b4c"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x580e933d90091b9ce380740e3a4a39c67eb85b4c"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa9000000000000000000000000580e933d90091b9ce380740e3a4a39c67eb85b4c000000000000000000000000000000000000000000000000000000000000006e"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Arbitrum counts once four verifiers confirm it"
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
  call: "0x580e933d90091b9ce380740e3a4a39c67eb85b4c"
  fn: "owner()(address)"
  is: "0xea64d0cbea417b6fb8bafc32165b9ac2bdb74aad"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0xea64d0cbea417b6fb8bafc32165b9ac2bdb74aad"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0xea64d0cbea417b6fb8bafc32165b9ac2bdb74aad"
  min: 5
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0x580e933d90091b9ce380740e3a4a39c67eb85b4c"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xea64d0cbea417b6fb8bafc32165b9ac2bdb74aad"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x580e933d90091b9ce380740e3a4a39c67eb85b4c"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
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
- id: "routes"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/routes.txt"
  says: "every chain with a trusted sender, the verifiers each needs and their keys"
  for: [what, notes]
- id: "routes-script"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c264fa4bb38269feab18af09849a1d948adf6119/minter-routes-7467/lz1routes.py"
  says: "the script that read them"
  for: [notes]
- id: "lz-endpoint-owner"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "LayerZero's OneSig owns the endpoint, which sets the default library version"
  for: [notes]
- id: "lz-threshold"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "threshold()(uint256)"
  is: 5
  says: "it acts on five of its signers' signatures"
  for: [notes]
- id: "lz-signers"
  call: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  fn: "totalSigners()(uint256)"
  is: 9
  says: "it has nine signers"
  for: [notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Arbitrum (110), its only trusted route, needs four DVNs of quorum 2+2+1+1=6; run-1 test_580e933d mints 68,627,764 and is refused one short; plain-key owner's setConfig passes"
  claims: "61652aeac5fdcbfd4693ddf69f8408e9b17f60d7e4436d997558798ba47700cf"
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Arbitrum (110), its only trusted route, needs four DVNs of quorum 2+2+1+1=6; run-1 test_580e933d mints 68,627,764 and is refused one short; plain-key owner's setConfig passes"
  claims: "49dd887ca780382f98783b42706b1424d80b52c86b83e9c74cc405c59d4101cc"
related: []
---

## What happens

This LayerZero v1 bridge mints GSWIFT when a message from Arbitrum says so. Six forged verifier keys on that route are enough, or one forged key of the owner, which can switch the verifiers first. Either way a quantum attacker mints GSWIFT at will.

## Evidence

- [Its code](https://etherscan.io/address/0x580e933d90091b9ce380740e3a4a39c67eb85b4c#code) mints whatever amount a delivered transfer states.
- [One plain key](https://etherscan.io/address/0xea64d0cbea417b6fb8bafc32165b9ac2bdb74aad) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Arbitrum through once four have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt), test keys in the verifiers' place mint 68,627,764 GSWIFT, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f, which takes a packet once the app's DVNs verify it; the executor then calls commitVerification, which delivers it through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (OFT.sol line 34). The route from Arbitrum needs four verifiers: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; together they need six keys. A trusted sender is set for one chain only, Arbitrum (110). A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: the owner, a plain key that has sent 5 transactions, sets the verifiers through the app's setConfig. That is one key, fewer than the route's six (switch, refused from another account). The app pins no library of its own (routes), so it follows the endpoint's default, which LayerZero's OneSig 0xbe010a7e, five of nine, sets (lz-endpoint-owner, lz-threshold): more keys than the owner's.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 23,054 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0xea64d0cbea417b6fb8bafc32165b9ac2bdb74aad
- Sourcify for 0x580e933d90091b9ce380740e3a4a39c67eb85b4c: verified, name TokenOFT
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 110. Runs: Arbitrum (run). Not run: the other routes, which need as many keys or more, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293 (#7467): every open route read; the front names the owner's one key, which can switch the verifiers first (#7194).
