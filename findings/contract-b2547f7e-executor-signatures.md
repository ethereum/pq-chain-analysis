---
id: contract-b2547f7e-executor-signatures
format: 2
title: "PUMP bridge mints tokens on two of three executors' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys mint PUMP with nothing behind it; the bridge's admin can upgrade it to another scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb2547f7e834be668bb64aed044b54074557a2ebe"
  name: "TunnelContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x972e6f1b1a51a2b4b606a67eda298d479775e18b#code
  proxy_of: "0x972e6f1b1a51a2b4b606a67eda298d479775e18b"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum executor signatures before it mints."
evidence_level: executed
checks:
- id: "real"
  call: "0x690357e684f7661911ced0f857a5920e983853ab"
  data: "0xc45bb14900000000000000000000000000000000000000000000000000000000000000c001006ac3ac6f0357000002ba7df1795a020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b50554d50204272696467650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a994c51d8ef192304b0e9760f41797e9099760f0bc011a30f0a8abd23f27852c7ad6d2df9af47c3ba48abf94b8d0c8ef1fed107136164d37928089c81f7e714c000000000000000000000000000000000000000000000000000000000000000290b4590b5e47a6869293a10ef13251537060c023524747f9ea85fe161c1baf38fe8cf58b776627d7bfb139808d082f850e03e750c1d96fd497c75d85600e02bb00000000000000000000000000000000000000000000000000000000000000020000000000000000000000009e498dd03c5e984c105e83221aa911dec4844db5000000000000000000000000c9c5bd2ecf73d6975b567337aaf0134cc962722e"
  from: "0xc9c5bd2ecf73d6975b567337aaf0134cc962722e"
  at: 26132340
  is: "0x"
  says: "a real release, run again just before its block, succeeds"
  for:
  - what
  - evidence-2
- id: "altered1"
  call: "0x690357e684f7661911ced0f857a5920e983853ab"
  data: "0xc45bb14900000000000000000000000000000000000000000000000000000000000000c001006ac3ac6f0357000002ba7df1795a020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b50554d50204272696467650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a994c51d8ef192304b0e0760f41797e9099760f0bc011a30f0a8abd23f27852c7ad6d2df9af47c3ba48abf94b8d0c8ef1fed107136164d37928089c81f7e714c000000000000000000000000000000000000000000000000000000000000000290b4590b5e47a6869293a10ef13251537060c023524747f9ea85fe161c1baf38fe8cf58b776627d7bfb139808d082f850e03e750c1d96fd497c75d85600e02bb00000000000000000000000000000000000000000000000000000000000000020000000000000000000000009e498dd03c5e984c105e83221aa911dec4844db5000000000000000000000000c9c5bd2ecf73d6975b567337aaf0134cc962722e"
  from: "0xc9c5bd2ecf73d6975b567337aaf0134cc962722e"
  at: 26132340
  reverts: true
  says: "with one digit of the first signature changed, the same mint fails"
  for:
  - what
  - evidence-1
  - justification
- id: "altered2"
  call: "0x690357e684f7661911ced0f857a5920e983853ab"
  data: "0xc45bb14900000000000000000000000000000000000000000000000000000000000000c001006ac3ac6f0357000002ba7df1795a020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b50554d50204272696467650000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002a994c51d8ef192304b0e9760f41797e9099760f0bc011a30f0a8abd23f27852c7ad6d2df9af47c3ba48a0f94b8d0c8ef1fed107136164d37928089c81f7e714c000000000000000000000000000000000000000000000000000000000000000290b4590b5e47a6869293a10ef13251537060c023524747f9ea85fe161c1baf38fe8cf58b776627d7bfb139808d082f850e03e750c1d96fd497c75d85600e02bb00000000000000000000000000000000000000000000000000000000000000020000000000000000000000009e498dd03c5e984c105e83221aa911dec4844db5000000000000000000000000c9c5bd2ecf73d6975b567337aaf0134cc962722e"
  from: "0xc9c5bd2ecf73d6975b567337aaf0134cc962722e"
  at: 26132340
  reverts: true
  says: "with one digit of the second signature changed, it fails too"
  for:
  - what
  - evidence-1
  - justification
- id: "real-tx"
  tx: "0x81351900b8240ed9c407f22f8d66a4c9c016973f8900a69795a42f28045b7d31"
  to: "0x690357e684f7661911ced0f857a5920e983853ab"
  ok: true
  says: "the transaction that ran this mint succeeded"
  for:
  - evidence-2
