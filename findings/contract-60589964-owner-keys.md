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
as_of: 2026-12-30
block: 26740000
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
  usd: 20000002
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the wallet's proxy to a new admin with post-quantum owners by changeAdmin, and stop using this one."
evidence_level: executed
checks:
- id: owners
  call: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0xbaa249f781f3e23fe820d4667c56ad0f0a662f49", "0x2a1de8323bb11c2072fd34614efebadcc43b3188", "0xeef4d9ef8e7e861da622eeda8bb489a4cb656cb2"]
  says: "it has these four owners"
  for: [what, evidence-2]
- id: required
  call: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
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
  code: "0xbaa249f781f3e23fe820d4667c56ad0f0a662f49"
  is: empty
  says: "owner 2 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o3
  code: "0x2a1de8323bb11c2072fd34614efebadcc43b3188"
  is: empty
  says: "owner 3 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o4
  code: "0xeef4d9ef8e7e861da622eeda8bb489a4cb656cb2"
  is: empty
  says: "owner 4 has no code: a plain ECDSA key"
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
- id: direct
  source: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  file: "UpgradeableMultiSignWalletFactory.sol"
  lines: [1002, 1010]
  has: "ownerExists(msg.sender)"
  says: "an owner, also one with code, confirms by calling directly"
  for: [action]
- id: made
  source: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  file: "UpgradeableMultiSignWalletFactory.sol"
  line: 1478
  has: "MultiSigWalletWithPermit proxyAdmin = new MultiSigWalletWithPermit{"
  says: "the factory creates this admin from its verified MultiSigWalletWithPermit"
  for: [what, evidence-1, notes]
- id: recorded
  tx: "0xe480b8dc4f9342a183354070509cd6b634f396d06da4fac402e8d982879b256d"
  to: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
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
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  data: "0x3659cfe6000000000000000000000000471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  from: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  is: "0x"
  says: "the admin can set the code of the wallet"
  for: [what, justification, notes]
- id: upgrade-obeyed
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  data: "0x3659cfe6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  reverts_with: "not a contract"
  says: "from the admin the wallet acts on it: an address without code is refused as new code"
  for: [what, justification, notes]
- id: hand-over-obeyed
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  data: "0x8f2839700000000000000000000000000000000000000000000000000000000000000000"
  from: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  reverts_with: "zero address"
  says: "from the admin the wallet acts on changeAdmin: the zero address is refused as new admin"
  for: [justification, action, notes]
- id: fixed
  call: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  data: "0xe20056e600000000000000000000000044c341ad187d48eafb7df892f9d4411827bb9527000000000000000000000000000000000000000000000000000000000000dead"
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
- id: run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/043d24eaa42e7413c58315dffa305cbf90235254/multisig-power/fork/no-wait.txt"
  says: "the run on a fork: three keys replace the code of the wallet, which then pays everything out"
  for: [what, evidence-3, justification, notes]
- id: one-short
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/043d24eaa42e7413c58315dffa305cbf90235254/multisig-power/fork/one-key-short.txt"
  says: "with two keys the call is recorded but not executed"
  for: [evidence-3, notes]
- id: no-wait
  source: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  file: "UpgradeableMultiSignWalletFactory.sol"
  lines: [1382, 1384]
  has: "destination.call{"
  says: "the admin calls the wallet in the same call; the source has no delay"
  for: [what, notes]
- id: o1-sent
  nonce: "0x44c341ad187d48eafb7df892f9d4411827bb9527"
  is: 199
  says: "owner 1 has sent 199 transactions, so its public key is known"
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
- id: wallet-owners
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0xbaa249f781f3e23fe820d4667c56ad0f0a662f49", "0x2a1de8323bb11c2072fd34614efebadcc43b3188", "0xeef4d9ef8e7e861da622eeda8bb489a4cb656cb2"]
  says: "the wallet has the same four owners"
  for: [notes]
- id: paid-in
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x000000000000000000000000b203e1170a30e68dc5b20aac08aa42619842c79e", "0x00000000000000000000000026a59bae9e1e29850a141c2ad4ee307de9370ccf"]
  from: 26734022
  to: 26734022
  count: 1
  says: "the wallet 0xb203e117 paid the 20 million USDT in, in block 26,734,022"
  for: [whose, notes]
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
- who: "skylenet:T-01a2caaa-7b99-7105-8783-3714cd41a767, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: 3-of-4 plain-key admin, upgradeTo and changeAdmin from it succeed on the 20M USDT wallet, replaceOwner reverts MS01, and the fork run shows three keys take it."
  claims: "b81fa72dfa7cd60ab002cde1ec564ff6cfd4934c37ebe4a1f24f496b93027cf6"
related: [multisigv1-26a59bae-owner-keys]
---

## What happens

This 3-of-4 multisig is the upgrade admin of another multisig wallet. An owner sends a call with two other owners' ECDSA signatures. A quantum attacker who recovers three of the keys can replace that wallet's code at once and take what it holds.

## Evidence

- [executeTxWithPermits](https://etherscan.io/address/0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba#code), in the factory's source, checks each co-owner with ecrecover and needs the sender plus two signers.
- Its four [owners](https://etherscan.io/address/0x60589964b3aaa034541ce314a70b2c94b9df220b) have no code, and it is the proxy admin of [the wallet](https://etherscan.io/address/0x26a59bae9e1e29850a141c2ad4ee307de9370ccf).
- In [a run on a fork](https://github.com/ethereum/pq-chain-analysis/blob/043d24eaa42e7413c58315dffa305cbf90235254/multisig-power/fork/no-wait.txt), three owner keys take all 20 million USDT. With two, nothing moves.

## Reviewer notes

### Mechanism

The factory 0x63edeb9a creates each wallet together with its admin, a MultiSigWalletWithPermit (line 1478). The lines cited are from the factory's verified source; this address itself is not verified. executeTxWithPermits recovers each co-owner with ecrecover (line 1360) and calls any destination, so three keys reach upgradeTo on the wallet 0x26a59bae. No wait, guard or canceller stands in between.

Its owners are immutable: replaceOwner from the wallet itself reverts with MS01. What can change is who the admin is: a call from here to changeAdmin on the wallet succeeds. The same four keys own the wallet, so three of them can also pay out of it directly.

### Checks

- Whose money: all of it came from one wallet, 0xb203e117, which has a card of its own. So the answer there is the answer here.
- Read at block 26,740,000: the owners, the threshold, the admin slot and both simulated calls.
- Ruled out: ERC-1271 for co-owners in executeTxWithPermits: none (lines 1359 to 1365). An owner with code can confirm by calling directly (line 1002).
- `value.usd` is what the wallet 0x26a59bae holds; this contract holds nothing.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726393.
- 2026-12-28: #5973: filed as a candidate, from code created between blocks 26,720,600 and 26,726,393.
- 2026-12-31: every fact read again at block 26,740,000. The wallet got 20 million USDT on 29 December. New checks show that the wallet's proxy acts on the admin's calls, and a run on a fork empties it.
- 2026-12-31: the wallet's owners checked (#6815)
