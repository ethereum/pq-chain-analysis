---
id: contract-171ac757-signer-quorum
format: 2
title: "WUSD bridge mints on three of four executors' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Three forged executor keys mint WUSD with nothing behind it; the tunnel's admin can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  name:
  project:
  label:
  code: "bytecode"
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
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

executeMint and executeBurn (MintContract.sol lines 61-67, 135-141) call _checkMultiSignatures (Permissions.sol), which requires at least the stored threshold of signers (line 254), each a member of the executor set at the given index (line 279), and checks each signature with __checkSignature (line 248), which compares the given executor with ecrecover (SigVerifier.sol line 19). At the block the set at index 0 is four EOAs with threshold 3, and no later set exists. updateExecutors (Permissions.sol line 182) installs a new set when the current threshold signs, effective 1.5 to 5 days later (line 189). Setters that could close the path: the token's pause() and its role admin revoking MINTER_ROLE (token code unverified, holders not read), and the admin's removeProposer. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 897 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0x171ac757879d9f5004992159fc9bf3344f82d5c3: not verified; Etherscan shows only a Similar Match of 0x0d9fa5e27b7c182db5414c38fb2eb02e2be2b43e, a lead
- Sourcify and Etherscan (a Similar Match only) for 0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831: not verified; Etherscan shows only a Similar Match of 0x7bea5af5539090597c1c921be2bb85287c5e909a, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

### Questions

- Is the implementation 0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831 upgradeable? The tool did not follow its upgrade path (cannot tell which _authorizeUpgrade is the most derived); upgradeable says yes until a person reads it.