- id: "ecdsa"
  source: "0x972e6f1b1a51a2b4b606a67eda298d479775e18b"
  file: "contracts/utils/SigVerifier.sol"
  line: 19
  has: "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"
  says: "each executor signature is recovered with ecrecover"
  for:
  - what
  - evidence-1
  - justification
- id: "members"
  source: "0x972e6f1b1a51a2b4b606a67eda298d479775e18b"
  file: "contracts/utils/Permissions.sol"
  line: 279
  has: "require(isExecutor, \"Non-executor\");"
  says: "each signer must be in the executor set"
  for:
  - what
  - evidence-1
- id: "mint"
  source: "0x972e6f1b1a51a2b4b606a67eda298d479775e18b"
  file: "contracts/Tunnel/MintContract.sol"
  line: 67
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "executeMint checks the executors before it mints"
  for:
  - what
  - evidence-1
- id: "set"
  call: "0xb2547f7e834be668bb64aed044b54074557a2ebe"
  fn: "executorsForIndex(uint256)(address[])"
  args: [0]
  is: ["0xbfce4653cc71bfd6293faca6bad988e8d72f0497", "0xc9c5bd2ecf73d6975b567337aaf0134cc962722e", "0x9e498dd03c5e984c105e83221aa911dec4844db5"]
  says: "the active set has three executors"
  for:
  - what
  - justification
- id: "threshold"
  call: "0xb2547f7e834be668bb64aed044b54074557a2ebe"
  fn: "exeThresholdForIndex(uint256)(uint256)"
  args: [0]
  is: 2
  says: "two signatures are enough"
  for:
  - what
  - justification
  - evidence-2
- id: "minter"
  call: "0xb7c0007ab75350c582d5eab1862b872b5cf53f0c"
  fn: "isMinter(address)(bool)"
  args: ["0xb2547f7e834be668bb64aed044b54074557a2ebe"]
  is: true
  says: "the token lets this bridge mint"
  for:
  - what
  - evidence-2
- id: "cap"
  call: "0xb7c0007ab75350c582d5eab1862b872b5cf53f0c"
  fn: "MAX_SUPPLY()(uint256)"
  is: 1000000000000000000000000000
  says: "PUMP has a fixed maximum supply of 1 billion"
  for:
  - what
  - notes
- id: "supply"
  call: "0xb7c0007ab75350c582d5eab1862b872b5cf53f0c"
  fn: "totalSupply()(uint256)"
  is: 480030392745736000000000000
  says: "480 million PUMP exist"
  for:
  - notes
- id: "bal-b7c0"
  call: "0xb7c0007ab75350c582d5eab1862b872b5cf53f0c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb2547f7e834be668bb64aed044b54074557a2ebe"]
  is: 3014102173474000000000000
  says: "the bridge holds 3.0 million PUMP"
  for:
  - evidence-3
- id: "burn"
  source: "0x972e6f1b1a51a2b4b606a67eda298d479775e18b"
  file: "contracts/Tunnel/MintContract.sol"
  line: 130
  has: "safeTransferFrom(proposer, address(this), amount);"
  says: "a user who burns first sends the tokens to the bridge"
  for:
  - evidence-3
- id: "upgrade"
  source: "0x972e6f1b1a51a2b4b606a67eda298d479775e18b"
  file: "contracts/Tunnel/TunnelContract.sol"
  line: 29
  has: "function upgradeTunnel(uint64 version) public onlyProxy onlyAdmin {"
  says: "the admin can upgrade the bridge"
  for:
  - action
  - justification
  - upgradeable
- id: "adm"
  call: "0xb2547f7e834be668bb64aed044b54074557a2ebe"
  fn: "getAdmin()(address)"
  is: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "the admin is one account"
  for:
  - justification
  - action
  - admin
- id: "admin-key"
  code: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  is: "empty"
  says: "the admin has no code: one plain key"
  for:
  - notes
- id: "pump-name"
  call: "0xb7c0007ab75350c582d5eab1862b872b5cf53f0c"
  fn: "name()(string)"
  is: "pumpBTC Governance token"
  says: "the token is pumpBTC's governance token"
  for:
  - what
- id: "no-direct"
  source: "0x972e6f1b1a51a2b4b606a67eda298d479775e18b"
  file: "contracts/Tunnel/TunnelContract.sol"
  line: 37
  has: "revert(\"Method upgradeToAndCall disabled. Use upgradeTunnel.\");"
  says: "the public upgrade function is disabled"
  for:
  - upgradeable
  - notes
