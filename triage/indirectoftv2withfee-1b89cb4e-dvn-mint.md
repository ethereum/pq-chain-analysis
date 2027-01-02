---
id: indirectoftv2withfee-1b89cb4e-dvn-mint
format: 2
title: "Forged LayerZero messages mint SKYA without backing"
status: candidate
severity: MEDIUM
justification: "Forged verifier keys mint SKYA at will; the adapter's owner is renounced, but SKYA's Safe can take its mint right."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x1b89cb4e324af944383d70074527c6751caed01b"
  name: "IndirectOFTV2WithFee"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b89cb4e324af944383d70074527c6751caed01b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have SKYA's Safe give the mint right to new post-quantum adapters on both chains, then revoke this one; revoking alone strands SKYA."
evidence_level: executed
checks:
- id: "mint"
  source: "0x1b89cb4e324af944383d70074527c6751caed01b"
  file: "contracts/oft/fee/IndirectOFTV2WithFee.sol"
  line: 51
  has: "IMintableBurnable(innerToken).mint(_toAddress, _amount);"
  says: "a delivered transfer mints the amount it states"
  for: [what, evidence-1]
- id: "token"
  call: "0x1b89cb4e324af944383d70074527c6751caed01b"
  fn: "token()(address)"
  is: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  says: "the token it mints, SKYA"
  for: [what]
- id: "supply"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  fn: "totalSupply()(uint256)"
  is: 339539075693323552482140441
  says: "the supply here is 339,539,075 SKYA"
  for: [evidence-3, notes]
- id: "remote"
  call: "0x1b89cb4e324af944383d70074527c6751caed01b"
  fn: "trustedRemoteLookup(uint16)(bytes)"
  args: [184]
  is: "0x90ed8f1dc86388f14b64ba8fb4bbd23099f182401b89cb4e324af944383d70074527c6751caed01b"
  says: "a sender is trusted on Base"
  for: [what, notes]
- id: "receive-version"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveVersion(address)(uint16)"
  args: ["0x1b89cb4e324af944383d70074527c6751caed01b"]
  is: 5
  says: "the app receives through library version 5"
  for: [evidence-2, notes]
- id: "library"
  call: "0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675"
  fn: "getReceiveLibraryAddress(address)(address)"
  args: ["0x1b89cb4e324af944383d70074527c6751caed01b"]
  is: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  says: "that is ReceiveUln301, which counts LayerZero v2's verifiers"
  for: [evidence-2, notes]
- id: "verifiers"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x43ea4fa90000000000000000000000001b89cb4e324af944383d70074527c6751caed01b00000000000000000000000000000000000000000000000000000000000000b8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from Base counts once four verifiers confirm it"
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
  call: "0x1b89cb4e324af944383d70074527c6751caed01b"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "its owner: none, ownership was renounced"
  for: [justification, action, notes]
- id: "app-config"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x39e3f9380000000000000000000000001b89cb4e324af944383d70074527c6751caed01b00000000000000000000000000000000000000000000000000000000000000b8"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the app set no verifiers of its own, so the route follows the library's default"
  for: [justification, action, notes]
- id: "library-owner"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  fn: "owner()(address)"
  is: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  says: "the owner of LayerZero's library, who sets the default"
  for: [justification, action, notes]
- id: "default-switch"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x29460b0b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0xbe010a7e3686fdf65e93344ab664d065a0b02478"
  is: "0x"
  says: "called by that owner, a new default for Base is set"
  for: [justification, action]
- id: "default-switch-other"
  call: "0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc"
  data: "0x29460b0b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000b80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000004000000000000000000000000380275805876ff19055ea900cdb2b46a94ecf20d000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a4fe5a5b9a846458a70cd0748228aed3bf65c2cd000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000204f776e61626c653a2063616c6c6572206973206e6f7420746865206f776e6572"
  says: "anyone else is refused"
  for: [notes]
- id: "token-minter"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x1b89cb4e324af944383d70074527c6751caed01b"]
  is: true
  says: "SKYA's token lets the adapter mint: it holds MINTER_ROLE"
  for: [what, justification, action, notes]
- id: "minter-admin"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the default admin role governs MINTER_ROLE"
  for: [justification, action, notes]
- id: "revoke-rule"
  source: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  file: "@openzeppelin/contracts/access/AccessControl.sol"
  line: 159
  has: "function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {"
  says: "a role's admin can revoke it"
  for: [justification, action, notes]
