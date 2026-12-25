---
id: contract-171ac757-signer-quorum
format: 2
title: "WUSD bridge mints on three of four executors' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Three forged executor keys mint WUSD with nothing behind it; the tunnel's admin can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  name: "TunnelContract"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831#code"
  proxy_of: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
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
action: "Upgrade the tunnel to check post-quantum executor signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/utils/SigVerifier.sol"
  line: 19
  has: "require(signer == ecrecover(digest, v, r, s), \"Invalid signature\");"
  says: "each signature must recover to the named executor with ecrecover"
  for:
  - evidence-1
  - what
- id: "sigloop"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/utils/Permissions.sol"
  line: 248
  has: "__checkSignature(digest, r[i], yParityAndS[i], executor);"
  says: "every executor given is checked by signature"
  for:
  - evidence-1
- id: "threshold"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/utils/Permissions.sol"
  line: 254
  has: "require(executors.length >= $._exeThresholdForIndex[exeIndex], \"Does not meet threshold\");"
  says: "at least the threshold of executors must sign"
  for:
  - evidence-1
  - what
- id: "member"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/utils/Permissions.sol"
  line: 279
  has: "require(isExecutor, \"Non-executor\");"
  says: "each signer must be in the stored executor set"
  for:
  - evidence-1
- id: "rotate"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/utils/Permissions.sol"
  line: 182
  has: "function updateExecutors("
  says: "updateExecutors installs a new executor set"
  for:
  - evidence-2
- id: "rotatesig"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/utils/Permissions.sol"
  line: 200
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "updateExecutors needs the current executors' signatures"
  for:
  - evidence-2
- id: "delay"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/utils/Permissions.sol"
  lines: [189, 190]
  has: "require(activeSince > block.timestamp + 36 hours"
  says: "a new set becomes active between 1.5 and 5 days later"
  for:
  - evidence-2
- id: "mintsig"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/Tunnel/MintContract.sol"
  lines: [61, 67]
  has: "_checkMultiSignatures(digest, r, yParityAndS, executors, exeIndex);"
  says: "executeMint checks the executors' signatures"
  for:
  - what
- id: "execs"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "executorsForIndex(uint256)(address[])"
  args: [0]
  is: ["0xfeb3f9d152088d1d2e94b0d1e4f1911b72d4f25c", "0xf507c0e7298017384ec6d20f6e8365915251ebdd", "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c", "0x9e498dd03c5e984c105e83221aa911dec4844db5"]
  says: "the stored executor set has four addresses"
  for:
  - what
- id: "tokenname"
  call: "0x7cd017ca5ddb86861fa983a34b5f495c6f898c41"
  fn: "name()(string)"
  is: "Worldwide USD"
  says: "the token is Worldwide USD"
  for:
  - what
- id: "admin"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "getAdmin()(address)"
  is: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "the tunnel's admin"
  for:
  - justification
  - action
  - admin
- id: "upgrade"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/Tunnel/TunnelContract.sol"
  line: 29
  has: "function upgradeTunnel(uint64 version) public onlyProxy onlyAdmin {"
  says: "the admin upgrades the tunnel"
  for:
  - justification
  - action
- id: "upgrade-tunnel"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/Tunnel/TunnelContract.sol"
  lines: [29, 31]
  has: "function upgradeTunnel(uint64 version) public onlyProxy onlyAdmin {"
  says: "the admin upgrades the tunnel to a version the hub registered"
  for:
  - justification
  - notes
  - name
- id: "tunnel-admin"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "getAdmin()(address)"
  is: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  says: "the tunnel's admin at the block"
  for:
  - justification
  - notes
- id: "admin-key"
  code: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  is: "empty"
  says: "the admin is a key account without code"
  for:
  - notes
- id: "no-next-set"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "exeActiveSinceForIndex(uint256)(uint256)"
  args: ["1"]
  reverts: true
  says: "no second executor set is waiting to take effect"
  for:
  - notes
- id: "proposer0"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "proposerOfIndex(uint256)(address)"
  args: ["0"]
  is: "0x666d6b8a44d226150ca9058beebafe0e3ac065a2"
  says: "one proposer is listed"
  for:
  - notes
- id: "token-mint-role"
  source: "0x3ac7b6769c5e4a5c17986bd39d9d8b2e9e09227e"
  file: "contracts/ERC20F.sol"
  line: 214
  has: "function mint(address to, uint256 amount) external virtual onlyRole(MINTER_ROLE) {"
  says: "WUSD mints only for an account with MINTER_ROLE"
  for:
  - notes
