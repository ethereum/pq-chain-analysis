---
id: multisigv1-26a59bae-owner-keys
format: 2
title: "A quantum attacker with three owner keys controls this multisig wallet"
status: candidate
severity: MEDIUM
justification: "Three forged owner keys move whatever it holds; the owners can replace themselves and hand over the proxy admin."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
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
  usd: 20000002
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
  says: "it has these four owners"
  for: [what, evidence-2]
- id: required
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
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
  data: "0xe20056e600000000000000000000000044c341ad187d48eafb7df892f9d4411827bb9527000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  is: "0x"
  says: "replaceOwner called by the wallet itself succeeds: its owners can be replaced"
  for: [action, justification]
- id: admin-slot
  storage: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  says: "the wallet's proxy admin is 0x60589964"
  for: [what, evidence-2, action, notes, admin]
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
- id: hand-over-obeyed
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  data: "0x8f2839700000000000000000000000000000000000000000000000000000000000000000"
  from: "0x60589964b3aaa034541ce314a70b2c94b9df220b"
  reverts_with: "zero address"
  says: "from the admin the wallet acts on changeAdmin: the zero address is refused as new admin"
  for: [justification, action, notes]
- id: txcount
  call: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  fn: "transactionCount()(uint256)"
  is: 1
  says: "one transaction is recorded in it"
  for: [notes]
- id: held
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"]
  is: 20000002200000
  says: "the wallet holds 20 million USDT"
  for: [evidence-3, notes]
- id: funded
  tx: "0xb34ec78f68f74ca667e614d27f8ea43d51449fa5fd6ed7fbb5a2a1be5a8a4f51"
  to: "0xb203e1170a30e68dc5b20aac08aa42619842c79e"
  ok: true
  says: "the transfer that brought the 20 million"
  for: [evidence-3, notes]
- id: paid-out
  tx: "0x03b74f2182094d4c61fb7ac92ab03963943778fb8544873190de8621469fb5d5"
  to: "0x26a59bae9e1e29850a141c2ad4ee307de9370ccf"
  ok: true
  says: "its one payment, sent with the co-owners' signatures"
  for: [notes]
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
- who: "skylenet:T-01a2caaa-7b99-7105-8783-3714cd41a767, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran: 3-of-4 plain-key owners, ecrecover path and direct confirmation, 20,000,002.20 USDT held from the 29 December transfer, and replaceOwner and changeAdmin succeed."
  claims: "fd2f07390bf52c15323cc90ff58af38f9e480cb1be9580f7d8d372222a4d6954"
related: [contract-60589964-owner-keys, multisigv1-b203e117-owner-keys]
---

## What happens

This 3-of-4 multisig wallet has four owners, plain key accounts with no code: one owner sends a transfer with two other owners' ECDSA signatures. A quantum attacker who recovers three keys can move what it holds, or upgrade it through its admin, a multisig of the same keys.

## Evidence

- [executeTxWithPermits](https://etherscan.io/address/0x471756ad2124b04dc1c5c364ee6a9e29f8c3f67a#code) checks each co-owner with ecrecover and needs the sender plus two signers.
- The four [owners](https://etherscan.io/address/0x26a59bae9e1e29850a141c2ad4ee307de9370ccf#readProxyContract) have no code, and the wallet's proxy admin is a multisig of the same four.
- It holds 20 million USDT, which came on 29 December in [one transfer](https://etherscan.io/tx/0xb34ec78f68f74ca667e614d27f8ea43d51449fa5fd6ed7fbb5a2a1be5a8a4f51) from a larger wallet with the same first owner.

## Reviewer notes

### Mechanism

executeTxWithPermits (MultiSigV1.sol 1323 to 1372, implementation 0x471756ad) requires the sender to be an owner and rs.length + 1 == required (3). It recovers each co-owner with ecrecover, then calls the destination with value (line 1382). Owners can also confirm by msg.sender. The owners can fix it in place: the wallet can call replaceOwner on itself, and the admin 0x60589964, whose own owners are fixed, can call changeAdmin.

The money came from the wallet 0xb203e117; both have 0x44c341ad as an owner. The one payment the wallet has made published the signatures of two more owners, so the three keys an attacker needs are known.

### Checks

- Read at block 26,740,000: the owners, the threshold, the admin slot and both simulated calls.
- Ruled out: an ERC-1271 or code-size path for co-owners in executeTxWithPermits: none (lines 1359 to 1365).
- Whose money: All of it came from the wallet 0xb203e117. No owner had paid into that wallet up to block 26,438,999, and what it holds looks like an exchange's or a custodian's pool, so nothing shows whose the 20 million USDT is.

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-28: scaffolded by tools/new_finding.py at block 26726393.
- 2026-12-28: #5973: filed as a candidate, from code created between blocks 26,720,600 and 26,726,393.
- 2026-12-31: every fact read again at block 26,740,000. The wallet got 20 million USDT on 29 December. New checks show that the wallet's proxy acts on the admin's calls, and a run on a fork empties it.
- 2026-12-31: back to a candidate with whose empty (users before): the first reading of who paid in shows no answer (#6921).
