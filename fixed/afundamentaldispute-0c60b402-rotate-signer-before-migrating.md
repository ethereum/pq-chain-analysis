---
id: afundamentaldispute-0c60b402-rotate-signer-before-migrating
format: 2
title: A Fundamental Dispute's shared signer must be rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Disputes stop if the stored signer key moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3'
  name: AFundamentalDispute
  code: verified
  code_url: https://etherscan.io/address/0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc33e3331772e989b678571923f85568719ec3ab0'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Replace the shared signer with setSharedSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3'
  file: src/AFD.sol
  lines:
  - 49
  - 58
  has: (address signer,) = ECDSA.tryRecover(messageHash, signature);
  says: the modifier recovers the signature with ECDSA and reverts unless it equals the stored sharedSigner
  for:
  - evidence-1
  - justification
  - what
- id: dispute
  source: '0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3'
  file: src/AFD.sol
  lines:
  - 164
  - 171
  has: require(msg.sender == ownerOf(tokenId), "We are in agreement");
  says: dispute needs the signer's approval and is open only to the token's holder, while disputes are left
  for:
  - justification
  - what
  - whose
- id: rotate
  source: '0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3'
  file: src/AFD.sol
  lines:
  - 115
  - 118
  has: function setSharedSigner(address signer) external onlyOwner {
  says: the owner replaces the shared signer
  for:
  - action
  - justification
- id: supply
  source: '0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3'
  file: src/AFD.sol
  line: 34
  has: NFT("A Fundamental Dispute", "AFUNDAMENTALDISPUTE", 436)
  says: the maximum supply is 436
  for:
  - what
- id: signer
  call: '0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3'
  fn: sharedSigner()(address)
  is: '0x182ed4348ddb8e258cea8f4364b359c625161200'
  says: a real key is set as the shared signer
  for:
  - what
- id: signercode
  code: '0x182ed4348ddb8e258cea8f4364b359c625161200'
  is: empty
  says: the signer's account has no code yet
  for:
  - what
- id: owner
  call: '0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3'
  fn: owner()(address)
  is: '0xc33e3331772e989b678571923f85568719ec3ab0'
  says: the owner who can rotate the signer is a nonzero address
  for:
  - action
  - justification
- id: disputes
  call: '0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3'
  fn: disputes()(uint256)
  is: '28'
  says: 28 disputes remain, so the signed dispute path is open
  for:
  - what
- id: minted
  call: '0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3'
  fn: totalMinted()(uint256)
  is: '436'
  says: all 436 tokens are minted, so the signed mints are closed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0c60b402, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AFundamentalDispute (verified NFT): the dispute path needs an ECDSA signature from the stored
    sharedSigner, an account without code, with no ERC-1271 path; the owner (an account without code) replaces it
    with setSharedSigner. A signer that takes real code stops disputes until replaced: PQ-17, INFORMATIONAL (was
    LOW), liveness. State at the block: both signed mints are closed for good (all 436 tokens minted, a fixed maximum);
    the dispute path is live, 28 disputes left, its wait long over. Refuter agreed, no objection; no correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dispute (AFD.sol:164-171) needs a sharedSigner ECDSA signature (49-58), no ERC-1271; setSharedSigner rotates it; disputes()=28 keeps the path live, mints closed at 436/436"
  claims: "fa5a23ac8044285e49040fa7d27b94fb153cdafc73a46316bf345e5473b7e108"
- who: "skylenet:T-01a263f0-012f-7646-b6a4-3f878c728e2b, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dispute needs an ECDSA signature from the stored sharedSigner (AFD.sol:49-58) and setSharedSigner, onlyOwner, rotates it; 28 disputes left keep the path live, mints closed at 436/436"
  claims: "fa5a23ac8044285e49040fa7d27b94fb153cdafc73a46316bf345e5473b7e108"
related: []
---

## What happens

This art NFT lets a token's holder re-roll its art with a dispute that one stored signer key approves by ECDSA; 28 disputes remain. Minting is sold out. If the signer's account takes real code, disputes stop; an EIP-7702 delegation keeps working.

## Evidence

- [hasValidSignature](https://etherscan.io/address/0x0c60b40289ff15ff6afdfa668d1a743dc6e53cf3#code) recovers the signature with ECDSA and reverts unless it matches the stored sharedSigner.

## Reviewer notes

### Mechanism

dispute (AFD.sol 164-187) runs the modifier hasValidSignature over abi.encode(msg.sender, tokenId, lastDispute). The modifier (49-58) skips the check only when sharedSigner equals the constant signatureNotRequired; otherwise it calls ECDSA.tryRecover on the eth-signed hash and reverts unless the result equals sharedSigner. Under EIP-8151 a signer with real code recovers to nothing, so tryRecover yields address(0) and every dispute reverts. Guards on dispute: disputes > 0 (28 left at the block, only decremented), 2,180 blocks since lastDispute, token exists, caller owns it. mint and foldedFacesMint use the same modifier but withinMaxSupply closes them: totalMinted is 436 and maxSupply is the immutable 436. setSharedSigner (115-118, onlyOwner) replaces the signer; the owner at the block is a nonzero address. sharedSigner at the block is 0x182ed4348ddb8e258cea8f4364b359c625161200, an account with no code, and not signatureNotRequired (0xe94098906c4bd7c9d8e2706159d226c5bc72b738).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the modifier (AFD.sol 49-58) has none, and ECDSA v4.8.0 tryRecover is ECDSA only.
- Ruled out: the mint paths: totalMinted() is 436, equal to the immutable maxSupply of 436, so both signed mints are closed for good.
- Ruled out: an owner function that disputes without a signature: none; the owner can only set sharedSigner, including to signatureNotRequired, which drops the signature check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
