---
id: multistockfactory-f0026b73-rotate-signer-before-migrating
format: 2
title: Token launches stop if the factory's quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d'
  name: MultistockFactory
  code: verified
  code_url: https://etherscan.io/address/0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x72ee7dcaa5e660bc2c4cc6e394daf77dfdc5fd86'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Set a new quote signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d'
  file: src/MultistockFactory.sol
  line: 556
  has: if (ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer) revert BadSignature();
  says: the quote signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: launch
  source: '0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d'
  file: src/MultistockFactory.sol
  lines:
  - 494
  - 503
  has: _verify(lh, p.creator, creatorSig, startTick, signerSig);
  says: launch runs _verify on every launch
  for:
  - what
- id: rotate
  source: '0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d'
  file: src/MultistockFactory.sol
  lines:
  - 301
  - 305
  has: signer = s;
  says: setSigner, owner only, stores a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  line: 64
  has: if (owner() != _msgSender()) {
  says: the owner check compares the caller with owner(), with no signature
  for:
  - what
- id: owner
  call: '0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d'
  fn: owner()(address)
  is: '0x72ee7dcaa5e660bc2c4cc6e394daf77dfdc5fd86'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d'
  fn: signer()(address)
  is: '0x72ee7dcaa5e660bc2c4cc6e394daf77dfdc5fd86'
  says: the stored quote signer at the block is the owner's account
  for:
  - action
  - what
- id: signercode
  code: '0x72ee7dcaa5e660bc2c4cc6e394daf77dfdc5fd86'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: escrow
  source: '0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d'
  file: src/MultistockFactory.sol
  lines:
  - 433
  - 456
  has: 'creator: msg.sender,'
  says: the factory escrows the creators' launch fees and first-buy tokens
  for:
  - whose
- id: tx
  tx: '0x008abc717542e1d964d2cafd4ceb621454ff36450633f40ef9f90361f0adc6ea'
  to: '0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d'
  ok: true
  says: a successful call to the factory at block 26,277,606
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f0026b73, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: kept
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: launch runs _verify on every launch, which requires the ECDSA-recovered quote signer to equal the stored signer; setSigner is owner-only and the owner check compares the caller; the signer is the owner account, without code; and the cited call succeeded."
  claims: "e8e2ea6f48d3f33c3f8ca6378e312498c4568271bdab17982a8630db645eea46"
related: []
---

## What happens

Each token launch needs a price quote signed with ECDSA by one stored signer key, today the same account as the owner. If that account moves to real code, its quotes stop matching and launches fail; an EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- [_verify](https://etherscan.io/address/0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d#code) recovers the quote signature with ECDSA and reverts unless it equals the stored signer.
- [setSigner](https://etherscan.io/address/0xf0026b73c85a11377c57b5c9e8fbb7bb6b7e592d#code) lets the owner store a new signer key.
- A [successful call](https://etherscan.io/tx/0x008abc717542e1d964d2cafd4ceb621454ff36450633f40ef9f90361f0adc6ea) at block 26,277,606 shows the factory in use.

## Reviewer notes

### Mechanism

launch (MultistockFactory.sol, lines 494-503) is relayer-only and calls _verify, which checks the creator's signature through SignatureChecker (ERC-1271 when the creator has code) and then requires ECDSA.recover(quoteDigest(lh, startTick), signerSig) == signer (line 556). signer is a storage variable; setSigner (lines 301-305) replaces it, gated by onlyOwner, which compares owner() with msg.sender (Ownable.sol line 64). At the block one EOA (0x72ee…fd86, nonce 33, no code) is owner, signer, relayer and treasury; pendingOwner is zero; the factory is not paused and has launched 4 tokens. If that account takes real code, ecrecover no longer returns it, so every launch reverts with BadSignature until setSigner installs a new key. Because the owner check uses msg.sender, the same account can still call setSigner after migrating. Deposits stay refundable by their creators through cancel (pending) and reclaim (after the deadline), which need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the quote signer: line 556 uses ECDSA.recover only.
- Ruled out: the creator's signature: SignatureChecker in this version asks ERC-1271 when the creator has code (SignatureChecker.sol lines 22-29), so creators with real code still count.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, which forwards all gas; no replay in the dossier fails.
- Ruled out: copies: the dossier lists none.
- Ruled out: holdings: the factory holds 0 ETH at the block; token escrow balances were not read because pair tokens are listed only by events, so the card makes no holdings claim.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
