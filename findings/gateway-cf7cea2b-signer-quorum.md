---
id: gateway-cf7cea2b-signer-quorum
format: 2
title: "Bitcoin-backed loans rest on two of three forgeable signer keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys fake Bitcoin collateral and borrow from the pool; its owner can swap the gateway."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  name: "Gateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3#code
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
action: "Deploy a gateway that checks post-quantum signer signatures and point the reserve at it."
evidence_level: executed
checks:
- id: "real"
  call: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  data: "0x250c04c3000000000000000000000000a2263e0aad3dac5e974ee07e81396030b7c72f313e37f6e0f151d74fe373a454c4a08871ddc14accdc6ca157c084291d931f075edc23e21dd5e4a398679940c91ef10f9a26adabfa732b8139526ada06a1bfd9cf0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000002a3a589791b4268003d33f3229366f44d029707a0acc80271e65062f8fe007b5320fd1558cd6c80180000000000000000000000000000000000000000000000000000000000000001a7912ba771dab62930270ec951e0fcd25c9b9636f1abb43f9e32470441edb101000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006b1a7cc60000000000000000000000000000000000000000000000000000000000000041262492249b9a3b3095a8e756c2d364f8be372661a09c88bddfbc6cbcf0a58a662e3acee66eec37666e4998c2a30050f9d2b5d3b36f0fbc5b4bc793e84cc57cdb1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006b1a7cc60000000000000000000000000000000000000000000000000000000000000041d6494e1ed27189ef6bb075333cc1bc48bcf5d2dc40d2d946a491c3b4e8d7676525a4e0c955d88a69d2aebef01cd35cecd55f7ce32848ce486a2a27da9624af7b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006b1a7cc60000000000000000000000000000000000000000000000000000000000000041d81f18592c7402418cdc92f5dd3316322540be0170cc64323c43ca1c2a0d1e4415bc4d8929e32b3588fc9ba896295dc29df39b72ad2198d9346ad407a44c62471c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa2263e0aad3dac5e974ee07e81396030b7c72f31"
  at: 26599158
  is: "0x"
  says: "a real coverage attestation, run again just before its block, succeeds"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  data: "0x250c04c3000000000000000000000000a2263e0aad3dac5e974ee07e81396030b7c72f313e37f6e0f151d74fe373a454c4a08871ddc14accdc6ca157c084291d931f075edc23e21dd5e4a398679940c91ef10f9a26adabfa732b8139526ada06a1bfd9cf0000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000002a3a589791b4268003d33f3229366f44d029707a0acc80271e65062f8fe007b5320fd1558cd6c80180000000000000000000000000000000000000000000000000000000000000001a7912ba771dab62930270ec951e0fcd25c9b9636f1abb43f9e32470441edb101000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006b1a7cc60000000000000000000000000000000000000000000000000000000000000041262492249b9a3b3095a80756c2d364f8be372661a09c88bddfbc6cbcf0a58a662e3acee66eec37666e4998c2a30050f9d2b5d3b36f0fbc5b4bc793e84cc57cdb1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006b1a7cc60000000000000000000000000000000000000000000000000000000000000041d6494e1ed27189ef6bb005333cc1bc48bcf5d2dc40d2d946a491c3b4e8d7676525a4e0c955d88a69d2aebef01cd35cecd55f7ce32848ce486a2a27da9624af7b1b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000006b1a7cc60000000000000000000000000000000000000000000000000000000000000041d81f18592c7402418cdc92f5dd3316322540be0170cc64323c43ca1c2a0d1e4415bc4d8929e32b3588fc9ba896295dc29df39b72ad2198d9346ad407a44c62471c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa2263e0aad3dac5e974ee07e81396030b7c72f31"
  at: 26599158
  reverts: true
  says: "with one digit changed in each of two signatures, the same attestation reverts"
  for:
  - what
  - evidence-1
  - justification
- id: "real-tx"
  tx: "0x237edf9ab6bb46fcaaac55600ac17777d73d468925730364dfd0bcc8dd270255"
  to: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  ok: true
  says: "the attestation succeeded"
  for:
  - evidence-2
- id: "recover"
  source: "0x471efe74c950bfa08d02e940246295260533ef54"
  file: "src/GatewayVerifier.sol"
  line: 48
  has: ".toEthSignedMessageHash().recover(sigs[i].signature);"
  says: "each signature is recovered with ECDSA"
  for:
  - what
  - evidence-1
  - justification
- id: "pass"
  source: "0x471efe74c950bfa08d02e940246295260533ef54"
  file: "src/GatewayVerifier.sol"
  line: 56
  has: "if (valid >= threshold) return true;"
  says: "the threshold of distinct signers is enough"
  for:
  - what
  - evidence-1
- id: "signers"
  call: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  fn: "getSigners()(address[])"
  is: ["0xd472ab6eb662edb0a3b4919b1e788ad545df7193", "0x7965a9606c2846fb0ba86a1c81682fedde05b378", "0x565cae879741d508ef4cfa8d18c3497faf7f3d10"]
  says: "there are three signers"
  for:
  - what
  - evidence-1
- id: "threshold"
  call: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  fn: "signatureThreshold()(uint256)"
  is: 2
  says: "two are enough"
  for:
  - what
  - evidence-1
  - justification
- id: "verifier"
  call: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  fn: "signatureVerifier()(address)"
  is: "0x471efe74c950bfa08d02e940246295260533ef54"
  says: "the gateway asks this verifier"
  for:
  - what
  - evidence-1
