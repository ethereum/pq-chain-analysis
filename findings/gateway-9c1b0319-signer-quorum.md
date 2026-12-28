---
id: gateway-9c1b0319-signer-quorum
format: 2
title: "NFT gateway mints on two forgeable signer signatures"
status: confirmed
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
- id: "reserve"
  call: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  fn: "reserve()(address)"
  is: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  says: "the Reserve this gateway calls"
  for: [what, notes]
- id: "reserve-gateway"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  fn: "gateway()(address)"
  is: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
  says: "the Reserve names the owner account as its gateway, not this contract"
  for: [what, evidence-3, notes]
- id: "reserve-owner"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  fn: "owner()(address)"
  is: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
  says: "the Reserve's owner is that same account"
  for: [what, notes]
- id: "reserve-refuses"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  data: "0xfc28087b0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  reverts_with: "Reserve: caller is not gateway"
  says: "the Reserve refuses a gateway-only call from this gateway"
  for: [what, notes]
- id: "set-gateway-owner"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  data: "0x90646b4a0000000000000000000000009c1b03198d29aa8a382fc8946715937e8574a9bd"
  from: "0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d"
  is: "0x"
  says: "the owner can point the Reserve back at this gateway"
  for: [what, notes]
- id: "set-gateway-other"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  data: "0x90646b4a0000000000000000000000009c1b03198d29aa8a382fc8946715937e8574a9bd"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot change the Reserve's gateway"
  for: [notes]
- id: "attested-enabled"
  call: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  fn: "attestedMintEnabled()(bool)"
  is: true
  says: "attested minting is enabled at the block"
  for: [notes]
- id: "attested-cap"
  call: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  fn: "attestedMintCapSats()(uint256)"
  is: 10000000000
  says: "the attested mint cap is 10,000,000,000 sats"
  for: [notes]
- id: "attested-guard"
  source: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  file: "src/Gateway.sol"
  lines: [271, 272]
  has: 'require(attestedMintEnabled, "Gateway: attested mint disabled");'
  says: "mintNft requires attestedMintEnabled and consumes the attested mint cap"
  for: [notes]
- id: "refresh-owner"
  source: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  file: "src/Gateway.sol"
  lines: [468, 470]
  has: "address owner_ = reserve.outpointOwner(key);"
  says: "claimCollateralForRefresh resolves the existing NFT owner and creates a refresh claim for that owner"
  for: [notes]
- id: "settle-claim"
  source: "0x9c1b03198d29aa8a382fc8946715937e8574a9bd"
  file: "src/Gateway.sol"
  line: 517
  has: "reserve.settleAndMint(burnedKeys, mints, claimId);"
  says: "mintAndBurnNfts settles an existing claim through reserve.settleAndMint"
  for: [notes]
- id: "set-gateway-src"
  source: "0x9cf3254393551437238c75255af876b6fe4c6dc1"
  file: "src/Reserve.sol"
  line: 669
  has: "function setGateway(address gateway_) external override onlyOwner"
  says: "setGateway is onlyOwner"
  for: [what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "siriusthemaster:reader-5284, Grok"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: mintNft counts distinct stored signers recovered with ECDSA and needs 2. At the block the Reserve names the owner account as its gateway, not this contract, and setGateway is onlyOwner, so the owner can point the Reserve back. The other card at this address is PQ-17, a different issue."
  claims: "057a3953d7181e81b4ef895c6529863a8bd2c28102cff29c705ed4c1a35ce4fe"
related:
- gateway-9c1b0319-rotate-signer-before-migrating
---

## What happens

This gateway mints and refreshes NFTs on contributions two stored signers signed with ECDSA. An attacker who derives two keys can mint NFTs of any content. The Reserve names the owner's account as its gateway, not this contract, so the signed mint is not accepted today; the owner can point it back.

## Evidence

- [mintNft](https://etherscan.io/address/0x9c1b03198d29aa8a382fc8946715937e8574a9bd#code) accepts contributions only when enough recover to registered signers.
- [addSigners and removeSigner](https://etherscan.io/address/0x9c1b03198d29aa8a382fc8946715937e8574a9bd#code) let the owner replace the set; the threshold is 2 at the block.
- The [Reserve](https://etherscan.io/address/0x9cf3254393551437238c75255af876b6fe4c6dc1#readContract) names the owner account as its gateway, and that owner can point it back with setGateway.

## Reviewer notes

### Mechanism

mintNft (Gateway.sol 242) and the other attested calls run _verifyContributions (534-563): each contribution's digest is recovered with ECDSA (552), distinct stored signers are counted, and signatureThreshold (2) is needed. addSigners and removeSigner are the owner's. Not a proxy. mintNft requires attestedMintEnabled (true at the block) and consumes attestedMintCapSats (10,000,000,000 at the block). claimCollateralForRefresh creates a refresh claim for the existing NFT owner. mintAndBurnNfts settles a claim through reserve.settleAndMint. Both use the same contribution check, and the Reserve gates those calls with onlyGateway. At the block, Reserve.gateway() is the owner EOA 0x8b4efcdf003d0ac449eee4956f56c2def4ffd43d, not this gateway. A gateway-only Reserve call from this gateway reverts "Reserve: caller is not gateway". setGateway is onlyOwner, so the owner can point the Reserve back at this gateway or at a new one. The signed mint is not accepted by the Reserve today. Rated MEDIUM (exposure rubric, step 3): a new gateway; the owner controls the signers meanwhile.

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
- 2026-12-25: confirmed for #5284 by siriusthemaster:reader-5284 (Grok). The Reserve names the owner's account, which can point it back. The attested mint guards are recorded: attestedMintEnabled is true and attestedMintCapSats is 10,000,000,000. claimCollateralForRefresh creates a refresh claim for the existing NFT owner, and mintAndBurnNfts settles a claim through reserve.settleAndMint. MEDIUM kept as filed.
