---
id: signedonchaingenartrenderingcontract-89c83ce9-rotate-signer-before-migrating
format: 2
title: "Signed token URIs stop if the URI signer key takes real code"
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the URI signer's account takes real code; the NFT's owner or an admin can set another.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae"
  name: "SignedOnchainGenArtRenderingContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Set a fresh URI signer with setOnchainTokenUriSigner before the current signer key's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae"
  file: SignedOnchainGenArtRenderingContract.sol
  lines: [231, 232]
  has: 'if (err != ECDSA.RecoverError.NoError || recovered != signer) revert InvalidSignature();'
  says: the submission path recovers the URI signer with ECDSA and requires it to equal the stored signer
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so the signer's account is never asked
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: deadline-guard
  source: "0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae"
  file: SignedOnchainGenArtRenderingContract.sol
  line: 218
  has: 'if (block.timestamp > deadline) revert SignatureExpired();'
  says: the submission path's guards are per-submission (a deadline and empty-URI), with no global window
  for: [what]
- id: signer-key
  call: "0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae"
  fn: getOnchainTokenUriSigner()(address)
  is: "0x7275d0c8c030a74b21a451fe7508c2ff695e1453"
  says: the stored URI signer at the block
  for: [what, evidence-2]
- id: signer-plain
  code: "0x7275d0c8c030a74b21a451fe7508c2ff695e1453"
  is: empty
  says: the URI signer's account holds no code, so ecrecover answers for it today
  for: [what]
- id: setter
  source: "0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae"
  file: SignedOnchainGenArtRenderingContract.sol
  line: 197
  has: 'function setOnchainTokenUriSigner(address signer) external {'
  says: setOnchainTokenUriSigner replaces the signer
  for: [action, evidence-2, justification]
- id: setter-gate
  source: "0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae"
  file: SignedOnchainGenArtRenderingContract.sol
  line: 341
  has: 'return nft.owner() == sender || nft.hasRole(ADMIN_ROLE, sender);'
  says: only the NFT's owner or an admin passes the setter's gate
  for: [action, justification]
sources:
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "skylenet:T-01a261d8-cdfb-7694-8f39-e9ea814d49bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a re-run check at the block: the recover lines, the per-submission deadline guard, the plain-key signer and the owner-or-admin setter gate all read as the card states."
  claims: "414155057eba0d043a880369a910723c5e72564a13e0ed4f2721e33ebe96477a"
related: []
---

## What happens

This renderer accepts a token URI only with a signature from its URI signer key, recovered with ECDSA. The path is live: the signer is a plain key and the guards are per-submission. If that key's account takes real code, signed URI submissions stop until the NFT's owner or an admin sets another.

## Evidence

- [the submission](https://etherscan.io/address/0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae#code) recovers the URI signer with ECDSA and requires it to equal the stored signer (line 231).
- [the contract](https://etherscan.io/address/0x89c83ce99cc522a2ef8f8b2c03f37b7ed08edcae#readContract) names its URI signer, a plain key; setOnchainTokenUriSigner is open to the NFT's owner or an admin.

## Reviewer notes

### Mechanism

The submission path (src/SignedOnchainGenArtRenderingContract.sol, around line 220) recovers at line 231 and requires recovered == signer (line 232). Its guards are per-submission (a deadline at line 218, a non-empty URI); there is no global window. setOnchainTokenUriSigner (line 197) calls _isApprovedSender, which accepts the NFT's owner() or an ADMIN_ROLE holder (line 341). getOnchainTokenUriSigner() is 0x7275...1453. Under EIP-8151 a signer whose account has real code is not recovered, so submissions revert InvalidSignature.

### Checks

- Header facts at block 26,590,000; row 630 of the post-snapshot rows (#465, task #1437), family 0xbcae915e.
- getOnchainTokenUriSigner() is 0x7275...1453, a plain key.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the source source (task #1437).
- 2026-12-11: read the path state at the block (the stored signer is a plain key, the path's guards are per-submission only) and filed from checks re-run there.
