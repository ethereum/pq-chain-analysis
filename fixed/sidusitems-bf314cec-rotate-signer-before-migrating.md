---
id: sidusitems-bf314cec-rotate-signer-before-migrating
format: 2
title: Sidus Items mint signer must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed minting stops once a trusted signer moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7'
  name: SidusItems
  code: verified
  code_url: https://etherscan.io/address/0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7#code
  copies: 2
  family: db498fa5a828e829983d5d4e48110cb3
  upgradeable: 'no'
  admin: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new trusted signer with setTrustedSigner before any trusted signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7'
  file: SidusItems.sol
  line: 86
  has: address signedBy = _msgForSign.recover(_signature);
  says: mintFromShadow recovers the signer of the request with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: trusted
  source: '0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7'
  file: SidusItems.sol
  line: 87
  has: require(trustedSigner[signedBy], "signature check failed");
  says: the recovered address must be a trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7'
  file: SidusItems.sol
  lines:
  - 127
  - 129
  has: function setTrustedSigner(address _signer, bool _isValid) external onlyOwner {
  says: the owner sets or clears a trusted signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7'
  fn: owner()(address)
  is: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  min: 1
  says: the owner account has sent transactions, so it is live
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: owner-not-signer
  call: '0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7'
  fn: trustedSigner(address)(bool)
  args:
  - '0x721d09419d625414b4fabcaae5313e73e7c3ddb2'
  is: 'false'
  says: the owner itself is not a trusted signer
  for:
  - notes
- id: limit
  call: '0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7'
  fn: tokenReq(uint256)(uint256,uint256)
  args:
  - 1
  is:
  - 1000
  - 1000
  says: token 1 can still be minted up to 1,000
  for:
  - notes
- id: signer-set
  call: '0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7'
  fn: trustedSigner(address)(bool)
  args:
  - '0x3a4e4a67f45267b8f99e43da1faa03d527695f05'
  is: 'true'
  says: a trusted signer is set at the block
  for:
  - notes
- id: signer-code
  code: '0x3a4e4a67f45267b8f99e43da1faa03d527695f05'
  is: empty
  says: that trusted signer has no code at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bf314cec, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-73, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SidusItems mints on a request a trusted signer signs with ECDSA (lines 86-87, no ERC-1271 path);
    the live owner can add or remove trusted signers with setTrustedSigner. PQ-17, INFORMATIONAL. Correction by
    the reader: the author left open which signers are trusted; the refuter found 0x3a4e4a67... from the owner''s
    calls, and I added checks that it is trusted and has no code at the block, and dropped the questions (activity
    is the tool''s own 90-day read). The refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintFromShadow requires trustedSigner[ECDSA.recover] (SidusItems.sol:86-87); onlyOwner setTrustedSigner (127-129); live owner; supply 0-1 under 1,000 cap at block"
  claims: "9d4354635219df36f0d7ce06baec7bf2c4131dc987e78d97ce66d09f4e49d0ea"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and trusted re-read: mintFromShadow accepts only a trusted signer's ECDSA signature, onlyOwner setTrustedSigner replaces it, a signer without code is set; all checks matched"
  claims: "9d4354635219df36f0d7ce06baec7bf2c4131dc987e78d97ce66d09f4e49d0ea"
related: []
---

## What happens

Sidus Items lets a user mint an item when a trusted signer has signed the request with ECDSA. A trusted signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The owner, a plain account, can add or remove trusted signers.

## Evidence

- [mintFromShadow](https://etherscan.io/address/0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7#code) recovers the signer with ECDSA and requires it to be a trusted signer.
- [setTrustedSigner](https://etherscan.io/address/0xbf314cece0d111ac45d956b5b4d0a7759e1af1b7#code) lets the owner add or remove a trusted signer.

## Reviewer notes

### Mechanism

mintFromShadow (lines 81-98) and mintFromShadowBatch (lines 59-77) check a per-token mint limit and the caller's nonce, recover the signer of _msgForSign with OpenZeppelin ECDSA.recover (which reverts on a failed recovery), require trustedSigner[signedBy], check that _msgForSign is the signed hash of (tokenId, amount, nonce, caller), then mint to the caller. setTrustedSigner (lines 127-129) is onlyOwner and sets or clears an entry. The owner at the block is an account without code that has sent 168 transactions. Token ids 1 to 6 have a mint limit of 1,000 and supply of 0 or 1 at the block, so the signed path is open for them if a trusted signer is set. At the block the trusted signer 0x3a4e4a67f45267b8f99e43da1faa03d527695f05 is set and has no code (found by the refuter from the owner's setTrustedSigner calls).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the mint functions use ECDSA.recover only (lines 65-66, 86-87).
- Ruled out: the owner as a trusted signer: trustedSigner(owner) is false at the block.
- Ruled out: a direct path: the owner can mint through createNew without a signature (lines 152-160), but users cannot mint through it themselves.
- Ruled out: a break with nobody migrating: the recovery goes through the precompile with all gas forwarded by ECDSA.recover; the scan shows no fixed gas and no replays.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
