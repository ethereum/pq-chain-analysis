---
id: boo-32e7c8a6-dvn-mint
format: 2
title: "Forged LayerZero messages mint BOO without backing"
status: confirmed
severity: MEDIUM
justification: "Forged verifier keys mint BOO at will; a setting switches verifiers, but none resists a quantum computer."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  name: "Boo"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x099a2da6bb4f40ecaea36ad0abe32d09f98c2a0a"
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
  source: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  file: "src/Boo.sol"
  line: 50
  has: "_mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  fn: "token()(address)"
  is: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  says: "it is the token itself, BOO"
  for: [what]
- id: "wallet-rule"
  source: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  file: "src/Boo.sol"
  line: 80
  has: "require(super.balanceOf(to) + value <= maxWhale, \"TOO Token: You can't transfer more than maxWhale\");"
  says: "no wallet may hold more than maxWhale, minting included"
  for: [what, evidence-3, notes]
- id: "wallet-limit"
  call: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  fn: "maxWhale()(uint256)"
  is: 1000000000000000000000000000
  says: "that is 1,000,000,000 BOO a wallet"
  for: [what, evidence-3, notes]
- id: "supply"
  call: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  fn: "totalSupply()(uint256)"
  is: 1638553774280661000000000000
  says: "the supply here is 1,638,553,774 BOO"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [110]
  is: "0x28514bd097d5f9ecea778cc7a4ca4bac5fedb0b632e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  says: "a sender is trusted on Arbitrum"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa900000000000000000000000032e7c8a6e920a3cf224b678112ac78fdc0fb09d1000000000000000000000000000000000000000000000000000000000000006e"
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
  call: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  fn: "owner()(address)"
  is: "0x099a2da6bb4f40ecaea36ad0abe32d09f98c2a0a"
  says: "its owner"
  for: [what, evidence-2, justification, action, notes]
- id: "owner-key"
  code: "0x099a2da6bb4f40ecaea36ad0abe32d09f98c2a0a"
  is: "empty"
  says: "the owner is a plain key"
  for: [what, evidence-2, notes]
- id: "owner-sent"
  nonce: "0x099a2da6bb4f40ecaea36ad0abe32d09f98c2a0a"
  min: 67
  says: "transactions it has sent"
  for: [notes]
- id: "switch"
  call: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
  data: "0xcbed8b9c0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000006e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x099a2da6bb4f40ecaea36ad0abe32d09f98c2a0a"
  is: "0x"
  says: "the owner can set the verifiers for this route"
  for: [what, evidence-2, justification, action, notes]
- id: "switch-other"
  call: "0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1"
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
  note: "tools/verify_card.py, another model, from --prepare: Mint at Boo.sol:50 capped by maxWhale 1e9 (line 80); 4 DVNs need 6 keys on 106/110/111/184 (routes); plain-key owner's setConfig passes, others revert; run minted 1,000,000,000"
  claims: "39c7cb8cb8b24d2e5e7e231e9a9da744031352cf4d887d6b69315fc0f7f5a679"
- who: "skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint at Boo.sol:50 capped by maxWhale 1e9 (line 80); 4 DVNs need 6 keys on 106/110/111/184 (routes); plain-key owner's setConfig passes, others revert; run minted 1,000,000,000"
  claims: "210fb234788ff8b6ab31671a3a9b689d34d7d417eb166eeb5ab88c6fe4ea064c"
related: []
---

## What happens

This LayerZero v1 bridge mints BOO when a message from Arbitrum or another chain says so, up to 1,000,000,000 a wallet. Six forged verifier keys on that route are enough, or one forged key of the owner, which can switch the verifiers first. Either way a quantum attacker mints BOO at will.

## Evidence

- [Its code](https://etherscan.io/address/0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1#code) mints whatever amount a delivered transfer states.
- [One plain key](https://etherscan.io/address/0x099a2da6bb4f40ecaea36ad0abe32d09f98c2a0a) may replace the verifiers. As they stand, [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Arbitrum through once four have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt), test keys in the verifiers' place mint 1,000,000,000 BOO, the most one wallet may hold; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f, which takes a packet once the app's DVNs verify it; the executor then calls commitVerification, which delivers it through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (Boo.sol line 50); no wallet may receive more than 1,000,000,000 (Boo.sol line 80), so a forger spreads a larger mint over several wallets. The route from Arbitrum needs four verifiers: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; together they need six keys. Trusted senders are set for chains 106, 110, 111 and 184; each needs the same four verifiers, six keys. A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: the owner, a plain key that has sent 67 transactions, sets the verifiers through the app's setConfig. That is one key, fewer than the route's six (switch, refused from another account). The app pins no library of its own (routes), so it follows the endpoint's default, which LayerZero's OneSig 0xbe010a7e, five of nine, sets (lz-endpoint-owner, lz-threshold): more keys than the owner's.

Rating: that is one setting, but no verifier checks post-quantum signatures today ("A setting with nothing to switch to"): MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 18,441 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x099a2da6bb4f40ecaea36ad0abe32d09f98c2a0a
- Sourcify for 0x32e7c8a6e920a3cf224b678112ac78fdc0fb09d1: verified, name Boo
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Every LayerZero v1 chain id from 101 to 459 read for a trusted sender (routes): 106, 110, 111, 184. Runs: Arbitrum (run). Not run: the other routes, which need as many keys or more, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: confirmed by skylenet:T-01a2d4de-1099-7567-8019-90e06b12b293 (#7467): every open route read; the front names the owner's one key, which can switch the verifiers first (#7194).
