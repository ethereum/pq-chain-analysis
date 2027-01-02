---
id: contract-3cbf1ffe-owner-keys
format: 2
title: "Three forged owner keys control the admin of a multisig wallet"
status: candidate
severity: MEDIUM
justification: "Three forged keys upgrade the wallet it administers; its own owners are fixed, but it can hand that role to a new admin."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb#code
  proxy_of: 
  copies: 52
  family: '0x27454e8134269a6ee76e31afada66434d42b3bd5c2781476109f3981fe97d76a'
  upgradeable: "no"
  admin: 
value:
  usd: 11
  whose: 
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand the wallet's proxy to a new admin with post-quantum owners by changeAdmin, and stop using this one."
evidence_level: source
checks:
- id: owners
  call: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0xc343f462b8612eae5c01403357b1fffdb2f09266", "0xf70347659e25768ef7282e2e8bde4887485b18be", "0x372d8e42433b1cbc205f6a87e7ab3c0d18463c32"]
  says: "it has these four owners"
  for: [what, evidence-2]
- id: required
  call: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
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
  code: "0xc343f462b8612eae5c01403357b1fffdb2f09266"
  is: empty
  says: "owner 2 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o3
  code: "0xf70347659e25768ef7282e2e8bde4887485b18be"
  is: empty
  says: "owner 3 has no code: a plain ECDSA key"
  for: [what, evidence-2]
- id: o4
  code: "0x372d8e42433b1cbc205f6a87e7ab3c0d18463c32"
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
  tx: "0x2736ce53dcf425cad7e5199e0d5849af355ec0f51d06cae06b6527c2a7a42df8"
  to: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  ok: true
  says: "the transaction that created both succeeded"
  for: [notes]
- id: permit-sel
  bytecode: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  has: "a43bee2b"
  says: "the code has the signed entry point"
  for: [what, evidence-1]
- id: admin-slot
  storage: "0x1acf3ec4d9832768e682982410cd574fae6c7a9f"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  says: "the wallet's proxy admin is 0x3cbf1ffe"
  for: [what, evidence-2, action, notes]
- id: upgrade
  call: "0x1acf3ec4d9832768e682982410cd574fae6c7a9f"
  data: "0x3659cfe6000000000000000000000000471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  from: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  is: "0x"
  says: "the admin can set the code of the wallet"
  for: [what, justification, notes]
- id: upgrade-obeyed
  call: "0x1acf3ec4d9832768e682982410cd574fae6c7a9f"
  data: "0x3659cfe6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  reverts_with: "not a contract"
  says: "from the admin the wallet acts on it: an address without code is refused as new code"
  for: [what, justification, notes]
- id: hand-over-obeyed
  call: "0x1acf3ec4d9832768e682982410cd574fae6c7a9f"
  data: "0x8f2839700000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  reverts_with: "zero address"
  says: "from the admin the wallet acts on changeAdmin: the zero address is refused as new admin"
  for: [justification, action, notes]
- id: fixed
  call: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  data: "0xe20056e600000000000000000000000044c341ad187d48eafb7df892f9d4411827bb9527000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  reverts_with: "MS01"
  says: "its own owners cannot be replaced"
  for: [justification, action, notes]
- id: change-admin
  call: "0x1acf3ec4d9832768e682982410cd574fae6c7a9f"
  data: "0x8f283970000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb"
  is: "0x"
  says: "the admin can hand the proxy to another admin"
  for: [justification, action]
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
  nonce: "0xc343f462b8612eae5c01403357b1fffdb2f09266"
  is: 0
  says: "owner 2 has sent no transaction"
  for: [notes]
- id: o3-sent
  nonce: "0xf70347659e25768ef7282e2e8bde4887485b18be"
  is: 0
  says: "owner 3 has sent no transaction"
  for: [notes]
- id: o4-sent
  nonce: "0x372d8e42433b1cbc205f6a87e7ab3c0d18463c32"
  is: 0
  says: "owner 4 has sent no transaction"
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [multisigv1-1acf3ec4-owner-keys]
---

## What happens

This 3-of-4 multisig is the upgrade admin of another multisig wallet. An owner sends a call with two other owners' ECDSA signatures. A quantum attacker who recovers three of the keys can replace that wallet's code at once and take what it holds.

## Evidence

- [executeTxWithPermits](https://etherscan.io/address/0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba#code), in the factory's source, checks each co-owner with ecrecover and needs the sender plus two signers.
- Its four [owners](https://etherscan.io/address/0x3cbf1ffe7f346e2479e65952aa38fb8fa96cc4bb) have no code, and it is the proxy admin of [the wallet](https://etherscan.io/address/0x1acf3ec4d9832768e682982410cd574fae6c7a9f).

## Reviewer notes

### Mechanism

The factory 0x63edeb9a creates each wallet together with its admin, a MultiSigWalletWithPermit (line 1478). The lines cited are from the factory's verified source; this address itself is not verified. executeTxWithPermits recovers each co-owner with ecrecover (line 1360) and calls any destination, so three keys reach upgradeTo on the wallet 0x1acf3ec4. No wait, guard or canceller stands in between.

Its owners are immutable: replaceOwner from the wallet itself reverts with MS01. What can change is who the admin is: a call from here to changeAdmin on the wallet succeeds. The same four keys own the wallet, so three of them can also pay out of it directly.

The wallet holds almost nothing at the block; it is filed all the same, because what an address holds does not decide whether it has a finding.

### Checks

- Read at block 26,740,000: the owners, the threshold, the admin slot and both simulated calls.
- Ruled out: ERC-1271 for co-owners in executeTxWithPermits: none (lines 1359 to 1365). An owner with code can confirm by calling directly (line 1002).
- `value.usd` is what the wallet 0x1acf3ec4 holds; this contract holds nothing.

### Questions

- Whose money is it? The wallet it administers got its ETH from 0xb203e117, a wallet that no owner paid into and that looks like the pool of an exchange or a custodian (#6921). The rating doesn't depend on the answer.

### History

- 2026-12-31: filed as a candidate, at block 26,740,000.
- 2027-01-01: the open question of whose money it is, written down (#6677).
