---
id: multisigv1-c2ecd922-owner-keys
format: 2
title: "A quantum attacker with three owner keys controls this multisig wallet"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move whatever it holds; the owners can replace themselves and hand over the proxy admin."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  name: "MultiSigV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f#code
  proxy_of: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf063882a2a866266b4706152ea88eaddadd557e8"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Replace the four owners with post-quantum accounts, and have the admin multisig hand the proxy to an admin with such owners."
evidence_level: source
checks:
- id: owners
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0x9245e7c91a781a82fcb0f2b70364173262831324", "0x122bfbc90089b5028647d16d5e9eb74affa3a4b9", "0xded8d15dca2912d615d29a3d441c6efd04485e6c"]
  says: "it has these four owners"
  for: [what, evidence-2]
- id: required
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  fn: "required()(uint256)"
  is: 3
  says: "three owners must approve"
  for: [what, evidence-1, justification]
- id: o1
  code: "0x44c341ad187d48eafb7df892f9d4411827bb9527"
  is: empty
  says: "owner 1 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o2
  code: "0x9245e7c91a781a82fcb0f2b70364173262831324"
  is: empty
  says: "owner 2 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o3
  code: "0x122bfbc90089b5028647d16d5e9eb74affa3a4b9"
  is: empty
  says: "owner 3 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o4
  code: "0xded8d15dca2912d615d29a3d441c6efd04485e6c"
  is: empty
  says: "owner 4 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: sender
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  line: 1332
  has: "require(isOwner[msg.sender], \"MS90\");"
  says: "executeTxWithPermits must be sent by an owner"
  for: [what, evidence-1]
- id: threshold
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  line: 1336
  has: "require(rs.length + 1 == required, \"MS94\");"
  says: "the sender plus required - 1 signatures"
  for: [what, evidence-1, justification]
- id: ecdsa
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  lines: [1359, 1364]
  has: "address owner = ecrecover(digest, vs[i], rs[i], ss[i]);"
  says: "each co-owner signature is recovered with ecrecover and must be an owner"
  for: [what, evidence-1, justification]
- id: send
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  lines: [1382, 1384]
  has: "destination.call{"
  says: "the approved call is made with value to any destination"
  for: [what, notes]
- id: direct
  source: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  file: "MultiSigV1.sol"
  lines: [1002, 1010]
  has: "ownerExists(msg.sender)"
  says: "an owner, also one with code, confirms by calling directly"
  for: [action]
- id: replace
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  data: "0xe20056e600000000000000000000000044c341ad187d48eafb7df892f9d4411827bb9527000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  is: "0x"
  says: "replaceOwner called by the wallet itself succeeds: its owners can be replaced"
  for: [action, justification]
- id: admin-slot
  storage: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  says: "the wallet's proxy admin is 0xf063882a"
  for: [what, evidence-2, action, notes, admin]
- id: admin-owners
  call: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0x9245e7c91a781a82fcb0f2b70364173262831324", "0x122bfbc90089b5028647d16d5e9eb74affa3a4b9", "0xded8d15dca2912d615d29a3d441c6efd04485e6c"]
  says: "the admin is a multisig of the same four owners"
  for: [what, evidence-2]
- id: change-admin
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  data: "0x8f283970000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  is: "0x"
  says: "the admin can hand the proxy to another admin"
  for: [action, justification]
- id: hand-over-obeyed
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  data: "0x8f2839700000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  reverts_with: "zero address"
  says: "from the admin the wallet acts on changeAdmin: the zero address is refused as new admin"
  for: [justification, action, notes]
- id: txcount
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  fn: "transactionCount()(uint256)"
  is: 0
  says: "no transaction is recorded in it"
  for: [notes]
- id: o1-sent
  nonce: "0x44c341ad187d48eafb7df892f9d4411827bb9527"
  is: 199
  says: "owner 1 has sent 199 transactions, so its public key is known"
  for: [notes]
- id: o2-sent
  nonce: "0x9245e7c91a781a82fcb0f2b70364173262831324"
  is: 0
  says: "owner 2 has sent no transaction"
  for: [notes]
- id: o3-sent
  nonce: "0x122bfbc90089b5028647d16d5e9eb74affa3a4b9"
  is: 0
  says: "owner 3 has sent no transaction"
  for: [notes]
- id: o4-sent
  nonce: "0xded8d15dca2912d615d29a3d441c6efd04485e6c"
  is: 0
  says: "owner 4 has sent no transaction"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed: 3-of-4 plain-key wallet, admin f063882a with the same four keys, replaceOwner on itself works; it holds exactly 0 ETH and no token ever, so value 0 with empty whose is right; MEDIUM holds."
  claims: "73b3df39b4bdd869e02506d8324edb389ae564fc29fd07158feef234f3a890d0"
related: [contract-f063882a-owner-keys]
---

## What happens

This 3-of-4 multisig wallet has four owners, plain key accounts with no code: one owner sends a transfer with two other owners' ECDSA signatures. A quantum attacker who recovers three keys can move what it holds, or upgrade it through its admin, a multisig of the same keys.

## Evidence

- [executeTxWithPermits](https://etherscan.io/address/0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a#code) checks each co-owner with ecrecover and needs the sender plus two signers.
- The four [owners](https://etherscan.io/address/0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f#readProxyContract) have no code, and the wallet's proxy admin is a multisig of the same four.

## Reviewer notes

### Mechanism

executeTxWithPermits (MultiSigV1.sol 1323 to 1372, implementation 0x471756ad) requires the sender to be an owner and rs.length + 1 == required (3). It recovers each co-owner with ecrecover, then calls the destination with value (line 1382). Owners can also confirm by msg.sender. The owners can fix it in place: the wallet can call replaceOwner on itself, and the admin 0xf063882a, whose own owners are fixed, can call changeAdmin.

The factory 0x63edeb9a created wallet and admin together. The wallet holds almost nothing and has recorded no transaction. It is filed all the same: an address that holds nothing is rated like any other. Three of the owners have never sent a transaction, so their public keys may not be known yet; each signature they give publishes one.

### Checks

- Read at block 26,740,000: the owners, the threshold, the admin slot and both simulated calls.
- Ruled out: an ERC-1271 or code-size path for co-owners in executeTxWithPermits: none (lines 1359 to 1365).

### History

- 2026-12-31: filed as a candidate, at block 26,740,000.
