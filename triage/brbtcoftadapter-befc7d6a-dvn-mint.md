---
id: brbtcoftadapter-befc7d6a-dvn-mint
format: 2
title: "A retired brBTC bridge adapter is shut, but forged signatures would satisfy it"
status: candidate
severity: LOW
justification: "The token took back its minting role, so every message fails; only its admin, a Safe, can give it back."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d"
  name: "brBTCOFTAdapter"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x9251fd3d79522bb2243a58fff1db43e25a495aab"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Never give this adapter the minting role again; CCIP's pool 0x512c2ddf bridges brBTC instead."
evidence_level: onchain
checks:
- id: "mint"
  source: "0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d"
  file: "contracts/brBTCOFTAdapter.sol"
  line: 144
  has: "innerToken.mint(_to, _amountLD);"
  says: "a delivered message has the token mint the amount it states"
  for: [what]
- id: "token"
  call: "0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d"
  fn: "token()(address)"
  is: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  says: "the token it would mint, brBTC"
  for: [what]
- id: "mint-rule"
  source: "0x6fc60782295b8c3d83bba1324cd2ab1e77330fbe"
  file: "contracts/brBTC.sol"
  line: 88
  has: "function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {"
  says: "the token mints only for holders of MINTER_ROLE"
  for: [what, notes]
- id: "no-mint-right"
  call: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d"]
  is: false
  says: "the adapter no longer holds that role"
  for: [what, evidence-1, justification]
- id: "revoked"
  logs: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  topic: "0xf6391f5c32d9c69d2a47ea670b442974b53935d1edc7fd64eb21e047a839171b"
  topics: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x000000000000000000000000befc7d6a15cc9bf839e64a16cd43abd55dd6633d"]
  from: 25006453
  to: 25006453
  count: 1
  says: "the role was taken from the adapter at this block"
  for: [evidence-1, notes]
- id: "refused"
  call: "0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d"
  data: "0x13137d6500000000000000000000000000000000000000000000000000000000000076a900000000000000000000000050fa1411201e2ac0361fb893e903b80f141b81900000000000000000000000000000000000000000000000000000000000000001111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000beef00000000000027100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1a44076050125825900e736c501f859c50fe728c"
  reverts_with: "0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000094416363657373436f6e74726f6c3a206163636f756e7420307862656663376436613135636339626638333965363461313663643433616264353564643636333364206973206d697373696e6720726f6c6520307839663264663066656432633737363438646535383630613463633530386364303831386338356238623861316162346365656566386439383163383935366136000000000000000000000000"
  says: "a message from TAC that the endpoint delivers is refused"
  for: [what, evidence-1, notes]
- id: "peer"
  call: "0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d"
  fn: "peers(uint32)(bytes32)"
  args: [30377]
  is: "0x00000000000000000000000050fa1411201e2ac0361fb893e903b80f141b8190"
  says: "a sender is still set for TAC"
  for: [notes]
- id: "role-admin"
  call: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the default admin grants that role"
  for: [notes]
- id: "admin"
  call: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x1f3c54ec74f1a5c0bc19af04dadfa1a677231ac9"]
  is: true
  says: "this Safe is a default admin of the token"
  for: [justification, notes]
- id: "admin-safe"
  call: "0x1f3c54ec74f1a5c0bc19af04dadfa1a677231ac9"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "a Safe that needs three signatures"
  for: [notes]
- id: "grant-back"
  call: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000befc7d6a15cc9bf839e64a16cd43abd55dd6633d"
  from: "0x1f3c54ec74f1a5c0bc19af04dadfa1a677231ac9"
  is: "0x"
  says: "the admin can give the role back"
  for: [justification, action, notes]
- id: "grant-back-stranger"
  call: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  data: "0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000befc7d6a15cc9bf839e64a16cd43abd55dd6633d"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000094416363657373436f6e74726f6c3a206163636f756e7420307831313131313131313131313131313131313131313131313131313131313131313131313131313131206973206d697373696e6720726f6c6520307830303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030303030000000000000000000000000"
  says: "anyone else is refused"
  for: [notes]
- id: "replacement"
  call: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x512c2ddf5f7f48a6c44cff73cd8d7edec5e6b0d8"]
  is: true
  says: "CCIP's pool holds the role"
  for: [what, evidence-3, action, notes]
- id: "verifiers"
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  data: "0x43ea4fa9000000000000000000000000befc7d6a15cc9bf839e64a16cd43abd55dd6633d00000000000000000000000000000000000000000000000000000000000076a9"
  is: "0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba50000000000000000000000000000000000000000000000000000000000000000"
  says: "a message from TAC would count once two verifiers confirm it"
  for: [what, evidence-2]
- id: "quorum-589dedbd"
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: "quorum()(uint64)"
  is: 2
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
- id: "quorum-a59ba433"
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: "quorum()(uint64)"
  is: 1
  says: "signatures this verifier needs of its own ECDSA signers"
  for: [what, evidence-2]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This LayerZero adapter minted brBTC on messages from TAC. A message counts once two verifiers sign it with ECDSA keys, which a quantum attacker can forge. The token took back its minting role, so every message fails. CCIP's pool now mints brBTC.

## Evidence

- [The token](https://etherscan.io/address/0x2ec37d45fcae65d9787ecf71dc85a444968f6646#readContract) no longer lets [the adapter](https://etherscan.io/address/0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d#readContract) mint, so a delivered message is refused.
- A message from TAC would need two verifiers, [LayerZero's library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) says, each counting ECDSA signatures.
- [CCIP's pool](https://etherscan.io/address/0x512c2ddf5f7f48a6c44cff73cd8d7edec5e6b0d8#readContract) may mint brBTC, and its own card covers that route.

## Reviewer notes

### Mechanism

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The adapter checks its sender for TAC and has the token mint (brBTCOFTAdapter.sol line 144); the token mints only for holders of MINTER_ROLE (brBTC.sol line 88). The adapter was given the role at block 23,136,931 and lost it at block 25,006,453. A default admin of the token, the Safe 0x1f3c54ec (three of four), can grant it again, and the route would then be open to a message whose verifiers are forged.

Rating: LOW by the closed-path rule (#5908): the path is shut, one known operator can reopen it, and CCIP's pool (0x512c2ddf, card burnminttokenpool-512c2ddf-ccip-commit-signers) serves the token.

### Checks

- eth_getCode at block 26,740,000: 11,644 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,740,000: 0x9251fd3d79522bb2243a58fff1db43e25a495aab
- Etherscan for 0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d: verified, name brBTCOFTAdapter
- value at block 26,740,000: 0.00 ETH + 0 priced tokens = $0
- Forging it needs three keys across the two verifiers of the route from TAC, once the role is back.
- Not read: the token on TAC.

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed as a dormant route for #6611: the adapter lost its minting role, and the token's admin can give it back (#5908).
