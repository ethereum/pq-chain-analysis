---
id: boveurredeemable-fedb3fb8-rotate-signer-before-migrating
format: 2
title: 'BOVEURRedeemable: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The vault attestation is stale. If the attestor posts a fresh one, a signer with real code breaks authorized mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  name: BOVEURRedeemable
  code: verified
  code_url: https://etherscan.io/address/0xfedb3fb862b244a16c16e9a9a0b43a6831231dea#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbbb938cb923447bb2055c0bc116a36dda332bc94'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the signer with setMintAuthorizer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  file: contracts/BOVEURRedeemable.sol
  line: 391
  has: address recoveredSigner = _hashTypedDataV4(structHash).recover(
  says: mintAgainstDesignatedVault recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  file: contracts/BOVEURRedeemable.sol
  line: 395
  has: require(recoveredSigner == mintAuthorizer, "Invalid mint authorizer signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  file: contracts/BOVEURRedeemable.sol
  line: 269
  has: function setMintAuthorizer
  says: setMintAuthorizer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  fn: mintAuthorizer()(address)
  is: '0xbbb938cb923447bb2055c0bc116a36dda332bc94'
  says: The signer it keeps in storage is 0xbbb938cb923447bb2055c0bc116a36dda332bc94 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xbbb938cb923447bb2055c0bc116a36dda332bc94'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  file: 'contracts/BOVEURRedeemable.sol'
  lines:
  - 366
  - 367
  has: 'latestVaultAttestedAt != 0 &&'
  says: 'mintAgainstDesignatedVault, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  fn: 'latestVaultAttestedAt()(uint256)'
  is: 1790311667
  says: 'At the block latestVaultAttestedAt() is 1790311667, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  file: 'contracts/BOVEURRedeemable.sol'
  lines:
  - 316
  - 329
  has: 'function attestDesignatedVaultReserve('
  says: 'The owner can post a fresh one with attestDesignatedVaultReserve'
  for:
  - what
  - evidence-2
  - notes
- id: attestor
  call: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  fn: 'vaultReserveAttestor()(address)'
  is: '0x562313e887d5fa621a5f832809b053c979f4f5c1'
  says: 'The vault attestor, which can post a fresh attestation'
  for:
  - what
  - evidence-2
  - notes
- id: age-limit
  call: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  fn: 'maxReserveAttestationAge()(uint256)'
  is: 86400
  says: 'An attestation is accepted for 86,400 seconds'
  for:
  - what
  - evidence-2
  - notes
- id: attestor-setter
  source: '0xfedb3fb862b244a16c16e9a9a0b43a6831231dea'
  file: 'contracts/BOVEURRedeemable.sol'
  lines:
  - 275
  - 279
  has: 'function setVaultReserveAttestor(address newAttestor) external onlyOwner {'
  says: 'The owner can appoint another attestor'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAgainstDesignatedVault requires an attestation no older than maxReserveAttestationAge (86,400 s; lines 366-367); latestVaultAttestedAt is from September 2026; the attestor can refresh it (line 316) and the owner can appoint another (line 275). Every claim is backed."
  claims: "88c12d91260987874b5717938f38811e6c830ea68d0ea5faac99c2eb7f2b1cdc"
related: []
---

## What happens

BOVEURRedeemable checks the mint authorizer's ECDSA signature for mints, but the last vault attestation is older than the 24-hour limit. The attestor can post a fresh one; then a signer that takes real code breaks those mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintAgainstDesignatedVault](https://etherscan.io/address/0xfedb3fb862b244a16c16e9a9a0b43a6831231dea#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintAuthorizer and attestDesignatedVaultReserve](https://etherscan.io/address/0xfedb3fb862b244a16c16e9a9a0b43a6831231dea#code) change the signer and refresh the stale vault attestation; the owner and the attestor can call them.
- The signer at the block is [0xbbb9…bc94](https://etherscan.io/address/0xbbb938cb923447bb2055c0bc116a36dda332bc94), an account without code.

## Reviewer notes

### Mechanism

mintAgainstDesignatedVault (contracts/BOVEURRedeemable.sol, line 350) recovers a signer on line 391 and tests it on line 395 against the signer it keeps in storage (mintAuthorizer() returns 0xbbb938cb923447bb2055c0bc116a36dda332bc94). Neither isValidSignature selector is in the code, so that account is never asked. setMintAuthorizer (contracts/BOVEURRedeemable.sol, line 269) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: latestVaultAttestedAt() is 1790311667, in September 2026, past the 86,400-second limit, so mintAgainstDesignatedVault, the signed entry, reverts at lines 366-367. The attestor, a contract that has attested before, can post a fresh attestation with attestDesignatedVaultReserve (line 316), and the owner can appoint another attestor with setVaultReserveAttestor (line 275); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
