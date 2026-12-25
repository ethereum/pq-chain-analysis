---
id: gateway-9c1b0319-signer-quorum
format: 2
title: "NFT gateway mints on two forgeable signer signatures"
status: candidate
severity: MEDIUM
justification: "Two forged keys mint at will; the owner can replace the signers by a direct call."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  name: "Gateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9c1b03198d29aa8a382fc8946715937e8574a9bd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a gateway that checks post-quantum signatures and give it the mint right."
evidence_level: source
checks:
- id: "recover"
  source: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  file: "src/Gateway.sol"
  lines: [550, 558]
  has: "address recovered = digest.recover(sigs[i].signature);"
  says: "each contribution is recovered with ECDSA and matched against a registered signer"
  for: [evidence-1, what, justification, action]
- id: "threshold"
  source: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  file: "src/Gateway.sol"
  line: 561
  has: "if (valid >= signatureThreshold) return true;"
  says: "enough distinct signers must contribute"
  for: [evidence-1, what, justification, action]
- id: "usage"
  source: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  file: "src/Gateway.sol"
  lines: [242, 246]
  has: "function mintNft(MintNFTRequest calldata request)"
  says: "mintNft is an attested entry point"
  for: [evidence-1, what]
- id: "setters"
  source: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  file: "src/Gateway.sol"
  lines: [169, 186]
  has: "function addSigners(address[] calldata newSigners) external onlyOwner {"
  says: "the owner replaces the signer set"
  for: [evidence-2, what, justification]
- id: "threshold-now"
  call: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  fn: "signatureThreshold()(uint256)"
  is: 2
  says: "two signers are needed at the block"
  for: [evidence-2]
- id: "owner"
  call: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  fn: "owner()(address)"
  is: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
  says: "the owner that can rotate the signers"
  for: [justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- gateway-9c1b0319-rotate-signer-before-migrating
---

## What happens

This gateway mints and refreshes NFTs on contributions that two of its stored signers signed with ECDSA. A quantum attacker who derives two keys can mint NFTs with any content it chooses.

## Evidence

- [mintNft](https://etherscan.io/address/0x9c1b03198d29aa8a382fc8946715937e8574a9bd#code) accepts contributions only when enough recover to registered signers.
- [addSigners and removeSigner](https://etherscan.io/address/0x9c1b03198d29aa8a382fc8946715937e8574a9bd#code) let the owner replace the set; the threshold is 2 at the block.

## Reviewer notes

### Mechanism

mintNft (Gateway.sol 242) and the other attested calls run _verifyContributions (534-563): each contribution's digest is recovered with ECDSA (552), distinct stored signers are counted, and signatureThreshold (2) is needed. addSigners and removeSigner are the owner's. Not a proxy. Rated MEDIUM (exposure rubric, step 3): a new gateway; the owner controls the signers meanwhile.

### Checks

- eth_getCode at block 26,700,000: 13,206 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d
- Sourcify for 0x9c1b03198d29aa8a382fc8946715937e8574a9bd: verified, name Gateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: one signer being enough: the threshold is 2.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: read for #5237 (skylenet): left a candidate; the attested mint's guards and what a forged mint gains are not on the card.

### Questions

- mintNft also needs attestedMintEnabled (true at the block; the owner's disableAttestedMint turns it off for good) and consumes the Reserve's attestedMintCapSats (10,000,000,000 sats at the block). The card should name both, and say what a forged collateral NFT lets its holder take (the gateway's debt token), so that funds-loss is shown.
- claimCollateralForRefresh and mintAndBurnNfts take the same contributions: what do they let a forger move, and are they capped?
- Can the Reserve's owner point the Reserve at a new gateway? The rating's fix, a new gateway, rests on it.
