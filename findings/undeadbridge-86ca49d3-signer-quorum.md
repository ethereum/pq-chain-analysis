---
id: undeadbridge-86ca49d3-signer-quorum
format: 2
title: "UndeadBridge pays out on two masters' ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pay out what the bridge holds; a 3-of-5 Safe can upgrade it or replace the masters."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  name: "UndeadBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x86ca49d37015a8541642b1b5a90af0115ec61994#code
  proxy_of: "0x3af3a90c8d4e5b150ce2aba2138e71407d904202"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x27e50106b10fe0a8be899025f2ccb42934b455cb"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge so that a withdrawal also needs a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x3af3a90c8d4e5b150ce2aba2138e71407d904202"
  file: "/contracts/UndeadBridge.sol"
  line: 224
  has: "address master = ECDSAUpgradeable.recover(digest_, signatures[i]);"
  says: "each signature is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "role"
  source: "0x3af3a90c8d4e5b150ce2aba2138e71407d904202"
  file: "/contracts/UndeadBridge.sol"
  line: 225
  has: "require(hasRole(MASTER_ROLE, master), \"no role\");"
  says: "the recovered address must hold the master role"
  for:
  - evidence-1
- id: "thresholds"
  source: "0x3af3a90c8d4e5b150ce2aba2138e71407d904202"
  file: "/contracts/UndeadBridge.sol"
  lines: [231, 232]
  has: "require(powerCount >= powersRequired, \"need more powers\");"
  says: "the signatures must reach masterRequired and powersRequired"
  for:
  - evidence-1
  - what
- id: "req"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "masterRequired()(uint256)"
  is: 2
  says: "two master signatures are required"
  for:
  - evidence-1
  - what
- id: "hire"
  source: "0x3af3a90c8d4e5b150ce2aba2138e71407d904202"
  file: "/contracts/UndeadBridge.sol"
  lines: [129, 138]
  has: "function hireMaster(address _account, uint256 _power) external onlyRole(MASTER_ADMIN) {"
  says: "the master admin adds a master with a power"
  for:
  - evidence-2
- id: "fire"
  source: "0x3af3a90c8d4e5b150ce2aba2138e71407d904202"
  file: "/contracts/UndeadBridge.sol"
  lines: [140, 150]
  has: "function fireMaster(address _account) external onlyRole(MASTER_ADMIN) {"
  says: "the master admin removes a master and its power"
  for:
  - evidence-2
- id: "madmin"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0b43cb2c88b4e8fc5d4ac1352ba889b22584df0c58c4b5b589731a1c9f6f29d3", "0xf8efb9fe5786644ee126bb841ef434a86f368810"]
  is: true
  says: "the Safe 0xf8ef...8810 holds MASTER_ADMIN"
  for:
  - evidence-2
- id: "safe"
  call: "0xf8efb9fe5786644ee126bb841ef434a86f368810"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the Safe needs 3 owner signatures"
  for:
  - evidence-2
  - justification
  - action
- id: "pay"
  source: "0x3af3a90c8d4e5b150ce2aba2138e71407d904202"
  file: "/contracts/UndeadBridge.sol"
  lines: [201, 207]
  has: "IERC20Upgradeable(_token).safeTransfer(sender, _amount - feeAmount);"
  says: "after the check swapOut pays ETH or the token to the caller"
  for:
  - what
- id: "tm"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "totalMaster()(uint256)"
  is: 2
  says: "there are two masters"
  for:
  - what
- id: "pqadmin"
  call: "0x27e50106b10fe0a8be899025f2ccb42934b455cb"
  fn: "owner()(address)"
  is: "0xf8efb9fe5786644ee126bb841ef434a86f368810"
  says: "the same Safe owns the ProxyAdmin"
  for:
  - justification
  - action
- id: "enabled"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "swapOutEnabled()(bool)"
  is: true
  says: "withdrawals are enabled at the block"
  for:
  - notes
- id: "deposits"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "swapInId()(uint256)"
  is: 73
  says: "73 deposits are recorded"
  for:
  - notes
- id: "master-a"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x8b8c0776df2c2176edf6f82391c35ea4891146d7a976ee36fd07f1a6fb4ead4c", "0xcc0dce845887410fa8b7fcc5db45d9e19177efd3"]
  is: true
  says: "0xcc0d...efd3 holds MASTER_ROLE"
  for:
  - notes