- id: "token-admin"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x68789e65b2439d51481f24e8c35f5d68e898cb56"]
  is: true
  says: "the Safe 0x68789e65 holds the token's default admin role"
  for: [justification, action, notes]
- id: "revoke"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  data: "0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001b89cb4e324af944383d70074527c6751caed01b"
  from: "0x68789e65b2439d51481f24e8c35f5d68e898cb56"
  is: "0x"
  says: "called by that Safe, the token takes the adapter's minter role away"
  for: [justification, action]
- id: "revoke-other"
  call: "0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9"
  data: "0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000001b89cb4e324af944383d70074527c6751caed01b"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "anyone else is refused"
  for: [notes]
- id: "safe-threshold"
  call: "0x68789e65b2439d51481f24e8c35f5d68e898cb56"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe acts on three signatures"
  for: [action, notes]
- id: "safe-owners"
  call: "0x68789e65b2439d51481f24e8c35f5d68e898cb56"
  fn: "getOwners()(address[])"
  is: ["0x0449613458f8fafeee98c9d6d8f62b8a4046f613", "0x15a55eeaacc84e788d59e334e0ff2359cba0eebe", "0xca77dc764f396421a80049ac33f3a811d893dcf1", "0xd22b7e4b96dc83f85350020370c17467761e95c3", "0x469e997e4a70ffc6279d466031062c92ed682e9d"]
  says: "of its five owners"
  for: [action, notes]
- id: "base-peer"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/928dc6a35e45c59cb38a6bf692c42ffcbb704939/skya-base/README.md"
  says: "on Base, the peer's owner is zero, and the same Safe holds SKYA's admin role while the peer holds its minter role"
  for: [action, notes]
- id: "run"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt"
  says: "the run on a fork: minted with test keys, refused with one verifier missing"
  for: [what, evidence-3, justification, notes]
- id: "run-test"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/Lz1Minters.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This LayerZero v1 bridge mints SKYA when a message from Base says so. The message counts once four verifiers have signed it with ECDSA keys. A quantum attacker who recovers six keys mints SKYA at will.

## Evidence

- [Its code](https://etherscan.io/address/0x1b89cb4e324af944383d70074527c6751caed01b#code) mints whatever amount a delivered transfer states.
- [LayerZero's library](https://etherscan.io/address/0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc#readContract) lets a message from Base through once four verifiers have signed it.
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/935e7e3a862bf13cd43b7e0665218e4aa88f6601/lz1-minters/run-1.txt), test keys in the verifiers' place mint 339,539,075 SKYA, the whole supply here again; one verifier short, the message is refused.

## Reviewer notes

### Mechanism

The app is on LayerZero v1's endpoint 0x66a71dce with receive library version 5, ReceiveUln301 0x245b6e8f, which takes a packet once the app's DVNs verify it; the executor then calls commitVerification, which delivers it through the v1 endpoint. The app checks the sender it trusts for the chain, and its credit mints through the token (IndirectOFTV2WithFee.sol line 51). The route from Base needs four verifiers: 0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; together they need six keys. A failed credit would be stored by the non-blocking app rather than revert.

Who can change it: nobody can switch the adapter's verifiers: its ownership is renounced and it set none of its own, so the route follows ReceiveUln301's default, which the library's owner 0xbe010a7e can change (simulated); that is shared infrastructure, no fix. But SKYA's token, which trusts the adapter with MINTER_ROLE, has its own admin: the Safe 0x68789e65 (3 of 5 owners) can revoke that role (simulated). Revoking alone would strand the SKYA bridged to Base, so the fix is a move: new adapters with their own verification on both chains, given the role and peered, then the old pair revoked. On Base the peer 0x90ed8f1d also has no owner, and the same Safe holds SKYA's admin role there (base-peer).

Rating: one team can do it, a new deployment plus settings by the owner of the contract that trusts the adapter: MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 17,911 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0x1b89cb4e324af944383d70074527c6751caed01b: verified, name IndirectOFTV2WithFee
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- `value.usd` is what the contract itself holds. What the minted tokens would sell for was not measured.
- Refused in the run: the same message with one verifier missing.
- Not run: other routes, and a pause by the team.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: found in the list of contracts that minted on a message from another chain (#209, #6611); judgment, checks and run written.
- 2027-01-02: #7451 read the adapter's zero owner as a plain key; corrected to the zero address and LayerZero's default (parithosh, 8300971964).
- 2027-01-02: MEDIUM kept, step 2: the token's Safe can move the mint right (census 2027-01-02).
