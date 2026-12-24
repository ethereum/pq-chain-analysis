---
id: mintinggateway-57bd330f-signer-quorum
format: 2
title: "Argon gateway mints ARGN on minting keys' ECDSA signatures"
status: candidate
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
  source: "0x3564eb5e11033d43ffff8edb58dd3d23eb932f00"
  file: "project/contracts/MintingGateway.sol"
  line: 723
  has: "address signingKey = ECDSA.recoverCalldata("
  says: "each transfer-out authorization is recovered with ECDSA"
  for:
  - evidence-1
  - what
- id: "collateral"
  source: "0x3564eb5e11033d43ffff8edb58dd3d23eb932f00"
  file: "project/contracts/MintingGateway.sol"
  lines: [737, 738]
  has: "collateralRemaining = mintingAuthorityCollateralRemaining[signingKey];"
  says: "the recovered key must hold collateral in a stored mapping"
  for:
  - evidence-1
  - what
- id: "capacity"
  source: "0x3564eb5e11033d43ffff8edb58dd3d23eb932f00"
  file: "project/contracts/MintingGateway.sol"
  lines: [739, 744]
  has: "revert MintingAuthorityTransferCapacityExceeded(signingKey);"
  says: "a key with too little stored collateral cannot authorize a transfer"
  for:
  - evidence-1
  - what
- id: "mint"
  source: "0x3564eb5e11033d43ffff8edb58dd3d23eb932f00"
  file: "project/contracts/MintingGateway.sol"
  line: 786
  has: "ICanonicalToken(request.token).mint("
  says: "finalizing a transfer out mints the canonical token to the recipient"
  for:
  - evidence-1
  - what
- id: "council-recover"
  source: "0x3564eb5e11033d43ffff8edb58dd3d23eb932f00"
  file: "project/contracts/MintingGateway.sol"
  line: 1061
  has: "address signer = ECDSA.recover(signedApprovalHash, signatures[index]);"
  says: "council signatures are recovered with ECDSA"
  for:
  - evidence-2
- id: "council-match"
  source: "0x3564eb5e11033d43ffff8edb58dd3d23eb932f00"
  file: "project/contracts/MintingGateway.sol"
  lines: [1064, 1069]
  has: "revert InvalidGlobalIssuanceCouncilMember(index);"
  says: "a recovered signer must be one of the stored council signers"
  for:
  - evidence-2
- id: "border"
  source: "0x3564eb5e11033d43ffff8edb58dd3d23eb932f00"
  file: "project/contracts/MintingGateway.sol"
  lines: [560, 571]
  has: "_requireCouncilQuorum("
  says: "a batch is applied only after the council quorum signs its chained hash"
  for:
  - evidence-2
- id: "rotate"
  source: "0x3564eb5e11033d43ffff8edb58dd3d23eb932f00"
  file: "project/contracts/MintingGateway.sol"
  lines: [487, 492]
  has: "GatewayUpdateKind.GlobalIssuanceCouncilRotate"
  says: "a council rotation is applied through the queued updates"
  for:
  - evidence-2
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
- id: "owner"
  call: "0x57bd330f43e03665564734cc7518541157b8a0af"
  fn: "owner()(address)"
  is: "0xb110f722941be00368afcdc026ae877d153b39f2"
  says: "the owner is set at the block"
  for:
  - justification
  - action
- id: "force"
  source: "0x3564eb5e11033d43ffff8edb58dd3d23eb932f00"
  file: "project/contracts/MintingGateway.sol"
  lines: [416, 419]
  has: "function forceUpdateActiveCouncil("
  says: "the owner can replace the council snapshot without signatures"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- mintinggateway-57bd330f-rotate-signer-before-migrating
---

## What happens

This gateway mints Argon and Argonot tokens for transfers from the Argon network when listed keys have signed them with ECDSA. A quantum attacker who derives those keys can mint tokens to itself, up to the collateral recorded for each key.

## Evidence

- [finalizeTransferOutOfArgon](https://etherscan.io/address/0x3564eb5e11033d43ffff8edb58dd3d23eb932f00#code) recovers each authorization with ECDSA and checks the signer's stored collateral.
- [applyGatewayUpdates](https://etherscan.io/address/0x3564eb5e11033d43ffff8edb58dd3d23eb932f00#code) recovers council signatures with ECDSA, and the owner can replace the council outright.
- [The Argonot token](https://etherscan.io/address/0x6b93a120829558c18f8cd54a96e8024ef973ce52#code) mints and burns only through this gateway, and the Argon token does the same.

## Reviewer notes

### Mechanism

finalizeTransferOutOfArgon (689-804) recovers each MintingAuthorization with ECDSA.recoverCalldata (723), requires increasing keys (733-735), reads mintingAuthorityCollateralRemaining[signingKey] and reverts when the stored collateral is short (737-744), subtracts it, requires the sum to cover the request and mints (759-788). applyGatewayUpdates (445-505) applies queued items whose hashes chain to the previous one; at each border (every rotation, the batch's last) _requireCouncilBorderSignatures (554-572) calls _requireCouncilQuorum (1331-1351), which counts ECDSA signatures in _countCouncilApprovals (1050-1078): each is recovered (1061) and must be a stored council signer (1064-1069), quorum at 90% of weight, or 80% with at most two unsigned (1101-1114). The same call replaces keys: council rotation (487-492, 887-942), MintingAuthorityActivate (945-1003, collateral stored at 970) and Deactivate (1007-1047, deleted at 1022). forceUpdateActiveCouncil (416-437, onlyOwner) replaces the council without signatures; the owner 0xB110f722 is a contract. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,059 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41
- EIP-1967 admin slot at block 26,700,000: 0x6e65c2f1ca13aa8a9299cfe5552aad844d748b11
- Sourcify for 0x57bd330f43e03665564734cc7518541157b8a0af: verified, name TransparentUpgradeableProxy
- Sourcify for 0x0e2f9d41f5c12551eb33cb7cae08994bc1e30a41: verified, name MintingGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
