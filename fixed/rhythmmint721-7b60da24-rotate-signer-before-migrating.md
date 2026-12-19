---
id: rhythmmint721-7b60da24-rotate-signer-before-migrating
format: 2
title: RhythmMint721 users' signed mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer's account taking real code stops signed mints; the owner can replace it; the path is not
  active at the block.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  name: RhythmMint721
  code: verified
  code_url: https://etherscan.io/address/0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdae7a351847baa6ae24956effd0aea0faec54232'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the mint signer with setMintSigner before that signer's account takes real code; an EIP-7702 delegation
  still works.
evidence_level: source
checks:
- id: signed-req
  source: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  file: contracts/RhythmMint721.sol
  line: 114
  has: require(_validMintSignature(msg.sender, rarity, score, combo, artSeed, deadline, signature), "bad signature");
  says: mintRhythmSigned requires a signature that the contract's own check accepts
  for:
  - evidence-1
  - what
- id: recover-compare
  source: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  file: contracts/RhythmMint721.sol
  line: 252
  has: return digest.toEthSignedMessageHash().recover(signature) == mintSigner;
  says: the signature is recovered with ECDSA and compared with the stored mint signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-ecrecover
  source: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-empty
  source: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 153
  - 155
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature, so an empty recovery cannot pass
  for:
  - notes
- id: no-1271
  bytecode: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 entry point for a signer with real code
  for:
  - what
