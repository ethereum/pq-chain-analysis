---
id: mintinggateway-57bd330f-signer-quorum
format: 2
title: "Argon gateway mints ARGN on minting keys' ECDSA signatures"
status: confirmed
severity: MEDIUM
justification: "A forged minting key mints Argon tokens up to its stored collateral; the owner can upgrade the gateway."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x57bd330f43e03665564734cc7518541157b8a0af"
  name: "MintingGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x57bd330f43e03665564734cc7518541157b8a0af#code
  proxy_of: "0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6e65c2f1ca13aa8a9299cfe5552aad844d748b11"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the gateway to check post-quantum signatures from the minting keys and the council."
evidence_level: source
checks:
- id: "recover"
  source: "0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41"
  file: "project/contracts/MintingGateway.sol"
  line: 809
  has: "address signingKey = ECDSA.recoverCalldata("
  says: "each transfer-out authorization is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "collateral"
  source: "0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41"
  file: "project/contracts/MintingGateway.sol"
  lines: [829, 830]
  has: "mintingAuthorityCollateralRemaining[signingKey];"
  says: "the recovered key must hold collateral in a stored mapping"
  for:
  - evidence-1
  - what
- id: "capacity"
  source: "0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41"
  file: "project/contracts/MintingGateway.sol"
  lines: [831, 836]
  has: "revert MintingAuthorityTransferCapacityExceeded(signingKey);"
  says: "a key with too little stored collateral cannot authorize a transfer"
  for:
  - evidence-1
  - what
- id: "council-recover"
  source: "0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41"
  file: "project/contracts/MintingGateway.sol"
  line: 1167
  has: "address signer = ECDSA.recover(signedApprovalHash, signatures[index]);"
  says: "council signatures are recovered with ECDSA"
  for:
  - evidence-2
- id: "force"
  source: "0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41"
  file: "project/contracts/MintingGateway.sol"
  lines: [468, 472]
  has: "function forceUpdateActiveCouncil("
  says: "the owner can replace the council snapshot without signatures"
  for:
  - evidence-2
  - justification
  - action
- id: "token-argn"
  call: "0xf3d6b714dc93bc6c44bc766cc92f4a0d99344932"
  fn: "gateway()(address)"
  is: "0x57bd330f43e03665564734cc7518541157b8a0af"
  says: "the Argon token mints and burns only through this gateway"
  for:
  - evidence-3
- id: "token-argnot"
  call: "0x6b93a120829558c18f8cd54a96e8024ef973ce52"
  fn: "gateway()(address)"
  is: "0x57bd330f43e03665564734cc7518541157b8a0af"
  says: "the Argonot token mints and burns only through this gateway"
  for:
  - evidence-3
- id: "mint-only-gateway"
  source: "0x6b93a120829558c18f8cd54a96e8024ef973ce52"
  file: "project/contracts/CanonicalMintableBurnableERC20.sol"
  lines: [37, 39]
  has: "function mint(address to, uint256 amount) external onlyGateway {"
  says: "only the gateway can mint the canonical token"
  for:
  - evidence-3
- id: "mint"
  source: "0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41"
  file: "project/contracts/MintingGateway.sol"
  line: 878
  has: "ICanonicalToken(request.token).mint("
  says: "finalizing a transfer out mints the canonical token to the recipient"
  for:
  - what
- id: "owner"
  call: "0x57bd330f43e03665564734cc7518541157b8a0af"
  fn: "owner()(address)"
  is: "0xb110f722941be00368afcdc026ae877d153b39f2"
  says: "the owner is set at the block"
  for:
  - justification
  - action
- id: "not-paused"
  call: "0x57bd330f43e03665564734cc7518541157b8a0af"
  fn: "paused()(bool)"
  is: false
  says: "the gateway is not paused at the block"
  for:
  - notes
- id: "owner-safe"
  call: "0xb110f722941be00368afcdc026ae877d153b39f2"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "the owner is a Safe that needs 2 owner signatures"
  for:
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: finalizeTransferOutOfArgon recovers with ECDSA (809) and checks stored collateral (829-836) before minting (878); not paused; the owner, a 2-of-N Safe, can replace the council"
  claims: "567b9e716fd1a73b78cc3e743b394beeea7b420add1fa47fa6b91c8ea7d9a3ec"
related:
- mintinggateway-57bd330f-rotate-signer-before-migrating
---

## What happens

This gateway mints Argon and Argonot tokens for transfers from the Argon network when listed keys have signed them with ECDSA. A quantum attacker who derives those keys can mint tokens to itself, up to the collateral recorded for each key.

## Evidence

- [finalizeTransferOutOfArgon](https://etherscan.io/address/0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41#code) recovers each authorization with ECDSA and checks the signer's stored collateral.
- Council signatures are recovered with ECDSA too, and the [owner](https://etherscan.io/address/0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41#code) can replace the council outright.
- [The Argonot token](https://etherscan.io/address/0x6b93a120829558c18f8cd54a96e8024ef973ce52#code) mints and burns only through this gateway, and the Argon token does the same.

## Reviewer notes

### Mechanism

The proxy runs 0x0e2f9d41 since block 26,451,486. A transfer out of Argon carries authorizations: each is recovered with ECDSA.recoverCalldata (MintingGateway.sol, line 809), the key's stored collateral must cover it (lines 829 to 836), and the gateway then mints the token to the recipient (line 878). Settings and keys change through updates that a council quorum signs; the owner can replace the council without signatures (forceUpdateActiveCouncil, line 468). The gateway is not paused at the block, so the path is live. The owner is a Safe that needs 2 signatures. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,059 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41
- EIP-1967 admin slot at block 26,700,000: 0x6e65c2f1ca13aa8a9299cfe5552aad844d748b11
- Sourcify for 0x57bd330f43e03665564734cc7518541157b8a0af: verified, name TransparentUpgradeableProxy
- Sourcify for 0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41: verified, name MintingGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause and the owner Safe read.