- id: "token-pause-guard"
  source: "0x3ac7b6769c5e4a5c17986bd39d9d8b2e9e09227e"
  file: "contracts/ERC20F.sol"
  line: 467
  has: "function _beforeTokenTransfer(address from, address to, uint256 amount) internal virtual override whenNotPaused {"
  says: "every mint and transfer of WUSD stops while it is paused"
  for:
  - notes
- id: "token-impl"
  storage: "0x7cd017ca5ddb86861fa983a34b5f495c6f898c41"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000003ac7b6769c5e4a5c17986bd39d9d8b2e9e09227e"
  says: "the WUSD proxy runs that ERC20F implementation"
  for:
  - notes
- id: "token-unpaused"
  call: "0x7cd017ca5ddb86861fa983a34b5f495c6f898c41"
  fn: "paused()(bool)"
  is: false
  says: "WUSD is not paused at the block"
  for:
  - notes
- id: "tunnel-minter"
  call: "0x7cd017ca5ddb86861fa983a34b5f495c6f898c41"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0x171ac757879d9f5004992159fc9bf3344f82d5c3"]
  is: true
  says: "the tunnel holds WUSD's MINTER_ROLE"
  for:
  - notes
  - what
- id: "upgrade-only-tunnel"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/Tunnel/TunnelContract.sol"
  lines: [36, 38]
  has: "revert(\"Method upgradeToAndCall disabled. Use upgradeTunnel.\");"
  says: "the direct UUPS upgrade is disabled, so upgradeTunnel, the admin's, is the only way to upgrade"
  for:
  - upgradeable
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint needs three of four executors through ecrecover; WUSD unpaused and the tunnel holds MINTER_ROLE; admin upgrades through the hub"
  claims: "258c74206fc118b5ab27e8b2bd8f3ab0ccd4e02fca42acfc7d7127332b68b436"
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint needs three of four executors through ecrecover; WUSD unpaused and the tunnel holds MINTER_ROLE; upgrades only through the admin's upgradeTunnel"
  claims: "3f6bd9b6da587c4b92e9058c3edfa7eaa8c8b3f19d43113367669755c338292a"
related:
- tunnelcontract-171ac757-rotate-signer-before-migrating
---

## What happens

This bridge mints Worldwide USD when three of its four executors have signed the transfer with ECDSA. A quantum attacker who derives three keys can mint WUSD with nothing behind it.

## Evidence

- [executeMint and executeBurn](https://etherscan.io/address/0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831#code) check each executor's signature with ecrecover against the stored set and need at least three.
- [updateExecutors](https://etherscan.io/address/0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831#code) installs a new set signed by the current threshold; it takes effect 1.5 to 5 days later.

## Reviewer notes

### Mechanism

executeMint and executeBurn (MintContract.sol lines 61-67, 135-141) call _checkMultiSignatures (Permissions.sol), which requires at least the stored threshold of signers (line 254), each a member of the executor set at the given index (line 279), and checks each signature with __checkSignature (line 248), which compares the given executor with ecrecover (SigVerifier.sol line 19). At the block the set at index 0 is four EOAs with threshold 3, and no later set exists. updateExecutors (Permissions.sol line 182) installs a new set when the current threshold signs, effective 1.5 to 5 days later (line 189). WUSD mints only for MINTER_ROLE and only while not paused (ERC20F.sol 214, 467); at the block it is not paused and this tunnel holds the role. Its pause, a role revoke and the admin's removeProposer could close the path. Rated MEDIUM (exposure rubric, step 3): a contract upgrade. The path is live at the block: the tunnel has no pause, the first executor set is in force with no later set waiting, and the one listed proposer can propose. The admin, a key account without code, can upgrade the tunnel to a version the hub registered. The direct upgradeToAndCall is disabled (TunnelContract.sol 36-38), so the implementation upgrades only through upgradeTunnel.

### Checks

- eth_getCode at block 26,700,000: 897 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Routescan: the proxy and the implementation verified, the implementation as TunnelContract
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader: its source is now verified, so the name and code fields follow it; the executor sets, the proposer and the admin read at the block; MEDIUM kept (exposure rubric, step 3: a contract upgrade).

- 2026-12-24: second reader: the open question on upgradeability answered from the source; the tunnel upgrades only through its admin's upgradeTunnel.