- id: setter
  source: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  file: contracts/RhythmMint721.sol
  lines:
  - 149
  - 152
  has: function setMintSigner(address nextSigner) external onlyOwner {
  says: setMintSigner replaces the stored mint signer and only the owner can call it
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: setter-guard
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  fn: setMintSigner(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: setMintSigner reverts for a non-owner, so only the owner can replace the signer
  for:
  - action
  - evidence-2
  - evidence-3
- id: setter-ok
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  data: '0xe84a9728000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xdae7a351847baa6ae24956effd0aea0faec54232'
  reverts: false
  says: a call from the owner to setMintSigner succeeds, so the owner can replace the signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  fn: owner()(address)
  is: '0xdae7a351847baa6ae24956effd0aea0faec54232'
  says: the owner that can call setMintSigner and setMintOpen at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0xdae7a351847baa6ae24956effd0aea0faec54232'
  min: 1
  says: the owner has sent transactions, so it is a live account
  for:
  - action
- id: owner-code
  code: '0xdae7a351847baa6ae24956effd0aea0faec54232'
  is: empty
  says: the owner holds no code at the block, an EOA
  for:
  - notes
- id: mint-open
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  fn: mintOpen()(bool)
  is: false
  says: minting is closed at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-read
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  fn: mintSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the stored mint signer value the contract returns at the block
  for:
  - evidence-2
  - justification
  - what
- id: signer-guard
  source: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  file: contracts/RhythmMint721.sol
  line: 237
  has: if (mintSigner == address(0)) return false;
  says: the signature check returns false for the mint signer value read at the block
  for:
  - evidence-2
  - evidence-3
  - justification
  - what
- id: signed-reverts
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  fn: mintRhythmSigned(uint8,uint16,uint16,uint32,uint256,bytes)
  args:
  - 1
  - 100
  - 1
  - 1
  - 9999999999
  - 0x
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: bad signature
  says: a signed mint call at the block reverts bad signature
  for:
  - evidence-2
  - what
- id: open-setter
  source: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  file: contracts/RhythmMint721.sol
  lines:
  - 134
  - 137
  has: function setMintOpen(bool open) external onlyOwner {
  says: setMintOpen sets mintOpen and only the owner can call it
  for:
  - evidence-3
- id: open-ok
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  data: '0xf8004d310000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdae7a351847baa6ae24956effd0aea0faec54232'
  reverts: false
  says: a call from the owner to setMintOpen succeeds, so the owner can reopen minting
  for:
  - notes
- id: open-guard
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  fn: setMintOpen(bool)
  args:
  - true
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: setMintOpen reverts for a non-owner
  for:
  - evidence-3
- id: sig-required
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  fn: signatureRequired()(bool)
  is: false
  says: signatureRequired is false at the block
  for:
  - notes
- id: unsigned-guard
  source: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  file: contracts/RhythmMint721.sol
  line: 91
  has: require(!signatureRequired, "signature required");
  says: mintRhythm is gated by signatureRequired and takes no signature
  for:
  - notes
- id: total-minted
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  fn: totalMinted()(uint256)
  is: 15
  says: 15 tokens have been minted at the block
  for:
  - notes
- id: max-supply
  call: '0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6'
  fn: MAX_SUPPLY()(uint256)
  is: 10000
  says: the supply cap is 10,000 tokens
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7b60da24, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: RhythmMint721 0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6''s mintRhythmSigned
    requires ECDSA.recover == mintSigner (RhythmMint721.sol 252, 114); setMintSigner (149) is onlyOwner and the
    owner 0xdae7a351847baa6ae24956effd0aea0faec54232 (no code, nonce 25) can call it. The signed path is not active
    at the block: mintOpen is false and totalMinted is 15 of 10,000; a mintRhythmSigned call reverts ''bad signature''.
    No ERC-1271 path; ECDSA.recover reverts on an empty recovery. Refuter agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: mintRhythmSigned recovers to the stored mint signer (RhythmMint721.sol:252), setMintSigner is onlyOwner (:149), and the card's block reads show the signed path not running."
  claims: "7afd3d6ebe8925319ca7663de179181b0719dfa191d88adee0b0babb7c63d919"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: mintRhythmSigned recovers to the stored mint signer (RhythmMint721.sol:252), setMintSigner is onlyOwner (:149), and the card's block reads show the signed path not running."
  claims: "7afd3d6ebe8925319ca7663de179181b0719dfa191d88adee0b0babb7c63d919"
related: []
---

## What happens

RhythmMint721's signed mint checks an ECDSA signature against its stored mint signer. If the signer's account takes real code, signed mints fail until the owner replaces it with setMintSigner; an EIP-7702 delegation still works. The signed path is not active at the block; minting is closed.

## Evidence

- [RhythmMint721](https://etherscan.io/address/0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6#code) requires an ECDSA signature on mintRhythmSigned that recovers to the stored mint signer.
- [The owner](https://etherscan.io/address/0xdae7a351847baa6ae24956effd0aea0faec54232) can replace the signer with setMintSigner; at the block the signed path is not active and minting is closed.
- [The source](https://etherscan.io/address/0x7b60da24f46bd99d6b95ea8cf78220d452a4aec6#code) makes setMintSigner and setMintOpen owner-only, and the signature check returns false at the block.

## Reviewer notes

### Mechanism

mintRhythmSigned (RhythmMint721.sol 105-117) requires a valid _validMintSignature result (line 114), then increments nonces[msg.sender] and calls _mintRhythmBatch (line 116). _validMintSignature (228-253) returns false at its first guard while mintSigner == address(0) (line 237); otherwise it hashes (address(this), block.chainid, player, rarity, score, combo, artSeed, nonces[player], deadline) with toEthSignedMessageHash and compares ECDSA.recover(signature) with the stored mintSigner (line 252). OpenZeppelin ECDSA 4.8.0 calls ecrecover (ECDSA.sol line 152); an empty result is InvalidSignature (153-155) and recover reverts (line 27). Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers), so once the signer's account takes real code mintRhythmSigned reverts until the owner replaces the signer with setMintSigner (lines 149-152, onlyOwner). _mintRhythmBatch also requires mintOpen (line 195), set by setMintOpen (134-137, onlyOwner). At the block mintOpen() is false and mintSigner() returns 0x0000000000000000000000000000000000000000 (signer-read), so line 237 returns false and mintRhythmSigned reverts 'bad signature' (signed-reverts); the signed path is not active. Owner: 0xdae7a351847baa6ae24956effd0aea0faec54232 (owner), EOA, nonce 25; owner calls to setMintSigner and setMintOpen succeed, non-owner calls revert.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with real code: _validMintSignature (228-253) uses ECDSA.recover only, and the runtime code has no 0x1626ba7e selector (no-1271).
- Ruled out: A fixed-gas recovery: ECDSA calls ecrecover with the gas the call forwards (ECDSA.sol line 152); no gas amount is fixed, so the higher recovery cost does not break it by itself.
- Ruled out: A signature re-checked later: mintRhythmSigned checks it once, in the call that mints (105-117); nothing stored relies on it afterwards.
- Ruled out: A forged or empty signature passing: line 237 returns false for the mint signer value read (signer-read), ECDSA.recover reverts on an empty ecrecover result (ECDSA.sol 27, 153-155), and a signed mint reverts 'bad signature' (signed-reverts).
- Ruled out: Closed for good: the owner is a live EOA (nonce 25, no code: owner-live, owner-code), setMintSigner and setMintOpen are owner-only and succeed from the owner (setter-ok, open-ok), and totalMinted is 15 of 10,000 (total-minted, max-supply); the path is dormant.
- Ruled out: Unsigned mintRhythm and mintRhythmBatch (85-103) take no signature and check signatureRequired (false: sig-required); they do not keep the signed path working.
- Ruled out: No other copies are listed; this address minted 15 tokens.
- Ruled out: No replay or real recovery is on record for this address; no transaction is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
