---
id: savantstakedusdsvv1-21e78dbc-rotate-signer-before-migrating
format: 2
title: "Savant staked-USDSv deposits and withdrawals stop if the KYC key takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "The vault's only deposit and redeem paths need the stored signer's authorization; the admin replaces it."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x21e78dbc3000cfccaeeb04b0ced126c628086c22"
  name: "SavantStakedUSDsvV1"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x21e78dbc3000cfccaeeb04b0ced126c628086c22#code
  proxy_of: "0x7a82839d8628d26f70660a178135c20417082b2a"
  copies: 1
  family: "0xfb625c02469887af51b24306047e6b26b6eb711e961dbcd645c23b25c9a1aef9"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Rotate the KYC signer key by the admin role before its account takes real code."
evidence_level: "source"
checks:
- id: signer
  call: "0x21e78dbc3000cfccaeeb04b0ced126c628086c22"
  fn: signer()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no KYC signer is set at the block, so no authorized deposit or redeem can pass
  for: [what, evidence-2]
- id: plain-revert
  source: "0x7a82839d8628d26f70660a178135c20417082b2a"
  file: src/SavantStakedUSDsvV1.sol
  lines: [470, 476]
  has: "function withdraw(uint256, address, address) public pure override returns (uint256) {"
  says: the plain ERC-4626 paths are disabled
  for: [what]
- id: recover
  source: "0x7a82839d8628d26f70660a178135c20417082b2a"
  file: src/SavantStakedUSDsvV1.sol
  line: 725
  has: "if (ECDSA.recover(digest, signature) != _s().signer) revert InvalidAuthorization();"
  says: the authorized paths require the stored signer key
  for: [what, evidence-1]
- id: setter
  source: "0x7a82839d8628d26f70660a178135c20417082b2a"
  file: src/SavantStakedUSDsvV1.sol
  line: 318
  has: "function setSigner(address newSigner) external onlyRole(ADMIN_ROLE) {"
  says: the admin role replaces the signer
  for: [justification, action]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at block 26590000 agree with the card and the header facts match the node"
  claims: "d00bd10a24632217919f98f954e4a82bcd903a8dee0a0e91eaf38c4888859117"
---

## What happens

This vault's only deposit and redeem paths need the stored KYC signer's authorization; the admin role replaces the key. The signer is unset at the block, so no deposit or withdrawal can run until one is set; once set, a migrated signer key pauses deposits and withdrawals.

## Evidence

- [_useAuthorization](https://etherscan.io/address/0x7a82839d8628d26f70660a178135c20417082b2a#code) requires the stored signer key on both authorized paths; the plain paths revert.
- [signer](https://etherscan.io/address/0x21e78dbc3000cfccaeeb04b0ced126c628086c22#readContract) reads zero at the block.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of SavantStakedUSDsvV1, an ERC-4626 vault. depositWithAuth and redeemWithAuth are its only entry paths: the plain deposit, mint, withdraw and redeem revert AuthorizationRequired (lines 462-476), and both authorized paths call _useAuthorization, which recovers the KYC service's signature and requires the stored signer (line 725). setSigner is onlyRole(ADMIN_ROLE) (line 318). At the block the signer is unset, so no deposit or withdrawal can run until the admin sets a key; once set, a signer key whose account takes real code stops authorizing until it is replaced.

### Checks

- Header facts at block 26,590,000; row 230 of the post-snapshot proxy rows (#524, task #559), family `0xfb625c02`, 1 address of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).