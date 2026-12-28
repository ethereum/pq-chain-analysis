---
id: multisigv1-26a59bae-owner-keys
format: 2
title: "A quantum attacker with three owner keys controls this multisig wallet"
status: confirmed
severity: MEDIUM
justification: "Three forged owner keys move whatever it holds; the owners can replace themselves and hand over the proxy admin."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-28
block: 26726393
contract:
  address: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  name: "MultiSigV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26a59bae9e1e29850a141c2ad4ee307de9370ccf#code
  proxy_of: "0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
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
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0xbaa249f781f3e23fe820d4667c56ad0f0a662f49", "0x2a1de8323bb11c2072fd34614efebadcc43b3188", "0xeef4d9ef8e7e861da622eeda8bb489a4cb656cb2"]
  says: "the wallet has four owners"
  for: [what, evidence-2]
- id: required
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  fn: "required()(uint256)"
  is: 3
  says: "three owners must approve"
  for: [what, evidence-1, justification]
- id: o1
  code: "0x44c341ad187d48eafb7df892f9d4411827bb9527"
  is: "empty"
  says: "owner 1 has no code"
  for: [what, evidence-2]
- id: o2
  code: "0xbaa249f781f3e23fe820d4667c56ad0f0a662f49"
  is: "empty"
  says: "owner 2 has no code"
  for: [what, evidence-2]
- id: o3
  code: "0x2a1de8323bb11c2072fd34614efebadcc43b3188"
  is: "empty"
  says: "owner 3 has no code"
  for: [what, evidence-2]
- id: o4
  code: "0xeef4d9ef8e7e861da622eeda8bb489a4cb656cb2"
  is: "empty"
  says: "owner 4 has no code"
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
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  data: "0xe20056e6000000000000000000000000baa249f781f3e23fe820d4667c56ad0f0a662f49000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  is: "0x"
  says: "replaceOwner called by the wallet itself succeeds: its owners can be replaced"
  for: [action, justification]
- id: admin-slot
  storage: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  says: "the wallet's proxy admin is 0x60589964"
  for: [what, evidence-2, action, notes]
- id: admin-owners
  call: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0xbaa249f781f3e23fe820d4667c56ad0f0a662f49", "0x2a1de8323bb11c2072fd34614efebadcc43b3188", "0xeef4d9ef8e7e861da622eeda8bb489a4cb656cb2"]
  says: "the admin is a multisig of the same four owners"
  for: [what, evidence-2]
- id: change-admin
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  data: "0x8f283970000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  is: "0x"
  says: "the admin can hand the proxy to another admin"
  for: [action, justification]
- id: balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"]
  is: 0
  says: "the wallet holds no ETH"
  for: [notes]
- id: txcount
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  fn: "transactionCount()(uint256)"
  is: 0
  says: "no transaction is recorded in it yet"
  for: [notes]
- id: o1-sent
  nonce: "0x44c341ad187d48eafb7df892f9d4411827bb9527"
  is: 183
  says: "owner 1 has sent 183 transactions, so its public key is known"
  for: [notes]
- id: o2-sent
  nonce: "0xbaa249f781f3e23fe820d4667c56ad0f0a662f49"
  is: 0
  says: "owner 2 has sent no transaction"
  for: [notes]
- id: o3-sent
  nonce: "0x2a1de8323bb11c2072fd34614efebadcc43b3188"
  is: 0
  says: "owner 3 has sent no transaction"
  for: [notes]
- id: o4-sent
  nonce: "0xeef4d9ef8e7e861da622eeda8bb489a4cb656cb2"
  is: 0
  says: "owner 4 has sent no transaction"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Executes by ecrecover (not a msg.sender-only multisig); 3-of-4 owners with no code; replaceOwner and changeAdmin checked; MEDIUM fits; all 21 checks ok; value $0 sets nothing"
  claims: "ca2aac26bea7a6dbce4e80640d59c9ded3ab57437154dca5dddce609d598c2c0"
related: []
---

## What happens

This 3-of-4 multisig wallet has four owners, plain key accounts with no code: one owner sends a transfer with two other owners' ECDSA signatures. A quantum attacker who recovers three keys can move what it holds, or upgrade it through its admin, a multisig of the same keys.

## Evidence

- [executeTxWithPermits](https://etherscan.io/address/0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a#code) checks each co-owner with ecrecover and needs the sender plus two signers.
- The four [owners](https://etherscan.io/address/0x26a59bae9e1e29850a141c2ad4ee307de9370ccf#readProxyContract) have no code, and the wallet's proxy admin is a multisig of the same four.

## Reviewer notes

### Mechanism

executeTxWithPermits (MultiSigV1.sol 1323 to 1372, implementation 0x471756ad) requires the sender to be an owner and rs.length + 1 == required (3). It recovers each co-owner with ecrecover, then calls the destination with value (line 1382). Owners can also confirm by msg.sender. The owners can fix it in place: the wallet can call replaceOwner on itself, and the admin 0x60589964, whose own owners are fixed, can call changeAdmin.

The factory 0x63edeb9a created wallet and admin together at block 26,726,163. The wallet holds nothing and has recorded no transaction. It is filed all the same: an address that holds nothing is rated like any other. Three of the owners have never sent a transaction, so their public keys may not be known yet; each signature they give publishes one.

Same code, owner 0x44c341ad and rating as multisigv1-b203e117-owner-keys.

### Checks

- eth_getCode at block 26,726,393: 2,124 bytes
- EIP-1967 implementation slot at block 26,726,393: 0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a
- EIP-1967 admin slot at block 26,726,393: 0x60589964b3aaa034541ce314a70b2c94b9df220b
- Sourcify for 0x26a59bae9e1e29850a141c2ad4ee307de9370ccf: verified, name TransparentUpgradeableProxy
- Sourcify for 0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a: verified, name MultiSigV1
- value at block 26,726,393: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 or code-size path for co-owners in executeTxWithPermits: none (lines 1359 to 1365).
- Ruled out: an ERC-1271 or code-size path for co-owners in executeTxWithPermits: none (lines 1359 to 1365).

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726393.
- 2026-12-28: #5973: filed as a candidate, from code created between blocks 26,720,600 and 26,726,393.
