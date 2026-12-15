---
id: sawagenesis-5b2c6f10-rotate-signer-before-migrating
format: 2
title: Mint signatures stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Both signed mints match a stored signer's ECDSA signature; the owner can replace each signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  name: SawaGenesis
  code: verified
  code_url: https://etherscan.io/address/0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x11ac8a50b2c8e005913ca8df5a969cc67dc44dfd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer with setAllowlistSigner or setClaimSigner before that signer's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  file: contracts/SawaGenesis.sol
  line: 35
  has: contract SawaGenesis is
  says: the contract's name
  for:
  - name
- id: allow-verify
  source: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  file: contracts/SawaGenesis.sol
  lines:
  - 110
  - 122
  has: allowlistSigner == digest.recover(_signature)
  says: the allowlist modifier compares the stored signer with the ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: claim-verify
  source: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  file: contracts/SawaGenesis.sol
  lines:
  - 124
  - 136
  has: claimSigner == digest.recover(_signature)
  says: the claim modifier compares the stored signer with the ECDSA recovery
  for:
  - evidence-2
  - justification
  - what
- id: allow-mod
  source: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  file: contracts/SawaGenesis.sol
  line: 110
  has: modifier allowlistSignatureVerified(
  says: the allowlist signature modifier's name
  for:
  - evidence-1
- id: claim-mod
  source: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  file: contracts/SawaGenesis.sol
  line: 124
  has: modifier claimSignatureVerified(
  says: the claim signature modifier's name
  for:
  - evidence-2
- id: allow-fn
  source: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  file: contracts/SawaGenesis.sol
  line: 179
  has: function allowlistMint(
  says: the allowlist mint function's name
  for:
  - what
- id: claim-fn
  source: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  file: contracts/SawaGenesis.sol
  line: 195
  has: function claim(
  says: the claim function's name
  for:
  - what
- id: rotate-allow
  source: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  file: contracts/SawaGenesis.sol
  lines:
  - 254
  - 256
  has: function setAllowlistSigner(address _signer) external onlyOwner
  says: the owner replaces the allowlist signer
  for:
  - action
  - justification
- id: rotate-claim
  source: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  file: contracts/SawaGenesis.sol
  lines:
  - 258
  - 260
  has: function setClaimSigner(address _signer) external onlyOwner
  says: the owner replaces the claim signer
  for:
  - action
  - justification
- id: allow-guard
  call: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  fn: setAllowlistSigner(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner cannot call setAllowlistSigner
  for:
  - action
- id: claim-guard
  call: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  fn: setClaimSigner(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a non-owner cannot call setClaimSigner
  for:
  - action
- id: owner
  call: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  fn: owner()(address)
  is: '0x11ac8a50b2C8E005913Ca8Df5a969cc67dC44Dfd'
  says: the owner
  for:
  - action
  - justification
- id: owner-code
  code: '0x11ac8a50b2c8e005913ca8df5a969cc67dc44dfd'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0x11ac8a50b2c8e005913ca8df5a969cc67dc44dfd'
  is: 44
  says: the owner key has sent 44 transactions
  for:
  - action
- id: allow-signer
  call: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  fn: allowlistSigner()(address)
  is: '0x9c20286e71a6dE575E9f346ac18D2803a83528E8'
  says: the stored allowlist signer
  for:
  - what
- id: allow-signer-code
  code: '0x9c20286e71a6de575e9f346ac18d2803a83528e8'
  is: empty
  says: the allowlist signer has no code
  for:
  - what
- id: allow-signer-nonce
  nonce: '0x9c20286e71a6de575e9f346ac18d2803a83528e8'
  is: 0
  says: the allowlist signer has sent nothing
  for:
  - what
- id: claim-signer
  call: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  fn: claimSigner()(address)
  is: '0x178B777c9C408044A15423a28ead26bc57763ee9'
  says: the stored claim signer
  for:
  - what
- id: claim-signer-code
  code: '0x178b777c9c408044a15423a28ead26bc57763ee9'
  is: empty
  says: the claim signer has no code
  for:
  - what
- id: claim-signer-nonce
  nonce: '0x178b777c9c408044a15423a28ead26bc57763ee9'
  is: 0
  says: the claim signer has sent nothing
  for:
  - what
- id: allow-refuse
  call: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  fn: allowlistMint(bytes)
  args:
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Allowlist sale is not open
  says: allowlistMint reverts with the allowlist not-open message
  for:
  - what
- id: claim-refuse
  call: '0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec'
  fn: claim(bytes)
  args:
  - 0x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Claim period is not open
  says: claim reverts with the claim not-open message
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5b2c6f10, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1: allowlistSignatureVerified named but no author check''s has contains it; evidence-2:
    claimSignatureVerified likewise; allowlistMint/claim names also lack name checks (the card was edited after
    this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL card: the allowlist and claim mints each compare a stored signer with an
    ECDSA recovery; the refuter objected only to names on the card that no check named, and the author added the
    checks.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlistSignatureVerified/claimSignatureVerified (SawaGenesis.sol:117-134) compare a stored signer to ECDSA recovery; setters onlyOwner; both mints revert 'not open' at the block."
  claims: "1a2d7a6010012a2fcaecdbf76c1ba3fb631da0d61337d0f4e60260de1451e6c7"
related: []
---

## What happens

Allowlist and claim mints need a signature that recovers to a stored signer. A signer whose account takes real code stops matching. Both signers read no code and nonce 0; allowlistMint and claim now revert with their not-open messages.

## Evidence

- [allowlistSignatureVerified](https://etherscan.io/address/0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec#code) requires allowlistSigner to equal the ECDSA recovery of the signature.
- [claimSignatureVerified](https://etherscan.io/address/0x5b2c6f10af9701ca78c6c7805025a7d07ffd35ec#code) requires claimSigner to equal the ECDSA recovery of the signature.

## Reviewer notes

### Mechanism

allow-verify and claim-verify are the whole signature checks: each compares one stored signer with the ECDSA recovery. rotate-allow and rotate-claim are the setters, guarded by owner (allow-guard, claim-guard show a non-owner reverts). allow-refuse and claim-refuse show the two signed calls revert at their sale flags at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: allow-verify and claim-verify are the whole checks and compare only the recovery with the stored signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
