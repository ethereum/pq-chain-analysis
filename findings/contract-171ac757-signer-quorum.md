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
  - evidence-3
  - justification
  - action
- id: "onlyadmin"
  source: "0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831"
  file: "contracts/utils/Permissions.sol"
  line: 52
  has: "require(msg.sender == getAdmin(), \"Require admin\");"
  says: "onlyAdmin requires the caller to be the stored admin, a direct call and not a signature"
  for:
  - justification
  - notes
- id: "upgrade-admin"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "upgradeTunnel(uint64)()"
  args: [20250620]
  from: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  is: "0x"
  says: "upgradeTunnel(20250620), the hub's current version, succeeds when the admin calls it"
  for:
  - justification
  - action
  - notes
- id: "upgrade-executor"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "upgradeTunnel(uint64)()"
  args: [20250620]
  from: "0x9e498dd03c5e984c105e83221aa911dec4844db5"
  reverts_with: "Require admin"
  says: "upgradeTunnel from another executor reverts"
  for:
  - notes
- id: "upgrade-disabled"
  call: "0x171ac757879d9f5004992159fc9bf3344f82d5c3"
  fn: "upgradeToAndCall(address,bytes)"
  args: ["0x000000000000000000000000000000000000dEaD", "0x"]
  from: "0x0014eb4ac6dd1473b258d088e6ef214b2bcdc53c"
  reverts_with: "Method upgradeToAndCall disabled. Use upgradeTunnel."
  says: "the direct UUPS upgrade is disabled, so upgradeTunnel is the upgrade path"
  for:
  - notes
- id: "hub-version"
  call: "0x690357e684f7661911ced0f857a5920e983853ab"
  fn: "currentTBMVersion()(uint64)"
  is: "20250620"
  says: "the hub's current tunnel version at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
related:
- tunnelcontract-171ac757-rotate-signer-before-migrating
reviews:
- who: "siriusthemaster:reader-5272, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMint needs three executors' ECDSA signatures (Permissions.sol 248-254, SigVerifier.sol 19); upgradeTunnel is the admin's direct call, which succeeds from admin 0x0014eb4a at the block."
  claims: "25d5cf7926fd043d1d2b561bf5ec1b8da7321a46f7245555a8f4c6f8c40a3667"
---

## What happens

This bridge mints Worldwide USD when three of its four executors have signed the transfer with ECDSA. A quantum attacker who derives three keys can mint WUSD with nothing behind it.

## Evidence

- [executeMint and executeBurn](https://etherscan.io/address/0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831#code) check each executor's signature with ecrecover against the stored set and need at least three.
- [updateExecutors](https://etherscan.io/address/0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831#code) installs a new set signed by the current threshold; it takes effect 1.5 to 5 days later.
- [upgradeTunnel](https://etherscan.io/address/0x7d1367a7cfbd2cdbcf8cc863520b0e708490b831#code) is admin-only, and the [admin](https://etherscan.io/address/0x171ac757879d9f5004992159fc9bf3344f82d5c3#readProxyContract) is 0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C.

## Reviewer notes

### Mechanism

executeMint and executeBurn (MintContract.sol lines 61-67, 135-141) call _checkMultiSignatures (Permissions.sol), which requires at least the stored threshold of signers (line 254), each a member of the executor set at the given index (line 279), and checks each signature with __checkSignature (line 248), which compares the given executor with ecrecover (SigVerifier.sol line 19). At the block the set at index 0 is four EOAs with threshold 3, and no later set exists. updateExecutors (Permissions.sol line 182) installs a new set when the current threshold signs, effective 1.5 to 5 days later (line 189). Setters that could close the path: the token's pause() and its role admin revoking MINTER_ROLE (token code unverified, holders not read), and the admin's removeProposer. The EIP-1967 admin slot is empty because the proxy is a DelayedERC1967Proxy with no proxy admin; the upgrade authority is the tunnel's own admin, which getAdmin() returns as 0x0014Eb4Ac6Dd1473b258d088E6EF214b2BCdc53C, an account without code. upgradeTunnel (TunnelContract.sol 29-32) is onlyProxy onlyAdmin, asks the hub 0x690357e6 for the implementation of its current TunnelBoringMachine version, and writes it to the implementation slot; upgradeToAndCall reverts "Method upgradeToAndCall disabled. Use upgradeTunnel." At the block, upgradeTunnel(20250620) from the admin succeeds and emits Upgraded to a new implementation deployed by the hub's current machine; from another executor it reverts "Require admin". Rated MEDIUM (R1/R2, the owner, 2026-12-25): a contract upgrade by the tunnel's admin, the proxy's own administration.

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
- 2026-12-25: confirmed for #5272 by siriusthemaster:reader-5272 (Grok). The open question is answered: the implementation 0x7d1367a7 is a UUPS tunnel implementation, and the proxy is upgradeable by its admin 0x0014eb4a through upgradeTunnel. MEDIUM kept.
