---
id: bridge-764be03e-signer-key
format: 2
title: "Bittensor token bridge mints on one ECDSA signer key"
status: confirmed
severity: MEDIUM
justification: "One forged key mints bridged subnet tokens; its admin, the same account, can upgrade or replace it."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4#code
  proxy_of: "0x843e4ee786d780b69e264d390effaf3335f047b2"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check a post-quantum signature on each request."
evidence_level: source
checks:
- id: "recover"
  source: "0x843e4ee786d780b69e264d390effaf3335f047b2"
  file: "contracts/ECDSALib.sol"
  line: 41
  has: "address recovered = ecrecover(hash, v, r, s);"
  says: "each request signature is recovered with the ecrecover precompile"
  for:
  - evidence-1
  - what
- id: "verify"
  source: "0x843e4ee786d780b69e264d390effaf3335f047b2"
  file: "contracts/Bridge.sol"
  lines: [571, 572]
  has: "if (!hasRole(role, signer)) revert InvalidSigner();"
  says: "the recovered signer must hold the role passed by the caller"
  for:
  - evidence-1
  - what
- id: "mint-signer"
  source: "0x843e4ee786d780b69e264d390effaf3335f047b2"
  file: "contracts/Bridge.sol"
  lines: [523, 530]
  has: "_verifySignature( encodedData, signature, expiry, nonce, SIGNER_ROLE, chainId );"
  says: "mint and refund requests verify the signature against the signer role"
  for:
  - evidence-1
  - what
- id: "burn-signer"
  source: "0x843e4ee786d780b69e264d390effaf3335f047b2"
  file: "contracts/Bridge.sol"
  lines: [376, 383]
  has: "_verifySignature( encodedData, signature, expiry, nonce, SIGNER_ROLE, chainId );"
  says: "burn requests verify the signature against the signer role"
  for:
  - evidence-1
- id: "signer-role"
  call: "0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5"]
  is: true
  says: "the account holds the signer role at the block"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "admin-role"
  call: "0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5"]
  is: true
  says: "the same account holds the default admin role at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "role-admin"
  call: "0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the default admin role is the admin of the signer role"
  for:
  - evidence-2
- id: "grant"
  source: "0x843e4ee786d780b69e264d390effaf3335f047b2"
  file: "@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol"
  line: 142
  has: "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {"
  says: "the role's admin can grant the signer role to another account"
  for:
  - evidence-2
- id: "not-paused"
  call: "0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "mint-count"
  call: "0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4"
  fn: "mintRequestIdCounter()(uint256)"
  is: 1
  says: "mintRequestIdCounter reads 1 at the block"
  for:
  - notes
- id: "burn-count"
  call: "0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4"
  fn: "burnRequestIdCounter()(uint256)"
  is: 1
  says: "burnRequestIdCounter reads 1 at the block"
  for:
  - notes
- id: "subnet0"
  call: "0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4"
  fn: "subnetDetails(uint16)(uint16,address,string,string,bool)"
  args: [0]
  is: [0, "0xea28be6b788957881cad985e59630fea4aad3d59", "Wrapped TAO", "xTAO", true]
  says: "subnet 0 is Wrapped TAO and enabled, so mint can run for it"
  for:
  - what
  - notes
- id: "upgrade-role"
  source: "0x843e4ee786d780b69e264d390effaf3335f047b2"
  file: "contracts/Bridge.sol"
  lines: [614, 616]
  has: "internal override onlyRole(ADMIN_ROLE) {}"
  says: "an ADMIN_ROLE holder can upgrade the bridge"
  for:
  - justification
  - action
- id: "upgrader"
  call: "0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5"]
  is: true
  says: "the signer account also holds ADMIN_ROLE at the block"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: ECDSALib line 41 uses ecrecover and Bridge.sol 571-572 requires the signer role; not paused, subnet 0 enabled, ADMIN_ROLE gates upgrade and the signer holds it"
  claims: "9f2129eef27f2834553b65a6c465d168379ba7eba2de4eaad5a30d6dd086b197"
related:
- bridge-764be03e-rotate-signer-before-migrating
---

## What happens

This bridge mints and burns tokens that stand for Bittensor subnet tokens when an account with the signer role signs the request. A quantum attacker who derives that key can mint bridged tokens with nothing behind them.

## Evidence

- The [verified source](https://etherscan.io/address/0x843e4ee786d780b69e264d390effaf3335f047b2#code) recovers each request signer with ecrecover and requires the signer role.
- At the block, 0xa94ddac69cdf3b7fc5ebb738e848f65927e48bb5 holds the signer role and the default admin role on [the bridge](https://etherscan.io/address/0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4#code); that admin role can grant and revoke it.

## Reviewer notes

### Mechanism

_verifySignature (Bridge.sol, lines 558-573) hashes encodedData with keccak256, adds the Ethereum signed message prefix, recovers the signer with ECDSALib.recover (ecrecover at ECDSALib.sol line 41, reverting when recovery yields no address) and requires hasRole(role, signer). The row's address is an ERC1967 proxy (0x764be03e...) running implementation 0x843e4ee786d780b69e264d390effaf3335f047b2; it is not paused, subnet 0 (Wrapped TAO) is enabled, so mint is live, and mintRequestIdCounter and burnRequestIdCounter both read 1: Xatu shows one mint and one burn, in November 2025. The role admin rotates by granting SIGNER_ROLE to a new key and revoking it from the old account. The same account holds ADMIN_ROLE, which gates upgrades (lines 614-616). Rated MEDIUM (exposure rubric, step 3): a contract upgrade by its admin.

### Checks

- eth_getCode at block 26,700,000: 225 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x843e4ee786d780b69e264d390effaf3335f047b2
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x843e4ee786d780b69e264d390effaf3335f047b2 can upgrade: _authorizeUpgrade in Bridge does not always revert
- Sourcify and Etherscan (a Similar Match only) for 0x764be03e0f5dff9d7186e3f2e88f6abfdf93a8e4: not verified; Etherscan shows only a Similar Match of 0x61e24ce4efe61eb2efd6ac804445df65f8032955, a lead
- Sourcify for 0x843e4ee786d780b69e264d390effaf3335f047b2: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause, the subnet's status and the upgrade role backed by checks.
