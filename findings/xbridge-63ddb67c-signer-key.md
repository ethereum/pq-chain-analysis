---
id: xbridge-63ddb67c-signer-key
format: 2
title: "XBridge pays claims on one listed oracle's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "Any one forged oracle key plus the caller's key pays out claims; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6"
  name: "XBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6#code
  proxy_of: "0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5965851f21dae82ea7c62f87fb7c57172e9f2add"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each claim."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd"
  file: "contracts/XBridge.sol"
  line: 637
  has: "source = ecrecover(hash, v, r, s);"
  says: "the oracle message's signer is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "oracle"
  source: "0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd"
  file: "contracts/XBridge.sol"
  line: 675
  has: "require(proxies[source], XBridgeErrors.NOT_ORACLE_PROXY);"
  says: "the recovered signer must be on the stored oracle list"
  for:
  - evidence-1
  - what
- id: "setproxies"
  source: "0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd"
  file: "contracts/XBridge.sol"
  lines: [907, 916]
  has: "proxies[proxiesList[i]] = values[i];"
  says: "setProxies, callable by the admin, adds or removes oracle keys"
  for:
  - evidence-2
  - justification
  - action
- id: "admin"
  call: "0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6"
  fn: "admin()(address)"
  is: "0x8B3997e0a91DDF63585aBbC032C406F47ad45633"
  says: "the admin that can call setProxies"
  for:
  - evidence-2
  - justification
  - action
- id: "paused"
  call: "0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused"
  for:
  - evidence-2
- id: "claim"
  source: "0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd"
  file: "contracts/XBridge.sol"
  line: 702
  has: "_verifyOracle(_request, fromTokenNeed);"
  says: "every claim verifies the oracle signature before paying"
  for:
  - what
- id: "pay"
  source: "0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd"
  file: "contracts/XBridge.sol"
  line: 765
  has: "_transferToken(_request.to, _request.fromToken, _request.amount);"
  says: "a claim pays the recipient from the bridge's balance"
  for:
  - what
- id: "key-a"
  call: "0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6"
  fn: "proxies(address)(bool)"
  args: ["0x8b83d77c1584e9e1d81d3172608c045e6e5876e5"]
  is: true
  says: "the first oracle key is on the list"
  for:
  - what
- id: "key-b"
  call: "0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6"
  fn: "proxies(address)(bool)"
  args: ["0x8c22c43de39e2a33be35c5fe38d0b17b27a4dbc3"]
  is: true
  says: "a second oracle key is on the list"
  for:
  - what
- id: "owner-dead"
  call: "0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6"
  fn: "owner()(address)"
  is: "0x000000000000000000000000000000000000dead"
  says: "ownership was handed to 0x...dead, so setAdmin can no longer run"
  for:
  - notes
- id: "admin-live"
  nonce: "0x8b3997e0a91ddf63585abbc032c406f47ad45633"
  min: 500
  says: "the admin key has sent 500 transactions"
  for:
  - evidence-2
  - justification
- id: "proxy-admin-owner"
  call: "0x5965851f21dae82ea7c62f87fb7c57172e9f2add"
  fn: "owner()(address)"
  is: "0xe1c7db7575babf0d3369835678ec9b7f15c0886b"
  says: "the proxy admin is owned by 0xe1c7...886b"
  for:
  - justification
  - action
- id: "proxy-admin-owner-live"
  nonce: "0xe1c7db7575babf0d3369835678ec9b7f15c0886b"
  min: 107
  says: "that key has sent 107 transactions, so the upgrade path is live"
  for:
  - justification
  - action
- id: "eth-held"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6"]
  is: 0
  says: "the bridge holds no ETH"
  for:
  - what
- id: "oracle-a-key"
  nonce: "0x8b83d77c1584e9e1d81d3172608c045e6e5876e5"
  is: 0
  says: "the first oracle is a key that has sent no transaction"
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
  note: "tools/verify_card.py, another model, from --prepare: claim pays on one listed oracle's ECDSA signature from an MPC caller, unpaused; the admin key can change oracles and a live key can upgrade the proxy, so MEDIUM fits."
  claims: "5f6c5bfe28339458a9516e25e65e3c97d6a4ba9c0da6e23e19d015f28eff3193"
related:
- xbridge-63ddb67c-rotate-signer-before-migrating
---

## What happens

This bridge pays a claim when its permitted caller brings a message signed by one of two listed oracle keys, checked with ECDSA. A quantum attacker who derives an oracle key and the caller's can pay itself what the bridge holds, today nothing.

## Evidence

- The [verified source](https://etherscan.io/address/0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd#code) recovers the oracle signature with ecrecover and requires the signer to be on the oracle list.
- The [admin](https://etherscan.io/address/0x8b3997e0a91ddf63585abbc032c406f47ad45633) can change the oracle list with setProxies; the bridge is not paused.

## Reviewer notes

### Mechanism

claim and doBatch (onlyMPC, whenNotPaused) call _claimInternal, which calls _verifyOracle before paying the recipient. _verifyOracle decodes (message, signature) from extData; _decode recovers the signer with ecrecover over the eth_sign hash of the message (line 637); the signer must be non-zero and proxies[source] true (lines 674-675), and the message must name this chain id (sysRatio[3] = 1), this address, the source tx hash, recipient and token. setProxies (lines 907-916, onlyAdmin) sets or clears oracle keys; admin is set by setAdmin (onlyOwner). At the block the admin is 0x8b39...5633, a key with 500 transactions; it handed ownership to 0x...dead at block 26,699,442, so the admin can no longer be replaced. The proxy admin that can upgrade the bridge is owned by 0xe1c7...886b, a key with 107 transactions. The bridge has never received a token (Xatu transfers) and holds no ETH. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd
- EIP-1967 admin slot at block 26,700,000: 0x5965851f21dae82ea7c62f87fb7c57172e9f2add
- Sourcify for 0x63ddb67c2c52ab3dea62fd938dc6cd57151ac4c6: verified, name TransparentUpgradeableProxy
- Sourcify for 0xfb7b63ee06cb56af6a6c10287d85a41d85b0ecbd: verified, name XBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: owner() is 0x...dead (transferred at block 26,699,442); the admin and the proxy admin's owner are live keys; both oracle keys have sent no transaction. MpcChanged logs at blocks 22,071,038 to 22,071,041 list the permitted callers. No ERC-20 transfer to or from the bridge appears in Xatu.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at MEDIUM; corrected the owner (now 0x...dead), added the upgrade, admin and holding checks.
