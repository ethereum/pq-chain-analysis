---
id: bitvmbridge-6e7e1065-signer-key
format: 2
title: "BitVM bridge releases YBTC on one unlocker's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged unlocker key plus the caller's key releases the YBTC the bridge holds; a 3-signer Safe can upgrade it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45"
  name: "BitVMBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45#code
  proxy_of: "0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2728df4d22253004c017675bd609962cd641d797"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each payout."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f"
  file: "contracts/BitVMBridge.sol"
  line: 247
  has: "address signer = signHash.recover(signature);"
  says: "unlock recovers the signer from the signed hash with ECDSA"
  for:
  - evidence-1
  - what
- id: "rolecheck"
  source: "0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f"
  file: "contracts/BitVMBridge.sol"
  line: 248
  has: "require(hasRole(UnlockRole, signer), \"signer not unlocker\");"
  says: "the recovered signer must hold the unlocker role"
  for:
  - evidence-1
  - what
- id: "unlocker"
  call: "0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xb629696b320867c6d3facf7cc31a50485108c266321f3c1490a99980e931e0a3", 0]
  is: "0x67857aa0824e9ba181a5df4aaa5e348f14b5d886"
  says: "the unlocker role's member at the block is 0x67857aa0824e9ba181a5df4aaa5e348f14b5d886"
  for:
  - evidence-2
- id: "unlockercount"
  call: "0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xb629696b320867c6d3facf7cc31a50485108c266321f3c1490a99980e931e0a3"]
  is: 1
  says: "one account holds the unlocker role at the block"
  for:
  - evidence-2
- id: "caller"
  call: "0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xa5a559c0e99bac90d2fb5e170ec52bc7fa28e1d86ad99c6e079d07185aa5f592", 0]
  is: "0x231d7f1163c2460ef8e8fa940ee958b6f278c3fb"
  says: "the caller role's member at the block is 0x231d7f1163c2460ef8e8fa940ee958b6f278c3fb"
  for:
  - evidence-2
- id: "callercount"
  call: "0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xa5a559c0e99bac90d2fb5e170ec52bc7fa28e1d86ad99c6e079d07185aa5f592"]
  is: 1
  says: "one account holds the caller role at the block"
  for:
  - evidence-2
- id: "admin"
  call: "0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", 0]
  is: "0x2728df4d22253004c017675bd609962cd641d797"
  says: "the admin role's member at the block is 0x2728df4d22253004c017675bd609962cd641d797"
  for:
  - evidence-3
  - justification
  - action
  - admin
- id: "roleadmin"
  call: "0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0xb629696b320867c6d3facf7cc31a50485108c266321f3c1490a99980e931e0a3"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the unlocker role is administered by the default admin role"
  for:
  - evidence-3
- id: "grant"
  source: "0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f"
  file: "@openzeppelin/contracts/access/AccessControl.sol"
  line: 122
  has: "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"
  says: "the role's admin can grant the unlocker role to a new account"
  for:
  - evidence-3
- id: "revoke"
  source: "0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f"
  file: "@openzeppelin/contracts/access/AccessControl.sol"
  line: 137
  has: "function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"
  says: "the role's admin can revoke the unlocker role from the old account"
  for:
  - evidence-3
- id: "transfer"
  source: "0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f"
  file: "contracts/BitVMBridge.sol"
  line: 250
  has: "bridgeToken.safeTransfer(to, amount);"
  says: "an accepted signature releases the bridge token to the recipient"
  for:
  - what
- id: "upgrade"
  source: "0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f"
  file: "contracts/BitVMBridge.sol"
  lines: [115, 117]
  has: "internal override onlyRole(DEFAULT_ADMIN_ROLE) {}"
  says: "the admin role can upgrade the implementation"
  for:
  - justification
  - action
- id: "not-paused"
  call: "0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "ybtc-held"
  call: "0xd9e3719f53b61047d5bbbe9e3fb18ea1e07b1b02"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45"]
  is: 0
  says: "the bridge holds no YBTC at the block"
  for:
  - what
  - notes
- id: "admin-safe"
  call: "0x2728df4d22253004c017675bd609962cd641d797"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the admin is a Safe that needs 3 owner signatures"
  for:
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: unlock recovers the signer with ECDSA (line 247) and needs UnlockRole (line 248); one unlocker and one caller; not paused; YBTC balance 0 as stated"
  claims: "81b97b1320dc6e3e4b4236086541f059b27aba2f2b8ae26c3cf3a295ee81bb0b"
related:
- bitvmbridge-6e7e1065-rotate-signer-before-migrating
---

## What happens

This bridge releases YBTC when a permitted caller brings a payout signed by the one account with the unlocker role, checked with ECDSA. A quantum attacker who derives both accounts' keys can release whatever YBTC the bridge holds; it holds none at the block.

## Evidence

- The [verified source](https://etherscan.io/address/0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f#code) recovers the signer with ECDSA and requires the unlocker role.
- The unlocker role has [one holder](https://etherscan.io/address/0x67857aa0824e9ba181a5df4aaa5e348f14b5d886), and so does the caller role.
- The [admin contract](https://etherscan.io/address/0x2728df4D22253004C017675bd609962cD641D797) holds the role that can grant and revoke the unlocker role.

## Reviewer notes

### Mechanism

BitVMBridge.unlock (contracts/BitVMBridge.sol lines 218-255) is callable only by CallerRole while unpaused. It hashes chainSelector, _txHash, chainId, to, amount and salt, recovers the signer with ECDSA.recover (line 247), requires hasRole(UnlockRole, signer) (line 248) and transfers bridgeToken to `to` (line 250). UnlockRole is an AccessControl role whose admin is DEFAULT_ADMIN_ROLE; grantRole/revokeRole (AccessControl.sol lines 122-139) let that admin replace the member. At the block the bridge is not paused, so the signed path is live, but it holds no YBTC: liquidity providers add and remove it (addLiquidity, removeLiquidity), and its last YBTC transfer was in block 25,328,716. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the admin, a Safe that needs 3 signatures.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f can upgrade: _authorizeUpgrade in BitVMBridge does not always revert
- Sourcify for 0x6e7e1065cfe1db716a9eac6cf4635c9f765d3d45: verified, name ERC1967Proxy
- Sourcify for 0x823b1135c18c6e5ded26a67fce3cf48e209b4b3f: verified, name BitVMBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Value: no ETH and no YBTC at the block; Xatu shows no other token it keeps besides an unsolicited one.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause and the bridge's empty YBTC balance read, and the admin Safe's threshold added.
