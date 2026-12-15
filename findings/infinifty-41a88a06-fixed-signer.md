---
id: infinifty-41a88a06-fixed-signer
format: 2
title: Infinifty minting stops for good if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting breaks only if the signer moves to real code; no function replaces that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41a88a067a644adfa8df886def7fb207826cc9d3'
  name: Infinifty
  code: verified
  code_url: https://etherscan.io/address/0x41a88a067a644adfa8df886def7fb207826cc9d3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x14a7663a966d7f86aa5ba962b9e0a15e98d38576'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x41a88a067a644adfa8df886def7fb207826cc9d3'
  file: InfiniftyContract.sol
  line: 50
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: the signature is recovered with ECDSA and compared with the stored signer only
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x41a88a067a644adfa8df886def7fb207826cc9d3'
  file: InfiniftyContract.sol
  line: 54
  has: require(verifyAddressSigner(signature), "SIGNATURE_VALIDATION_FAILED");
  says: safeMint requires the signer's signature
  for:
  - evidence-1
  - what
- id: signerinit
  source: '0x41a88a067a644adfa8df886def7fb207826cc9d3'
  file: InfiniftyContract.sol
  line: 29
  has: address private signerAddress = 0x29c312149C58a3720160DBE9370E052E588D5bd6;
  says: the signer is set at deployment, the only write to it in the source
  for:
  - action
  - justification
  - what
- id: signer
  storage: '0x41a88a067a644adfa8df886def7fb207826cc9d3'
  slot: 11
  is: '0x29c312149c58a3720160dbe9370e052e588d5bd6'
  says: the stored signer at the block is still the deployment value
  for:
  - justification
  - what
- id: signercode
  code: '0x29c312149c58a3720160dbe9370e052e588d5bd6'
  is: empty
  says: the signer has no code at the block, so it can sign today
  for:
  - action
  - what
- id: counter
  storage: '0x41a88a067a644adfa8df886def7fb207826cc9d3'
  slot: 10
  is: 31
  says: 'the token counter: 31 tokens minted'
  for:
  - what
- id: paused
  call: '0x41a88a067a644adfa8df886def7fb207826cc9d3'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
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
- who: r-41a88a06, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty; it should say e.g. ''Keep the signer key a plain account or EIP-7702 delegation;
    deploy a contract with a replaceable signer before moving it to code.'' (the card was edited after this answer)'
- who: reader-110, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Infinifty: safeMint accepts only an ECDSA signature from the signer stored in slot 11, set at deployment
    (line 29); no function writes it, no DELEGATECALL, not upgradeable, no ERC-1271 path, no other mint path. The
    signer has no code and nonce 0; 31 minted; not paused. Moved to fixed-signer (PQ-17), INFORMATIONAL. The refuter
    objected that the action was empty; it now says to keep the signer''s account free of real code or deploy a
    replacement with a new signer first, backed by the signer checks. Resubmitted and accepted.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: safeMint requires verifyAddressSigner (InfiniftyContract.sol:54), which compares the recovered address with signerAddress, a constant set at line 29. The source has no setter, no ERC-1271 path and no other mint."
  claims: "64c5a8b8d013276d326cb42bc6d088dc13250946a3b0ae16b418d4e2ac567b6f"
related: []
---

## What happens

Infinifty mints an NFT only with a signature from one signer key, set at deployment and replaced by no function. If that signer's account takes real code, minting stops for good; an EIP-7702 delegation keeps working. 31 tokens are minted and the contract is not paused.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x41a88a067a644adfa8df886def7fb207826cc9d3#code) recovers the signature with ECDSA and compares it with the stored signer, which safeMint requires.

## Reviewer notes

### Mechanism

safeMint (InfiniftyContract.sol, lines 53-61) requires verifyAddressSigner (lines 48-51), which recovers an eth-signed hash of msg.sender with OpenZeppelin ECDSA (recover reverts on a zero result) and compares it with signerAddress. signerAddress is initialised at line 29 and written nowhere else in the source; the contract is not a proxy and not upgradeable. Storage: slot 7 packs _paused (false) and the owner, slot 8 the default royalty, slot 10 the token counter (31), slot 11 the signer 0x29c3...5bd6, an account with no code and nonce 0 (presumed live). Under EIP-8151 a signer with real code makes the recovery return nothing, so every safeMint reverts; tokens already minted keep transferring.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: line 50 compares the recovered address only.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas.
- Ruled out: a setter for the signer: the source writes signerAddress only at its declaration (line 29); the owner (an account with no code) can pause, unpause, transfer or renounce ownership, none of which changes the signer.
- Ruled out: a direct mint without a signature: safeMint is the only function that mints.
- Ruled out: a rated finding: the signature is checked in the same call that uses it, so nothing another party relied on is voided.
- Ruled out: the row's claim that the signer is rotatable: no function replaces it, so the root issue is a fixed signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
