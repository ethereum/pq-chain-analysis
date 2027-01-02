---
id: contract-f063882a-owner-keys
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
  address: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  name: 
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf063882a2a866266b4706152ea88eaddadd557e8#code
  proxy_of: 
  copies: 52
  family: '0x27454e8134269a6ee76e31afada66434d42b3bd5c2781476109f3981fe97d76a'
  upgradeable: "no"
  admin: 
value:
  usd: 0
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
  call: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  fn: "getOwners()(address[])"
  is: ["0x44c341ad187d48eafb7df892f9d4411827bb9527", "0x9245e7c91a781a82fcb0f2b70364173262831324", "0x122bfbc90089b5028647d16d5e9eb74affa3a4b9", "0xded8d15dca2912d615d29a3d441c6efd04485e6c"]
  says: "it has these four owners"
  for: [what, evidence-2]
- id: required
  call: "0xf063882a2a866266b4706152ea88eaddadd557e8"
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
  tx: "0xcf8b15f776640a3f44f6e385234f483ae7ae34c04fb325f4f494c1becc7de680"
  to: "0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba"
  ok: true
  says: "the transaction that created both succeeded"
  for: [notes]
- id: permit-sel
  bytecode: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  has: "a43bee2b"
  says: "the code has the signed entry point"
  for: [what, evidence-1]
- id: admin-slot
  storage: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  says: "the wallet's proxy admin is 0xf063882a"
  for: [what, evidence-2, action, notes]
- id: upgrade
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  data: "0x3659cfe6000000000000000000000000471756ad2124b04dc1c5c364ee6a9e29f8c3f67a"
  from: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  is: "0x"
  says: "the admin can set the code of the wallet"
  for: [what, justification, notes]
- id: upgrade-obeyed
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  data: "0x3659cfe6000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  reverts_with: "not a contract"
  says: "from the admin the wallet acts on it: an address without code is refused as new code"
  for: [what, justification, notes]
- id: hand-over-obeyed
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  data: "0x8f2839700000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  reverts_with: "zero address"
  says: "from the admin the wallet acts on changeAdmin: the zero address is refused as new admin"
  for: [justification, action, notes]
- id: fixed
  call: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  data: "0xe20056e600000000000000000000000044c341ad187d48eafb7df892f9d4411827bb9527000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf063882a2a866266b4706152ea88eaddadd557e8"
  reverts_with: "MS01"
  says: "its own owners cannot be replaced"
  for: [justification, action, notes]
- id: change-admin
  call: "0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f"
  data: "0x8f283970000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf063882a2a866266b4706152ea88eaddadd557e8"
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
  note: "tools/verify_card.py, another model, from --prepare: Confirmed: 3-of-4 plain-key admin of wallet c2ecd922 (admin slot, upgrade, changeAdmin pass; owners fixed by MS01); it holds 0 ETH and no token ever, so value 0, empty whose and MEDIUM hold."
  claims: "bdc1b06fcb0d72f522a0e328c7ddbe32cd320475b073ebc20291357039911af7"
related: [multisigv1-c2ecd922-owner-keys]
---

## What happens

This 3-of-4 multisig is the upgrade admin of another multisig wallet. An owner sends a call with two other owners' ECDSA signatures. A quantum attacker who recovers three of the keys can replace that wallet's code at once and take what it holds.

## Evidence

- [executeTxWithPermits](https://etherscan.io/address/0x63edeb9a8baaf0f397070f4fe7eb2d5ab09e5bba#code), in the factory's source, checks each co-owner with ecrecover and needs the sender plus two signers.
- Its four [owners](https://etherscan.io/address/0xf063882a2a866266b4706152ea88eaddadd557e8) have no code, and it is the proxy admin of [the wallet](https://etherscan.io/address/0xc2ecd922b22e3b93647e223f7f76cd4d9b26951f).

## Reviewer notes

### Mechanism

The factory 0x63edeb9a creates each wallet together with its admin, a MultiSigWalletWithPermit (line 1478). The lines cited are from the factory's verified source; this address itself is not verified. executeTxWithPermits recovers each co-owner with ecrecover (line 1360) and calls any destination, so three keys reach upgradeTo on the wallet 0xc2ecd922. No wait, guard or canceller stands in between.

Its owners are immutable: replaceOwner from the wallet itself reverts with MS01. What can change is who the admin is: a call from here to changeAdmin on the wallet succeeds. The same four keys own the wallet, so three of them can also pay out of it directly.

The wallet holds almost nothing at the block; it is filed all the same, because what an address holds does not decide whether it has a finding.

### Checks

- Read at block 26,740,000: the owners, the threshold, the admin slot and both simulated calls.
- Ruled out: ERC-1271 for co-owners in executeTxWithPermits: none (lines 1359 to 1365). An owner with code can confirm by calling directly (line 1002).
- `value.usd` is what the wallet 0xc2ecd922 holds; this contract holds nothing.

### History

- 2026-12-31: filed as a candidate, at block 26,740,000.
