---
id: gatewayverifier-4237f965-signer-quorum
format: 2
title: "Gateway verifier counts two of three signers' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged signer keys pass every signed action of the gateway; its owner can replace signers only."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4237f965b1646d28303f33925f14d8e84c27b46c"
  name: "GatewayVerifier"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4237f965b1646d28303f33925f14d8e84c27b46c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway and verifier that check post-quantum signatures."
evidence_level: source
checks:
- id: "count"
  source: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  file: "src/GatewayVerifier.sol"
  lines: [42, 56]
  has: "if (recovered == signers[j] && !seen[j]) {"
  says: "verify counts each fresh signature whose recovered address is a listed signer, once per signer, against the threshold"
  for:
  - evidence-1
  - what
- id: "oz-revert"
  source: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  file: "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol"
  lines: [191, 277]
  has: "revert ECDSAInvalidSignature();"
  says: "the ECDSA library reverts when the recovered address is zero"
  for:
  - evidence-1
- id: "bc-revert"
  bytecode: "0x4237f965b1646d28303f33925f14d8e84c27b46c"
  has: "63f645eedf"
  says: "the code at this address carries the ECDSAInvalidSignature revert"
  for:
  - evidence-1
- id: "add"
  source: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  file: "src/Gateway.sol"
  lines: [186, 196]
  has: "function addSigners(address[] calldata newSigners) external onlyOwner {"
  says: "the owner adds signers"
  for:
  - evidence-2
  - justification
  - action
- id: "remove"
  source: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  file: "src/Gateway.sol"
  lines: [198, 209]
  has: "function removeSigner(address signer) external onlyOwner {"
  says: "the owner removes a signer from the list"
  for:
  - evidence-2
- id: "owner"
  call: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  fn: "owner()(address)"
  is: "0xdf77830fc5c9cf6f7093b72e84f852a23533291b"
  says: "the gateway's owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "owner-can-remove"
  call: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  data: "0x0e316ab7000000000000000000000000d472ab6eb662edb0a3b4919b1e788ad545df7193"
  from: "0xdf77830fc5c9cf6f7093b72e84f852a23533291b"
  is: "0x"
  says: "removeSigner called by the owner succeeds at the block"
  for:
  - evidence-2
- id: "recover"
  source: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  file: "src/GatewayVerifier.sol"
  lines: [47, 48]
  has: ".toEthSignedMessageHash().recover(sigs[i].signature);"
  says: "each signature is recovered with ECDSA"
  for:
  - what
- id: "threshold"
  call: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  fn: "signatureThreshold()(uint256)"
  is: 2
  says: "two of them must sign"
  for:
  - what
- id: "mint"
  source: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  file: "src/Gateway.sol"
  lines: [387, 396]
  has: "_verifyContributions(prefix, request.signerSetSignatureContributions),"
  says: "the gateway mints a collateral NFT to a user only after the verifier accepts the signers' contributions"
  for:
  - what
- id: "gateway-uses"
  call: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  fn: "signatureVerifier()(address)"
  is: "0x4237f965b1646d28303f33925f14d8e84c27b46c"
  says: "the gateway names this contract as its signature verifier"
  for:
  - what
  - notes
- id: "mint-enabled"
  call: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  fn: "attestedMintEnabled()(bool)"
  is: true
  says: "the gateway's attested mints are enabled at the block"
  for:
  - notes
- id: "reserve-gateway"
  call: "0xa202f2f0efdd53be7d07cfb081621e0be7ecd33e"
  fn: "gateway()(address)"
  is: "0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac"
  says: "the gateway's reserve names that gateway"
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
  note: "tools/verify_card.py, another model, from --prepare: verify recovers with ECDSA (47-48) and counts listed signers to threshold 2 (42-56); the gateway names this verifier, mints are enabled and its reserve names the gateway"
  claims: "a84ea91f718940580c2bd5b625af267dcbddf9e396a4b9934662777ad20118d4"
related:
- gatewayverifier-4237f965-rotate-signer-before-migrating
---

## What happens

This contract checks signatures for a gateway that mints NFTs backed by Bitcoin collateral. Two of three signers must sign with ECDSA. A quantum attacker who derives two of those keys can get false collateral approved.

## Evidence

- [verify](https://repo.sourcify.dev/1/0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac) recovers each fresh signature with ECDSA, which reverts on an empty result, and matches it against the gateway's signers.
- The gateway's owner, an account in use, can [add and remove signers](https://repo.sourcify.dev/1/0xc2fc24a84f2c3b76710287b87eee00ff9cee3fac); other callers are refused.

## Reviewer notes

### Mechanism

The gateway (0xc2fc24a8…) deploys this verifier in its constructor and calls verify from _verifyContributions for every signed action (mintNft, attestCoverage, settleLiquidationCascade, claimCollateralForRefresh, cancelUnissuedClaim, mintAndBurnNfts). verify (GatewayVerifier.sol lines 29-59) reads the gateway's signers, threshold, 600-second freshness window and domain; for each fresh contribution it recovers the signer with OpenZeppelin ECDSA.recover over an eth-signed hash of domain, prefix and timestamp, counts each distinct listed signer once, and returns true as soon as the count reaches the threshold. The gateway's owner (an EOA at nonce 159) can call addSigners, removeSigner and setSignatureThreshold (Gateway.sol lines 186-216). At the block the gateway names this verifier, its attested mints are enabled and its reserve names it as gateway, so the signed path is live. Rated MEDIUM (exposure rubric, step 3): the code can't be upgraded, so the fix is a new gateway.

### Checks

- eth_getCode at block 26,700,000: 2,098 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify for 0x4237f965b1646d28303f33925f14d8e84c27b46c: verified, name GatewayVerifier
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the gateway's use of this verifier, its mint flag and its reserve read.