- id: "master-b"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x8b8c0776df2c2176edf6f82391c35ea4891146d7a976ee36fd07f1a6fb4ead4c", "0x2b317e1caa9f34a7af45e23497c574f94e38fbfa"]
  is: true
  says: "0x2b31...fbfa holds MASTER_ROLE"
  for:
  - notes
- id: "power-a"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "masterPower(address)(uint256)"
  args: ["0xcc0dce845887410fa8b7fcc5db45d9e19177efd3"]
  is: 5
  says: "its power is 5"
  for:
  - notes
- id: "power-b"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "masterPower(address)(uint256)"
  args: ["0x2b317e1caa9f34a7af45e23497c574f94e38fbfa"]
  is: 5
  says: "its power is 5"
  for:
  - notes
- id: "powers-required"
  call: "0x86ca49d37015a8541642b1b5a90af0115ec61994"
  fn: "powersRequired()(uint256)"
  is: 10
  says: "a payout needs power 10"
  for:
  - what
  - notes
- id: "master-a-key"
  nonce: "0xcc0dce845887410fa8b7fcc5db45d9e19177efd3"
  is: 0
  says: "a key that has sent no transaction"
  for:
  - notes
- id: "master-b-key"
  nonce: "0x2b317e1caa9f34a7af45e23497c574f94e38fbfa"
  is: 0
  says: "a key that has sent no transaction"
  for:
  - notes
- id: "eth-held"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x86ca49d37015a8541642b1b5a90af0115ec61994"]
  is: 0
  says: "the bridge holds no ETH at the block"
  for:
  - what
- id: "usdc-held"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x86ca49d37015a8541642b1b5a90af0115ec61994"]
  is: 0
  says: "nor any USDC, the token its deposits used"
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swapOut pays on two master ECDSA signatures reaching power 10, enabled and unpaused; a 3-of-5 Safe owns the proxy admin, so the fix is an upgrade: MEDIUM fits."
  claims: "0b99f42941cde5488952a9e8da69fabba68fdd67f4e02e08c9133f8a93546060"
related:
- undeadbridge-86ca49d3-rotate-signer-before-migrating
---

## What happens

This bridge pays ETH or tokens to a caller who brings signatures of its two master accounts, checked with ECDSA. A quantum attacker who derives both keys can pay itself whatever the bridge holds, today nothing.

## Evidence

- [swapOut](https://etherscan.io/address/0x3af3a90c8d4e5b150ce2aba2138e71407d904202#code) recovers each signature with ECDSA, requires the master role, two signatures and the required power.
- [hireMaster and fireMaster](https://etherscan.io/address/0x3af3a90c8d4e5b150ce2aba2138e71407d904202#code) add and remove masters; the master admin role is held by a 3-of-5 Safe.

## Reviewer notes

### Mechanism

The proxy runs UndeadBridge. swapOut (lines 179-210) requires swapOutEnabled, a caller not blacklisted, an unused swap id and a signature time within receiveTime (86,400 s), then _verify (lines 213-233) recovers each signature with ECDSA, requires MASTER_ROLE, and requires masterRequired (2) signatures and powersRequired (10) power. It then pays ETH or the token to the caller and the fee to feeHolder (lines 201-207). The two masters, 0xcc0d...efd3 and 0x2b31...fbfa, each have power 5 and are keys that have sent no transaction. hireMaster and fireMaster need MASTER_ADMIN, held by a 3-of-5 Safe that also owns the proxy admin. Deposits (swapIn) need no signature; 73 are recorded. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the Safe that owns the proxy admin.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x3af3a90c8d4e5b150ce2aba2138e71407d904202
- EIP-1967 admin slot at block 26,700,000: 0x27e50106b10fe0a8be899025f2ccb42934b455cb
- Sourcify for 0x86ca49d37015a8541642b1b5a90af0115ec61994: verified, name TransparentUpgradeableProxy
- Sourcify for 0x3af3a90c8d4e5b150ce2aba2138e71407d904202: verified, name UndeadBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: both masters hold MASTER_ROLE with power 5 each; powersRequired is 10 and swapOutEnabled true; the bridge holds no ETH or USDC.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; rewrote the mechanism, named both masters and added the holding checks.
