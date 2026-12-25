---
id: erc20bridge-608b551b-signer-key
format: 2
title: "ERC20 bridge pays withdrawals on one relayer's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key withdraws the tokens held; the owner account can replace it, and the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x608b551be965f4274a4bf605a23e4a755d8fcb12"
  name: "Erc20Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x608b551be965f4274a4bf605a23e4a755d8fcb12#code
  proxy_of: "0x1178fc99d9aed87673029b6a2de09783a4db5101"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x2d927074bc0d778cc604ca7a9c3ca3301143b6db"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each withdrawal."
evidence_level: source
checks:
- id: "recover"
  source: "0x1178fc99d9aed87673029b6a2de09783a4db5101"
  file: "Erc20Bridge.sol"
  lines: [925, 983]
  has: "address recoveredAddress = digest.recover(signature);"
  says: "withdraw recovers the signer of its digest with ECDSA"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0x1178fc99d9aed87673029b6a2de09783a4db5101"
  file: "Erc20Bridge.sol"
  line: 966
  has: "require(recoveredAddress == relayer, \"Erc20Bridge: invalid signature\");"
  says: "the recovered address must equal the stored relayer"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x1178fc99d9aed87673029b6a2de09783a4db5101"
  file: "Erc20Bridge.sol"
  lines: [831, 833]
  has: "function setRelayer(address _relayer) external onlyOwner"
  says: "setRelayer replaces the relayer and is owner-only"
  for:
  - evidence-2
- id: "guard"
  source: "0x1178fc99d9aed87673029b6a2de09783a4db5101"
  file: "Erc20Bridge.sol"
  lines: [570, 572]
  has: "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"
  says: "onlyOwner requires the caller to be the owner"
  for:
  - evidence-2
- id: "relayer"
  call: "0x608b551be965f4274a4bf605a23e4a755d8fcb12"
  fn: "relayer()(address)"
  is: "0xd63FA7aaFE97728950CfC3a784A3E42ff3906373"
  says: "the proxy's stored relayer"
  for:
  - what
- id: "adminslot"
  storage: "0x608b551be965f4274a4bf605a23e4a755d8fcb12"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002d927074bc0d778cc604ca7a9c3ca3301143b6db"
  says: "the EIP-1967 admin slot names the proxy admin"
  for:
  - justification
  - action
- id: "owner"
  call: "0x608b551be965f4274a4bf605a23e4a755d8fcb12"
  fn: "owner()(address)"
  is: "0x270ee0BA3E345b582eb3880523bad58570BD95be"
  says: "the proxy's stored owner"
  for:
  - justification
  - action
- id: "fmatic-held"
  call: "0x868c4d3f643d4c2c1faaf4e5e5c79084f49dee87"
  fn: "balanceOf(address)(uint256)"
  args: ["0x608b551be965f4274a4bf605a23e4a755d8fcb12"]
  is: 14289018518867598200000
  says: "the bridge holds 14,289.02 fMATIC at the block"
  for:
  - what
  - notes
- id: "owner-eoa"
  code: "0x270ee0ba3e345b582eb3880523bad58570bd95be"
  is: empty
  says: "the owner has no code at the block"
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers the EIP-712 digest with ECDSA and requires the relayer (line 966), with no pause; setRelayer is onlyOwner; holds 14,289 fMATIC"
  claims: "ee79b39825772670378fa7c9b4335fbaa3c4aedbf77b3c043309f6a16c730398"
related:
- erc20bridge-608b551b-rotate-signer-before-migrating
---

## What happens

This bridge pays a withdrawal when its stored relayer key has signed it with ECDSA. A quantum attacker who derives that key can withdraw the tokens the bridge holds.

## Evidence

- [withdraw](https://etherscan.io/address/0x1178fc99d9aed87673029b6a2de09783a4db5101#code) recovers the signature and requires it to equal the relayer.
- [setRelayer](https://etherscan.io/address/0x1178fc99d9aed87673029b6a2de09783a4db5101#code) is restricted to the owner.

## Reviewer notes

### Mechanism

withdraw (Erc20Bridge.sol lines 925-983) checks the destination chain, a fresh deposit id, a recipient and an amount, then recovers the EIP-712 digest's signer with ECDSA and requires it to be the stored relayer (line 966). It then transfers, mints or sends ETH by the token's lock type. Nothing pauses it, so the path is live. setRelayer (lines 831-833) lets the owner, one plain account, name another ECDSA key; the proxy admin can upgrade. At the block it holds 14,289.02 fMATIC, an unpriced token. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,112 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x1178fc99d9aed87673029b6a2de09783a4db5101
- EIP-1967 admin slot at block 26,700,000: 0x2d927074bc0d778cc604ca7a9c3ca3301143b6db
- Sourcify for 0x608b551be965f4274a4bf605a23e4a755d8fcb12: verified, name TransparentUpgradeableProxy
- Sourcify for 0x1178fc99d9aed87673029b6a2de09783a4db5101: verified, name Erc20Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the mechanism written from the source, and the fMATIC it holds read.