- id: "mint"
  source: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  file: "src/Gateway.sol"
  line: 390
  has: "_verifyContributions(prefix, request.signerSetSignatureContributions),"
  says: "recording a deposit needs only the signer check"
  for:
  - what
  - justification
- id: "on"
  call: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  fn: "attestedMintEnabled()(bool)"
  is: true
  says: "deposits recorded on signatures alone are enabled"
  for:
  - what
  - notes
- id: "spv"
  call: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  fn: "spvAdapter()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no Bitcoin proof adapter is set"
  for:
  - what
  - notes
- id: "pool"
  call: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  fn: "lendingPool()(address)"
  is: "0x7d791006a910d2c84d56639ca90768cd6357c5b7"
  says: "the gateway sets covered debt in this pool"
  for:
  - what
  - evidence-3
- id: "lend"
  source: "0x7d791006a910d2c84d56639ca90768cd6357c5b7"
  file: "src/SimplePool.sol"
  line: 311
  has: "underlyingAsset.safeTransfer(msg.sender, amount);"
  says: "borrow pays USDC to the borrower"
  for:
  - what
  - justification
- id: "bal-a0b8"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7d791006a910d2c84d56639ca90768cd6357c5b7"]
  is: 1825025332
  says: "the pool holds this USDC"
  for:
  - what
  - evidence-3
- id: "cap"
  call: "0x7d791006a910d2c84d56639ca90768cd6357c5b7"
  fn: "borrowCap()(uint256)"
  is: 1000000000
  says: "at most 1,000 USDC may be borrowed in all"
  for:
  - what
  - evidence-3
- id: "cap1"
  call: "0x7d791006a910d2c84d56639ca90768cd6357c5b7"
  fn: "borrowerCap()(uint256)"
  is: 100000000
  says: "100 USDC per borrower"
  for:
  - what
  - evidence-3
- id: "unpaused"
  call: "0x7d791006a910d2c84d56639ca90768cd6357c5b7"
  fn: "paused()(bool)"
  is: false
  says: "the pool is not paused"
  for:
  - notes
- id: "swap"
  source: "0xff31b2ab1939bf1df377c9080ca9d6d9e1daa767"
  file: "src/Reserve.sol"
  line: 601
  has: "function setGateway(address gateway_) external override onlyOwner {"
  says: "the owner can point the reserve at a new gateway"
  for:
  - justification
  - action
  - upgradeable
- id: "final"
  storage: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the gateway is not a proxy"
  for:
  - upgradeable
- id: "owner-key"
  code: "0xdf77830fc5c9cf6f7093b72e84f852a23533291b"
  is: "empty"
  says: "the gateway's owner has no code: one plain key"
  for:
  - what
  - notes
- id: "add"
  source: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  file: "src/Gateway.sol"
  line: 187
  has: "function addSigners(address[] calldata newSigners) external onlyOwner {"
  says: "the owner adds signers"
  for:
  - what
  - notes
- id: "thr-set"
  source: "0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3"
  file: "src/Gateway.sol"
  line: 212
  has: "function setSignatureThreshold(uint256 newThreshold) external onlyOwner {"
  says: "and sets the threshold"
  for:
  - what
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: recover and pass lines with signers 3, threshold 2 and altered settle the quorum; mint, lend, caps and spv settle what it backs; owner-key, add and thr-set show the owner key"
  claims: "1b8800b01d47fef6ff4bcb8b3ad8f444aa31333b04eef85faddd57f560fe147f"
related: []
---

## What happens

This contract records Bitcoin collateral for a USDC lending pool. It believes a deposit exists when two of its three signers say so with ECDSA. A quantum attacker who derives two keys, or the owner's one key, can record collateral that isn't there and borrow the lenders' USDC, up to the pool's caps.

## Evidence

- [The verifier](https://etherscan.io/address/0x471efe74c950bfa08d02e940246295260533ef54#code) recovers each signature with ECDSA and passes at two of three signers; with two signatures changed, a real attestation is refused.
- [An attestation](https://etherscan.io/tx/0x237edf9ab6bb46fcaaac55600ac17777d73d468925730364dfd0bcc8dd270255) passed in block 26,599,159.
- The [lending pool](https://etherscan.io/address/0x7d791006a910d2c84d56639ca90768cd6357c5b7) it feeds holds 1,825 USDC; at most 1,000 USDC can be out on loan, 100 per borrower.

## Reviewer notes

### Mechanism

mintNft (Gateway.sol 372) records a Bitcoin deposit as an NFT and attestCoverageV3 (263) sets how much debt it covers; both only check _verifyContributions, which GatewayVerifier.sol answers at signatureThreshold distinct signers. SimplePool.borrow then lends USDC against the NFT and the covered debt. borrowCap is 1,000 USDC and borrowerCap 100 USDC at the block. No Bitcoin proof is checked: spvAdapter is the zero address. The owner, one account with no code, can add signers and set the threshold, which keeps ECDSA; Reserve.setGateway lets it point the reserve at a new gateway. Rated MEDIUM (exposure rubric, step 3): a new gateway must be deployed.

### Checks

- eth_getCode at block 26,700,000: 22,473 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0xdf77830fc5c9cf6f7093b72e84f852a23533291b
- Sourcify for 0xcf7cea2b23e679b49cfd3e30b8d2aad23100dfb3: verified, name Gateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a pause or wind-down in force: paused() is false and windDownEpoch() is 0.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader: signers, threshold, caps and owner read; the owner is one plain key.
