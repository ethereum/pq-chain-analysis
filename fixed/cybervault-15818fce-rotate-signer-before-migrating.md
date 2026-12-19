---
id: cybervault-15818fce-rotate-signer-before-migrating
format: 2
title: CyberVault claims stop if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15818fce7757fd827f3a1be6b68ca66d5d116302'
  name: CyberVault
  project: cyberconnect
  label: 'deployed by Link3: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x15818fce7757fd827f3a1be6b68ca66d5d116302#code
  copies: 2
  family: f4c3d9035d84204e6dd9329327806595
  admin: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer key with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x15818fce7757fd827f3a1be6b68ca66d5d116302'
  file: src/base/EIP712.sol
  lines:
  - 59
  - 60
  has: require(recoveredAddress == expectedSigner, "INVALID_SIGNATURE");
  says: the signature is recovered with ecrecover and must equal the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x15818fce7757fd827f3a1be6b68ca66d5d116302'
  file: src/periphery/CyberVault.sol
  lines:
  - 109
  - 134
  has: _signer,
  says: claim checks the signature against the stored signer and then transfers the tokens
  for:
  - evidence-1
  - what
- id: deposit
  source: '0x15818fce7757fd827f3a1be6b68ca66d5d116302'
  file: src/periphery/CyberVault.sol
  lines:
  - 259
  - 261
  has: _balanceByProfileByCurrency[profileId][currency] += amount;
  says: deposits by anyone are credited to a profile's balance
  for:
  - what
  - whose
- id: setter
  source: '0x15818fce7757fd827f3a1be6b68ca66d5d116302'
  file: src/periphery/CyberVault.sol
  lines:
  - 325
  - 328
  has: function setSigner(address signer) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x15818fce7757fd827f3a1be6b68ca66d5d116302'
  fn: getSigner()(address)
  is: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
- id: owner
  call: '0x15818fce7757fd827f3a1be6b68ca66d5d116302'
  fn: owner()(address)
  is: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  says: the owner at the block is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-2
- id: team
  source: '0x15818fce7757fd827f3a1be6b68ca66d5d116302'
  file: src/periphery/CyberVault.sol
  line: 22
  has: '@author CyberConnect'
  says: the verified source names CyberConnect as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-15818fce, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17). CyberVault''s claim, claim721 and claim1155 pay
    only when ecrecover returns the stored _signer, with no ERC-1271 path; the signer and owner are the same account
    0x2a2e...1b82 (no code, 299 transactions), which can replace the key with setSigner and can already void outstanding
    claims that way. It holds 0 ETH and priced tokens. Project cyberconnect rests on the @author CyberConnect line.
    The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim, claim721 and claim1155 all check ecrecover against the stored _signer (EIP712.sol:59-60); setSigner is onlyOwner; signer and owner are the same codeless account"
  claims: "cdab43b4858b822cde91cedaba3f4867f20a5c5331fd85bef9089d9e91a52486"
related: []
---

## What happens

CyberVault holds tokens and NFTs deposited for profiles and pays a claim out only with an ECDSA signature from one stored signer key. If the signer's account moves to real code, claims fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x15818fce7757fd827f3a1be6b68ca66d5d116302#code) recovers each claim signature with ecrecover and requires it to equal the stored signer.
- The [signer and owner](https://etherscan.io/address/0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82) are the same account, with no code at the block; setSigner (owner only) replaces the signer.

## Reviewer notes

### Mechanism

claim, claim721 and claim1155 (CyberVault.sol) build an EIP-712 digest over the profile, recipient, currency, amount, the recipient's nonce and a deadline, and pass it with the stored _signer to _requiresExpectedSigner (EIP712.sol, lines 44-61), which calls ecrecover and requires the result to equal _signer. On success the profile's recorded balance is reduced and the tokens are sent to the recipient. setSigner (lines 325-331, onlyOwner) replaces _signer with any non-zero address. At block 26,438,999 getSigner() and owner() both return 0x2a2e...1b82, an account with no code and nonce 299.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _requiresExpectedSigner (EIP712.sol lines 44-61) has none.
- Ruled out: a direct path for the owner to release deposits without a signature: the contract has no withdrawal function besides the three signed claims.
- Ruled out: a proxy or upgrade: the code is not a proxy and has no upgrade function in its verified source; the setter is the update path.
- Ruled out: a gas amount fixed in code: ecrecover is called through Solidity's builtin, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
