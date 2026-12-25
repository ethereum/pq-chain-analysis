---
id: phoenixnfts-6550918a-signer-key
format: 2
title: "Phoenix NFT bridge unlocks NFTs on one operator's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged operator key mints or unlocks bridged NFTs; the admin can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6550918a5049ad5b9b94448d4320c75eb0664f21"
  name: "PhoenixNFTs"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6550918a5049ad5b9b94448d4320c75eb0664f21#code
  proxy_of: "0x54862e3633a46160269927ea00459bdd74ebcbb8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x96ff94c48f1bea6c9bc976bebd5d9a8e8705e781"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check a post-quantum signature on each request."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x54862e3633a46160269927ea00459bdd74ebcbb8"
  file: "contracts/PaniniNfts/PaniniNFTs.sol"
  line: 404
  has: "address signer = ECDSA.recover(digest, signature);"
  says: "the request's signer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "role"
  source: "0x54862e3633a46160269927ea00459bdd74ebcbb8"
  file: "contracts/PaniniNfts/PaniniNFTs.sol"
  line: 405
  has: "return hasRole(PANINI_NFT_OPERATOR, signer);"
  says: "the recovered address must hold the operator role"
  for:
  - evidence-1
  - what
- id: "lock"
  source: "0x54862e3633a46160269927ea00459bdd74ebcbb8"
  file: "contracts/PaniniNfts/PaniniNFTs.sol"
  line: 383
  has: "require(_verifySignature(message, signature), \"Invalid signature\");"
  says: "batchLockNFT locks tokens only on a valid operator signature"
  for:
  - evidence-2
- id: "escrow"
  call: "0x6550918a5049ad5b9b94448d4320c75eb0664f21"
  fn: "ownerOf(uint256)(address)"
  args: ["17599068411515310560"]
  is: "0x6550918a5049ad5b9b94448d4320c75eb0664f21"
  says: "the contract holds the locked token in escrow"
  for:
  - evidence-2
- id: "locktx"
  tx: "0x17485df034f6c34e24d47d80475775a5f6fabb1706b8d54fbe693848716efd95"
  to: "0x6550918a5049ad5b9b94448d4320c75eb0664f21"
  ok: true
  says: "a batchLockNFT call with an operator signature succeeded"
  for:
  - evidence-2
- id: "mintunlock"
  source: "0x54862e3633a46160269927ea00459bdd74ebcbb8"
  file: "contracts/PaniniNfts/PaniniNFTs.sol"
  line: 331
  has: "require(_verifySignature(message, signature), \"Invalid signature\");"
  says: "batchMintOrUnlock mints or releases escrowed tokens only on a valid operator signature"
  for:
  - what
- id: "opkey"
  call: "0x6550918a5049ad5b9b94448d4320c75eb0664f21"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x5882ac34a46e8cd6364ca6d73e8172b2400f76c376ecf6be82f328d5ed3fa197", "0x7fa859b1e10782ae660154f9e6b62df8e2561476"]
  is: true
  says: "0x7fa8...1476 holds the operator role"
  for:
  - what
- id: "safeadmin"
  call: "0x6550918a5049ad5b9b94448d4320c75eb0664f21"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x66e15875d1bc349d26cc1ab45a547d03383202d7"]
  is: true
  says: "the owner Safe holds the default admin role"
  for:
  - justification
  - action
- id: "safever"
  call: "0x66e15875d1bc349d26cc1ab45a547d03383202d7"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the admin is a Safe needing 3 signatures"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x6550918a5049ad5b9b94448d4320c75eb0664f21"
  fn: "owner()(address)"
  is: "0x66e15875d1bc349d26cc1ab45a547d03383202d7"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature recovers with ECDSA (404) and requires PANINI_NFT_OPERATOR (405); it holds an escrowed token; the admin is a 3-of-5 Safe that also owns the ProxyAdmin"
  claims: "01c264db8e507f5bf3efc5620dbdee44cf6e7b8fe3d3ff90496f03f98f95dcc5"
related:
- phoenixnfts-6550918a-rotate-signer-before-migrating
---

## What happens

This contract mints or unlocks NFTs that come back from another chain when an operator key has signed the request with ECDSA. A quantum attacker who derives an operator key can take the locked NFTs and mint others.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x54862e3633a46160269927ea00459bdd74ebcbb8#code) recovers the signer with ECDSA and accepts it only if it holds the operator role.
- A [lock request](https://etherscan.io/tx/0x17485df034f6c34e24d47d80475775a5f6fabb1706b8d54fbe693848716efd95) signed by the operator key went through; the contract still holds that NFT.

## Reviewer notes

### Mechanism

The operator role's admin is DEFAULT_ADMIN_ROLE, held by the owner Safe (3 of 5, version 1.4.1), which can grant and revoke it with grantRole/revokeRole. Transfers pass through whenNotPaused (paused is false; pause() is callable by PANINI_NFT_MANAGER holders, the Safe and the operator key) and the default Limit Break transfer validator 0x721c...e947, whose validateTransfer returns without revert for an unlock and for a lock of the escrowed token, called from this proxy. A direct alternative exists only for minting: an operator can call batchMint/safeMint itself, but isMintingEnabled is false (the owner can set it with updateMintStatus). Escrowed tokens leave only by a signed unlock or a proxy upgrade by the ProxyAdmin, whose owner is the same Safe. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,166 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x54862e3633a46160269927ea00459bdd74ebcbb8
- EIP-1967 admin slot at block 26,700,000: 0x96ff94c48f1bea6c9bc976bebd5d9a8e8705e781
- Sourcify and Etherscan (a Similar Match only) for 0x6550918a5049ad5b9b94448d4320c75eb0664f21: not verified; Etherscan shows only a Similar Match of 0x74308cbcbdd369fecc6d0adf9364b1926c797533, a lead
- Etherscan for 0x54862e3633a46160269927ea00459bdd74ebcbb8: verified, name PhoenixNFTs
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
