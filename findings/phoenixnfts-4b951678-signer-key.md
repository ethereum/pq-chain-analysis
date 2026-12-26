---
id: phoenixnfts-4b951678-signer-key
format: 2
title: "Phoenix NFT bridge unlocks NFTs on one operator's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "A forged operator key mints or unlocks bridged NFTs; the admin can upgrade the contract."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4b95167877fd498d62153e6dac6a167bdb8f20f5"
  name: "PhoenixNFTs"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4b95167877fd498d62153e6dac6a167bdb8f20f5#code
  proxy_of: "0x1022bf304c2c6825aa3d3afe525bf7b794ab2317"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc6890774344f41a92788b6a8f8854b3d4f35a334"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check a post-quantum signature on each request."
evidence_level: source
checks:
- id: "role"
  source: "0x1022bf304c2c6825aa3d3afe525bf7b794ab2317"
  file: "contracts/nft.sol"
  lines: [276, 283]
  has: "return hasRole(NFT_OPERATOR , signer);"
  says: "the recovered signer must hold NFT_OPERATOR"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x1022bf304c2c6825aa3d3afe525bf7b794ab2317"
  file: "contracts/openzeppelin/contracts/utils/VerifyByteSignature.sol"
  line: 32
  has: "return ecrecover(ethSignedMessageHash, v, r, s);"
  says: "the signer is recovered with plain ecrecover"
  for:
  - evidence-1
  - what
- id: "grant"
  source: "0x1022bf304c2c6825aa3d3afe525bf7b794ab2317"
  file: "contracts/openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol"
  lines: [143, 160]
  has: "function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))"
  says: "the role's admin grants and revokes it"
  for:
  - evidence-2
- id: "roleadmin"
  call: "0x4b95167877fd498d62153e6dac6a167bdb8f20f5"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "NFT_OPERATOR is administered by DEFAULT_ADMIN_ROLE"
  for:
  - evidence-2
- id: "ownerhasadmin"
  call: "0x4b95167877fd498d62153e6dac6a167bdb8f20f5"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x7fa859b1e10782ae660154f9e6b62df8e2561476"]
  is: true
  says: "the owner holds DEFAULT_ADMIN_ROLE"
  for:
  - evidence-2
  - justification
  - action
- id: "ownerop"
  call: "0x4b95167877fd498d62153e6dac6a167bdb8f20f5"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x37a3f84e5efd1250e2e6defa20f397a39f7e56c30a845f706bf76737d4571dbc", "0x7fa859b1e10782ae660154f9e6b62df8e2561476"]
  is: true
  says: "the owner holds NFT_OPERATOR"
  for:
  - evidence-2
  - what
- id: "unlock"
  source: "0x1022bf304c2c6825aa3d3afe525bf7b794ab2317"
  file: "contracts/nft.sol"
  lines: [198, 235]
  has: "require(_verifySignature(message, signature), \"Invalid signature\");"
  says: "batchMintOrUnlock mints or transfers ids held by the contract to the caller after the signature check"
  for:
  - what
- id: "not-paused"
  call: "0x4b95167877fd498d62153e6dac6a167bdb8f20f5"
  fn: "paused()(bool)"
  is: false
  says: "the contract is not paused at the block"
  for:
  - notes
- id: "owner-now"
  call: "0x4b95167877fd498d62153e6dac6a167bdb8f20f5"
  fn: "owner()(address)"
  is: "0x7fa859b1e10782ae660154f9e6b62df8e2561476"
  says: "the owner at the block, one account"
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
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature recovers with ecrecover (VerifyByteSignature.sol 32) and requires NFT_OPERATOR (276-283); not paused; the owner holds the admin role and the operator role"
  claims: "ffb02e47228fed6dd336bcd3edaecb79de400d1d025663c3b713c7b1a06c6800"
related:
- phoenixnfts-4b951678-rotate-signer-before-migrating
---

## What happens

This contract mints or unlocks NFTs that come back from another chain when an operator key has signed the request with ECDSA. A quantum attacker who derives an operator key can take the locked NFTs and mint others.

## Evidence

- The [verified source](https://etherscan.io/address/0x1022bf304c2c6825aa3d3afe525bf7b794ab2317#code) recovers the signer with ecrecover and accepts it only if it holds NFT_OPERATOR.
- The [owner](https://etherscan.io/address/0x7fa859b1e10782ae660154f9e6b62df8e2561476) holds NFT_OPERATOR and the admin role, so it can grant the operator role to another key.

## Reviewer notes

### Mechanism

batchMintOrUnlock (nft.sol 198-235) and batchLockNFT (244-268) check array length, an expiry, an unused nonce, then build a message over chain id, the caller, the token ids and the nonce, and call _verifySignature (276-283). It recovers the signer with plain ecrecover over the eth-signed hash (VerifyByteSignature.sol 23-33) and returns hasRole(NFT_OPERATOR, signer). The roles cannot be enumerated (no getRoleMemberCount), so other holders are not ruled out by a check; the six later grants in the logs were of another role. The same owner owns the ProxyAdmin, so the implementation can also be upgraded. It is not paused at the block, so the path is live. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 1,167 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x1022bf304c2c6825aa3d3afe525bf7b794ab2317
- EIP-1967 admin slot at block 26,700,000: 0xc6890774344f41a92788b6a8f8854b3d4f35a334
- Sourcify and Etherscan (a Similar Match only) for 0x4b95167877fd498d62153e6dac6a167bdb8f20f5: not verified; Etherscan shows only a Similar Match of 0x8f41c5fa493b5e736ae36f4dc5c4ba847ed065b3, a lead
- Sourcify for 0x1022bf304c2c6825aa3d3afe525bf7b794ab2317: verified, name PhoenixNFTs
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
