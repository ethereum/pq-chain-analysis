---
id: brbtcoftadapter-befc7d6a-dvn-mint
format: 2
title: "A retired brBTC bridge adapter is shut, but forged signatures would satisfy it"
status: confirmed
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
  project: bedrock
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
- id: "granted"
  logs: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  topic: "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d"
  topics: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x000000000000000000000000befc7d6a15cc9bf839e64a16cd43abd55dd6633d"]
  from: 23136931
  to: 23136931
  count: 1
  says: "the token gave the adapter the role at this block"
  for: [notes]
- id: "token-impl"
  storage: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000006fc60782295b8c3d83bba1324cd2ab1e77330fbe"
  says: "the token is a proxy of brBTC 0x6fc60782"
  for: [notes]
- id: "token-admin"
  storage: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000009f63269196a8828f05f2e49d1078ea7c44e7f002"
  says: "the token's proxy admin is the ProxyAdmin 0x9f632691"
  for: [notes]
- id: "proxy-admin-owner"
  call: "0x9f63269196a8828f05f2e49d1078ea7c44e7f002"
  fn: "owner()(address)"
  is: "0xaee017052df6ac002647229d58b786e380b9721a"
  says: "the ProxyAdmin's owner is the Safe 0xaee01705"
  for: [notes]
- id: "proxy-admin-safe"
  code: "0xaee017052df6ac002647229d58b786e380b9721a"
  is: "contract"
  says: "the ProxyAdmin's owner is a Safe"
  for: [notes]
- id: "proxy-admin-threshold"
  call: "0xaee017052df6ac002647229d58b786e380b9721a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that Safe needs 3 of its 5 owners"
  for: [notes]
- id: "proxy-admin-owners"
  call: "0xaee017052df6ac002647229d58b786e380b9721a"
  fn: "getOwners()(address[])"
  is: ["0xbed4c1c8d266e9b5841f7f0409d936e2fe58ee68", "0xdd77c787f2f89c71791d6630b926701f98f2e735", "0xb585db3d8142a9dfb864dcaacf33dff300bf15f8", "0x9582fb0bde9cb910bc14c1f45ae9a34e7e67791c", "0xed707d4458b4e7e746051034cae06c7367a09537"]
  says: "the owners of the ProxyAdmin's Safe"
  for: [notes]
- id: "admin-safe-owners"
  call: "0x1f3c54ec74f1a5c0bc19af04dadfa1a677231ac9"
  fn: "getOwners()(address[])"
  is: ["0x09610d4239c8f3413509202dccc7e27c6b0a47a3", "0xbed4c1c8d266e9b5841f7f0409d936e2fe58ee68", "0x2dd3ef8c37311082b8766061d0fcde3ce6c41d63", "0xda084147eee60866c5487e1f7464a5b1c559bc03"]
  says: "the four owners of the token's default admin Safe"
  for: [notes]
- id: "library"
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: "getReceiveLibrary(address,uint32)(address,bool)"
  args: ["0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d", 30377]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: "the endpoint's default receive library decides whether a message from TAC counts"
  for: [notes]
- id: "owner"
  call: "0xbefc7d6a15cc9bf839e64a16cd43abd55dd6633d"
  fn: "owner()(address)"
  is: "0x9251fd3d79522bb2243a58fff1db43e25a495aab"
  says: "the adapter's owner, which can set peers and the delegate but not grant the token's role"
  for: [notes]
- id: "owner-code"
  code: "0x9251fd3d79522bb2243a58fff1db43e25a495aab"
  is: "delegation"
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "the adapter's owner is a key with an EIP-7702 delegation"
  for: [notes]
- id: "token-name"
  call: "0x2ec37d45fcae65d9787ecf71dc85a444968f6646"
  fn: "name()(string)"
  is: "brBTC"
  says: "the token is named brBTC on chain"
  for: [project, what]
- id: "project-page"
  ref: "https://github.com/skylenet/pq-chain-analysis/blob/99cb0c8c57604e6660208dd28c8d06e3ed0a9a47/money-owners/project-pages/bedrock.md"
  says: "Bedrock's own documentation lists the Ethereum brBTC token"
  for: [project, notes]
sources:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2d47c-3413-70c1-91f8-20b9ccdb18d5, DeepSeek"
  date: 2027-01-02
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran: the adapter lost MINTER_ROLE so a delivered message is refused, the token's admin Safe 3-of-4 can grant it back, and the TAC route needs three keys across two verifiers."
  claims: "db89cd3825591cc3900928f75623fc91779893fd51a51154b40a6714668158c8"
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

LayerZero's endpoint calls lzReceive once the verifiers have confirmed a message. The adapter checks its sender for TAC (peer 0x50fa1411, eid 30377) and has the token mint (brBTCOFTAdapter.sol line 144); the token is a proxy of brBTC 0x6fc60782 (token-impl, token-admin) and mints only for holders of MINTER_ROLE (brBTC.sol line 88). The adapter was given the role at block 23,136,931 and lost it at 25,006,453 (granted, revoked), so it no longer holds it (no-mint-right) and a message from TAC that the endpoint delivers is refused (refused). The route's receive library is the endpoint's default 0xc02ab410 (library), with two required verifiers and no optional: 0x589dedbd (quorum 2) and 0xa59ba433 (quorum 1), three keys (verifiers, quorums).

Who can reopen it: the token's default admin, the Safe 0x1f3c54ec, needing 3 of its 4 owners (role-admin, admin, admin-safe, admin-safe-owners), can grant the role back in one call (grant-back; grant-back-stranger). The token's ProxyAdmin 0x9f632691 is owned by another Safe, 0xaee01705, needing 3 of its 5 owners (proxy-admin, proxy-admin-owner, proxy-admin-safe, proxy-admin-threshold, proxy-admin-owners), which could also upgrade the token. The adapter's owner 0x9251fd3d, a key with an EIP-7702 delegation (owner, owner-code), can set peers and the delegate, not grant the role. One known operator, the token's admin Safe, can grant the role back.

CCIP's pool 0x512c2ddf holds MINTER_ROLE (replacement), and its card burnminttokenpool-512c2ddf-ccip-commit-signers covers that route.

Rating: LOW by the closed-path rule (#5908) and the census's ruling on #6611: path dormant, not closed; the token's admin can give the role back, and CCIP's pool serves the token, so nobody is stranded. Forging it needs three keys across the two verifiers of the route from TAC, once the role is back (verifiers, quorums).

### Checks

- eth_getCode: 11,644 bytes; EIP-1967/1822, beacon, ZeppelinOS slots empty; not a clone; no DELEGATECALL or upgrade selector
- owner() at block 26,740,000: 0x9251fd3d79522bb2243a58fff1db43e25a495aab; Etherscan: verified, name brBTCOFTAdapter
- The token is a proxy of brBTC 0x6fc60782; its ProxyAdmin 0x9f632691 is owned by the Safe 0xaee01705
- value: $0 (0.00 ETH + 0 priced tokens); `whose` stays empty; `value.basis` `held`, as on #7305
- The token is named brBTC; Bedrock's own documentation lists this token on Ethereum (project-page, token-name)
- Peers read for every LayerZero eid at the block: TAC (30377) only
- Forging it needs three keys across the two verifiers of the route from TAC, once the role is back
- Not read: the token on TAC

### History

- 2027-01-02: scaffolded by tools/new_finding.py at block 26740000.
- 2027-01-02: filed as a dormant route for #6611: the adapter lost its minting role, and the token's admin can give it back (#5908).
- 2027-01-02: confirmed for #7440; guard, admin and proxy admin through the proxy, route read; team from Bedrock's page.
