---
id: contract-60589964-owner-keys
format: 2
title: "Three forged owner keys control the admin of a multisig wallet"
status: confirmed
severity: MEDIUM
justification: "Three forged keys upgrade the wallet it administers; its own owners are fixed, but it can hand that role to a new admin."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-28
block: 26726393
contract:
  address: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x60589964b3aaa034541ce314a70b2c94b9df220b#code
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
action: "Hand the wallet's proxy to a new admin with post-quantum owners by changeAdmin, and stop using this one."
evidence_level: source
checks:
- id: owners
  call: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0xbaa249f781f3e23fe820d4667c56ad0f0a662f49", "0x2a1de8323bb11c2072fd34614efebadcc43b3188", "0xeef4d9ef8e7e861da622eeda8bb489a4cb656cb2"]
  says: "the wallet has four owners"
  for: [what, evidence-2]
- id: required
  call: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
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
  source: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  file: "UpgradeableMultiSignWalletFactory.sol"
  line: 1332
  has: "require(isOwner[msg.sender], \"MS90\");"
  says: "executeTxWithPermits must be sent by an owner"
  for: [what, evidence-1]
- id: threshold
  source: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  file: "UpgradeableMultiSignWalletFactory.sol"
  line: 1336
  has: "require(rs.length + 1 == required, \"MS94\");"
  says: "the sender plus required - 1 signatures"
  for: [what, evidence-1, justification]
- id: ecdsa
  source: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  file: "UpgradeableMultiSignWalletFactory.sol"
  lines: [1359, 1364]
  has: "address owner = ecrecover(digest, vs[i], rs[i], ss[i]);"
  says: "each co-owner signature is recovered with ecrecover and must be an owner"
  for: [what, evidence-1, justification]
- id: send
  source: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  file: "UpgradeableMultiSignWalletFactory.sol"
  lines: [1382, 1384]
  has: "destination.call{"
  says: "the approved call is made with value to any destination"
  for: [what, notes]
- id: made
  source: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  file: "UpgradeableMultiSignWalletFactory.sol"
  line: 1478
  has: "MultiSigWalletWithPermit proxyAdmin = new MultiSigWalletWithPermit{"
  says: "the factory creates this admin from its verified MultiSigWalletWithPermit"
  for: [what, evidence-1, notes]
- id: recorded
  tx: "0xe480b8dc4f9342a183354070509cd6b634f396d06da4fac402e8d982879b256d"
  ok: true
  says: "the transaction that created both succeeded"
  for: [notes]
- id: permit-sel
  bytecode: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  has: "a43bee2b"
  says: "the code has the signed entry point"
  for: [what, evidence-1]
- id: admin-slot
  storage: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  says: "the wallet's proxy admin is 0x60589964"
  for: [what, evidence-2, action, notes]
- id: upgrade
  source: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  file: "TransparentUpgradeableProxy.sol"
  line: 96
  has: "function upgradeTo(address newImplementation) external ifAdmin {"
  says: "the admin can replace the code of the wallet"
  for: [what, justification]
- id: fixed
  call: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  data: "0xe20056e6000000000000000000000000baa249f781f3e23fe820d4667c56ad0f0a662f49000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  reverts_with: "MS01"
  says: "its own owners cannot be replaced"
  for: [justification, action, notes]
- id: change-admin
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  data: "0x8f283970000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  is: "0x"
  says: "the admin can hand the proxy to another admin"
  for: [justification, action]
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
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 21 checks pass; the signed permit path (ecrecover, sender plus two, any destination) reaches the proxy's upgradeTo, and changeAdmin hands it on: a 3-of-4 fix, so MEDIUM holds."
  claims: "da52289f110f1a28e72e718b30d4a6e78061e11eb20d31f64745d5f3cc9e3cec"
related: []
---

## What happens

This 3-of-4 multisig is the upgrade admin of another multisig wallet. An owner sends a call with two other owners' ECDSA signatures. A quantum attacker who recovers three of the keys can replace that wallet's code and take what it holds.

## Evidence

- [executeTxWithPermits](https://etherscan.io/address/0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba#code), in the factory's source, checks each co-owner with ecrecover and needs the sender plus two signers.
- Its four [owners](https://etherscan.io/address/0x60589964b3aaa034541ce314a70b2c94b9df220b) have no code, and it is the proxy admin of [the wallet](https://etherscan.io/address/0x26a59bae9e1e29850a141c2ad4ee307de9370ccf).

## Reviewer notes

### Mechanism

The factory 0x63edeb9a creates each wallet together with its admin, a MultiSigWalletWithPermit (line 1478). The lines cited are from the factory's verified source; this address itself is not verified. executeTxWithPermits recovers each co-owner with ecrecover (line 1360) and calls any destination, so three keys reach upgradeTo on the wallet 0x26a59bae.

Its owners are immutable: replaceOwner from the wallet itself reverts with MS01. What can change is who the admin is: a call from here to changeAdmin on the wallet succeeds. The wallet holds nothing at the block, and neither has recorded a transaction. Three of the owners have never sent one, so their public keys may not be known yet; each signature they give publishes one.

### Checks

- eth_getCode at block 26,726,393: 10,121 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,726,393: no answer
- Sourcify and Etherscan for 0x60589964b3aaa034541ce314a70b2c94b9df220b: not verified
- value at block 26,726,393: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271 for co-owners in executeTxWithPermits: none (lines 1359 to 1365).
- Ruled out: ERC-1271 for co-owners in executeTxWithPermits: none (lines 1359 to 1365).

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726393.
- 2026-12-28: #5973: filed as a candidate, from code created between blocks 26,720,600 and 26,726,393.
