---
id: gateway-77d8b2ee-signer-quorum
format: 2
title: "Gateway mints and settles on two of three signers' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged signer keys mint and settle at will; the owner key can replace signers, not the scheme."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  name: "Gateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdf77830fc5c9cf6f7093b72e84f852a23533291b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks post-quantum signatures and move the minting right to it."
evidence_level: source
checks:
- id: "src-recover"
  source: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  file: "src/Gateway.sol"
  has: "address recovered = digest.recover(sigs[i].signature);"
  says: "each signature is recovered with ECDSA"
  line: 585
  for:
  - evidence-1
- id: "src-ecrecover"
  source: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  file: "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol"
  has: "address signer = ecrecover(hash, v, r, s);"
  says: "the ECDSA library calls the ecrecover precompile"
  line: 190
  for:
  - evidence-1
- id: "src-match"
  source: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  file: "src/Gateway.sol"
  has: "if (recovered == signers[j] && !seen[j]) {"
  says: "a recovered address counts only if it is in the stored signer list"
  line: 588
  for:
  - evidence-1
- id: "src-add"
  source: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  file: "src/Gateway.sol"
  has: "function addSigners(address[] calldata newSigners) external onlyOwner {"
  says: "only the owner adds signers"
  line: 128
  for:
  - evidence-2
- id: "src-remove"
  source: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  file: "src/Gateway.sol"
  has: "function removeSigner(address signer) external onlyOwner {"
  says: "only the owner removes a signer"
  line: 140
  for:
  - evidence-2
- id: "src-thresh"
  source: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  file: "src/Gateway.sol"
  has: "function setSignatureThreshold(uint256 newThreshold) external onlyOwner {"
  says: "only the owner sets the threshold"
  line: 153
  for:
  - evidence-2
- id: "tx"
  tx: "0x5c5b41f041d33bfba92805faad345a7166411d0e6f2ba4bef813bcf81cab959f"
  to: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  ok: true
  says: "a real mintNft call that recovered two of the signers succeeded"
  for:
  - evidence-3
- id: "signers"
  call: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  fn: "getSigners()(address[])"
  is: ["0xebf5e192f7e6019061fef12b60fd6aa4e5c3b91c", "0x3b71a157e1c1d2c6674ae107744a05d891001bf2", "0xd54adce4af565514c37d22905219ba78f7a80984"]
  says: "three signers are stored"
  for:
  - what
- id: "threshold"
  call: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  fn: "signatureThreshold()(uint256)"
  is: 2
  says: "two signatures are required"
  for:
  - what
- id: "owner"
  call: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  fn: "owner()(address)"
  is: "0xdf77830fc5c9cf6f7093b72e84f852a23533291b"
  says: "the owner is this address"
  for:
  - what
  - justification
  - action
- id: "add"
  call: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  data: "0xe8906a2d000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111"
  from: "0xdf77830fc5c9cf6f7093b72e84f852a23533291b"
  is: ""
  says: "the owner can add a signer"
  for:
  - what
- id: "remove"
  call: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  data: "0x0e316ab7000000000000000000000000d54adce4af565514c37d22905219ba78f7a80984"
  from: "0xdf77830fc5c9cf6f7093b72e84f852a23533291b"
  is: ""
  says: "the owner can remove a signer"
  for:
  - what
- id: "thresh"
  call: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  data: "0xbbde53740000000000000000000000000000000000000000000000000000000000000001"
  from: "0xdf77830fc5c9cf6f7093b72e84f852a23533291b"
  is: ""
  says: "the owner can change the threshold"
  for:
  - what
- id: "src-gate"
  source: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  file: "src/Gateway.sol"
  has: "require(attestedMintEnabled, \"Gateway: attested mint disabled\");"
  says: "signed mints also need attestedMintEnabled"
  line: 301
  for:
  - justification
  - action
- id: "mint-enabled"
  call: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  fn: "attestedMintEnabled()(bool)"
  is: true
  says: "attested mints are enabled at the block"
  for:
  - notes
- id: "reserve-gateway"
  call: "0x5c5d05c18793b0c2d9a7bcd2fbf3b7103deb1502"
  fn: "gateway()(address)"
  is: "0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d"
  says: "the reserve names this contract as its gateway"
  for:
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Gateway.sol 585-588 recovers with ECDSA and counts stored signers, threshold 2 of 3; attestedMintEnabled true and the reserve names this gateway; owner-only signer setters"
  claims: "8cba019ac1337fdfae66cc113d1836174999d244187b68fdf86971702a807f78"
related:
- gateway-77d8b2ee-rotate-signer-before-migrating
---

## What happens

This gateway mints tokens, moves vault coverage and settles liquidations when two of its three signers approve with ECDSA. A quantum attacker who derives two of those keys can mint and settle as it likes.

## Evidence

- The [verified signer check](https://repo.sourcify.dev/1/0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d) recovers each signature with ecrecover and counts only addresses in the stored signer list.
- In the [verified code](https://repo.sourcify.dev/1/0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d), addSigners, removeSigner and setSignatureThreshold are owner-only.
- A [mint request](https://etherscan.io/tx/0x5c5b41f041d33bfba92805faad345a7166411d0e6f2ba4bef813bcf81cab959f) signed by two of the stored signers succeeded.

## Reviewer notes

### Mechanism

Gateway.sol (verified on Sourcify, exact match). It guards mintNft (297), attestCoverage (218), registerVaultScript (262), settleLiquidationCascade (504), claimCollateralForRefresh (520) and mintAndBurnNfts (547). addSigners, removeSigner and setSignatureThreshold are onlyOwner (128, 140, 153); the owner is an EOA with 159 transactions, and eth_call from it succeeds. At the block attestedMintEnabled is true and the reserve 0x5c5d05c1 names this contract as its gateway, so the signed path is live. Not a proxy; recovery forwards all gas. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new gateway.

### Checks

- eth_getCode at block 26,700,000: 18,672 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xdf77830fc5c9cf6f7093b72e84f852a23533291b
- Sourcify for 0x77d8b2ee061f472aecfdc2c39dfb4131b83ab28d: verified, name Gateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the mint flag and the reserve's gateway read, and an unbacked replay sentence dropped.