- id: "via-hub"
  source: "0x972e6f1b1a51a2b4b606a67eda298d479775e18b"
  file: "contracts/Tunnel/TunnelContract.sol"
  lines: [30, 31]
  has: "address newImplementation = ITunnelHub(HUB_ADDRESS).upgradeTunnel(getTunnelName(), IS_LOCK_MODE, version); UUPSUpgradeable.upgradeToAndCall(newImplementation, \"\");"
  says: "upgradeTunnel installs the implementation the hub returns for that version"
  for:
  - upgradeable
  - notes
- id: "name"
  source: "0x972e6f1b1a51a2b4b606a67eda298d479775e18b"
  file: "contracts/Tunnel/TunnelContract.sol"
  line: 12
  has: "contract TunnelContract is LockContract, MintContract, UUPSUpgradeable {"
  says: "the verified source declares the contract TunnelContract"
  for:
  - name
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9ad-bfb9-7300-b785-1e6b6dd40c1b, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, members and mint lines with altered1 and altered2 show two of three executors gate the mint; set, threshold and minter read; upgrade and adm show the admin key"
  claims: "af157cea0f9089a4f0c325ade0d6b956a31bb6d98b30cd37f51941fc622fe33e"
- who: "skylenet:T-01a2a9ad-bfb9-7300-b785-1e6b6dd40c1b, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, members and mint lines with altered1 and altered2 show two of three executors gate the mint; no-direct and via-hub settle the admin's only upgrade path"
  claims: "1b97c9c2bbe53a46c000fdfc09e29d742591d7865922f72854edd930bcbac891"
- who: "skylenet:T-01a2a9ad-bfb9-7300-b785-1e6b6dd40c1b, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, members and mint lines with altered1 and altered2 show two of three executors gate the mint; name line 12 declares TunnelContract; no-direct and via-hub settle the upgrade path"
  claims: "02b686208ed69a85c9eb1791844e05bca17ec38b70c5648dd089023856d3b0fa"
related: []
---

## What happens

This bridge mints pumpBTC's PUMP token on Ethereum when two of its three executors sign with ECDSA. A quantum attacker who derives two of those keys can approve mints nobody paid for on the other chain, up to the token's fixed maximum supply.

## Evidence

- [The bridge's code](https://etherscan.io/address/0x972e6f1b1a51a2b4b606a67eda298d479775e18b#code) recovers each executor's signature with ecrecover. With one digit of either signature changed, a real mint fails.
- [That mint](https://etherscan.io/tx/0x81351900b8240ed9c407f22f8d66a4c9c016973f8900a69795a42f28045b7d31) created PUMP in block 26,132,341 on two signatures; the [token](https://etherscan.io/address/0xb7c0007ab75350c582d5eab1862b872b5cf53f0c) lists this bridge as a minter.
- The [bridge](https://etherscan.io/address/0xb2547f7e834be668bb64aed044b54074557a2ebe) also holds 3.0 million PUMP that users sent in to be burned.

## Reviewer notes

### Mechanism

The proxy runs TunnelContract in mint mode. executeMint and executeBurn call _checkMultiSignatures (Permissions.sol 234-280): the threshold of set 0 is two of three executors, and SigVerifier.sol 19 compares each with ecrecover's result. A mint must first be proposed: the proposer is the hub or a listed proposer, whose ordinary account key the same attacker derives. PUMP caps its supply at 1 billion; 480 million exist. updateExecutors installs a new set signed by the current one; upgradeTunnel is the admin's (one account with no code) to a version the hub's Safe registered. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 897 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x972e6f1b1a51a2b4b606a67eda298d479775e18b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0xb2547f7e834be668bb64aed044b54074557a2ebe: verified, name DelayedERC1967Proxy
- Routescan for 0x972e6f1b1a51a2b4b606a67eda298d479775e18b: verified, name TunnelContract (Sourcify none; Etherscan only a Similar Match)
- Upgrade path: the most derived _authorizeUpgrade (TunnelContract.sol 34) is empty and the public upgradeToAndCall reverts (37), so the only upgrade is upgradeTunnel (29-31), the admin's, to the version the hub returns.
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a burn refund as a loss: cancelBurn returns a pending burn to its sender after 72 hours.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader: executors, threshold and admin read; name and code taken from the verified source.
