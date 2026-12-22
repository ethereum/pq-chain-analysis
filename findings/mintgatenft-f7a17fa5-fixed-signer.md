---
id: mintgatenft-f7a17fa5-fixed-signer
format: 2
title: Mint gate's other callers lose mints if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Other callers lose mints if the fixed signer takes real code; they cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  name: MintGateNFT
  code: verified
  code_url: https://etherscan.io/address/0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have the signer submit mints for other callers, or deploy a new gate with a replaceable signer, before the
  signer takes real code.
evidence_level: source
checks:
- id: signer
  call: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  fn: SIGNER()(address)
  is: '0xf0029810d462f9a4ab413d4e474ed4cf24599013'
  says: SIGNER() returns the fixed signer address 0xf0029810d462f9a4ab413d4e474ed4cf24599013
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dev
  call: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  fn: DEV()(address)
  is: '0xf0029810d462f9a4ab413d4e474ed4cf24599013'
  says: DEV() returns the same address as SIGNER
  for:
  - action
  - evidence-3
  - justification
  - what
- id: immutable
  source: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  file: src/MintGateNFT.sol
  line: 24
  has: address public immutable SIGNER;
  says: 'SIGNER is immutable: no function can replace the trusted key'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  file: src/MintGateNFT.sol
  line: 123
  has: if (_recoverSigner(digest, attestation.v, attestation.r, attestation.s) != SIGNER) {
  says: mint reverts unless the recovered attestation signer equals SIGNER
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  file: src/MintGateNFT.sol
  lines:
  - 179
  - 180
  has: address recovered = ecrecover(digest, v, r, s); if (recovered == address(0)) revert BadAttestation();
  says: the signer is recovered with ecrecover, and a zero result reverts the mint
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-open
  source: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  file: src/MintGateNFT.sol
  lines:
  - 103
  - 107
  has: function mint(Attestation calldata attestation) external payable { if (msg.value != MINT_PRICE) revert WrongPrice();
    if (block.timestamp > attestation.deadline) revert AttestationExpired(); if (mintsDone >= MAX_MINTS) revert
    MintCapReached(); if (pkUsed[attestation.pkHash]) revert PkAlreadyUsed();
  says: mint checks price, deadline, cap and used pkHash, and does not check who calls it
  for:
  - action
  - justification
  - what
- id: typehash
  source: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  file: src/MintGateNFT.sol
  lines:
  - 34
  - 36
  has: MintNFTAttestation(bytes32 pkHash,bytes32 sigHash,address recipient,uint256 deadline)
  says: the signed attestation names pkHash, sigHash, recipient and deadline, not the caller
  for:
  - action
  - justification
  - what
- id: digest
  source: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  file: src/MintGateNFT.sol
  lines:
  - 113
  - 122
  has: ATTEST_TYPEHASH, attestation.pkHash, attestation.sigHash, attestation.recipient, attestation.deadline
  says: the signed struct hash encodes pkHash, sigHash, recipient and deadline, with no caller field
  for:
  - action
  - justification
  - what
- id: payout
  source: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  file: src/MintGateNFT.sol
  lines:
  - 136
  - 147
  has: 'attestation.recipient, tokenId, attestation.pkHash, attestation.sigHash, artSeed, metadataHash, REDEEM_AMOUNT
    ); (bool ok,) = DEV.call{value: msg.value}("");'
  says: the NFT goes to the attestation recipient and the mint price is sent to DEV
  for:
  - justification
  - what
- id: slots
  call: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  fn: slotsRemaining()(uint256)
  is: 9999
  says: slotsRemaining() returns 9,999 at the block
  for:
  - evidence-3
- id: signer-code
  code: '0xf0029810d462f9a4ab413d4e474ed4cf24599013'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-3
- id: erc1271
  selector: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: tx
  tx: '0xd8d58d2e7e7fc060014ade9d80d997b87dc5ff1c53f502d18e5da591eb09271a'
  to: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  ok: true
  says: a transaction to this gate succeeded
  for:
  - evidence-2
- id: minted
  logs: '0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7'
  topic: '0x5699ba2584d46becdd9ca3ce3aed8a1768739121c1a9017ef29754cf88e665d2'
  from: 25082767
  to: 25082767
  topics:
  - '0x000000000000000000000000f0029810d462f9a4ab413d4e474ed4cf24599013'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  count: 1
  says: token 1 was minted to the signer address in that block
  for:
  - evidence-2
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7a17fa5, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-17 is Fixed by vouch and the card has no unfixed; other callers submit the attestation
    and cannot make the immutable SIGNER vouch, so the card must say unfixed: third-party (and name the new-deployment
    path; there is no upgrade).; justification and what-3: the signer being DEV and able to send its own mint does
    not cover other callers'' mints; the card should say the callers who submit the attestation cannot make the
    signer vouch, since mint does not check who calls it and the price is the buy (the card was edited after this answer)'
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: MintGateNFT 0xf7a17fa5 (verified, not a proxy): mint is open to anyone, recovers the attestation
    signer with ecrecover and requires the immutable SIGNER; SIGNER is also DEV and receives the 0.0025 ETH mint
    price, and the attestation names recipient separately from the caller. PQ-17 fixed-signer, INFORMATIONAL, impact
    liveness, unfixed: third-party: other callers submit the signer''s attestation and lose their mints if its account
    takes real code; they cannot make the signer vouch. The signer can send its own mint and vouch, but that does
    not cover other callers. Corrected per the refuter: added unfixed third-party and rewrote title, What happens,
    justification, mechanism and ruled-out; no reader disagreement with the refuter''s pattern objection. Reviewer
    note reworded after settle (mint does not check who calls it). Signer 0xf0029810... has no code; slotsRemaining
    is 9,999; a real mint at block 25,082,767 minted token 1.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable SIGNER with ecrecover check, mint does not check the caller, signer=DEV, no ERC-1271 path, no other card covers it."
  claims: "821c57da2ee656c850e4425d88cac72d35d2a18be0df095232967abeba1903e8"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable SIGNER with ecrecover check, mint does not check the caller, signer=DEV, no ERC-1271 path, no other card covers it."
  claims: "821c57da2ee656c850e4425d88cac72d35d2a18be0df095232967abeba1903e8"
related: []
---

## What happens

The gate mints an NFT to the recipient in a signed attestation, comparing ecrecover to the immutable SIGNER. Other callers' mints revert if the signer takes real code; an EIP-7702 delegation still recovers. The signer is DEV and can send its own mint, but other callers cannot make it vouch.

## Evidence

- [mint](https://etherscan.io/address/0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7#code) recovers the attestation signer with ecrecover and reverts unless it equals the immutable SIGNER.
- [Mint transaction](https://etherscan.io/tx/0xd8d58d2e7e7fc060014ade9d80d997b87dc5ff1c53f502d18e5da591eb09271a) called mint successfully and minted token 1 to the signer address.
- [SIGNER and DEV](https://etherscan.io/address/0xf7a17fa5df55b935ebf34f025e4ed2e5a2d9e1c7#readContract) return 0xf0029810d462f9a4ab413d4e474ed4cf24599013; 9,999 slots remain and the signer has no code.

## Reviewer notes

### Mechanism

mint (MintGateNFT.sol lines 103-158) checks the mint price, the attestation deadline, the 10,000 cap and pkUsed[pkHash], then builds the EIP-712 digest over pkHash, sigHash, recipient and deadline (lines 113-122) and calls _recoverSigner (lines 176-182). _recoverSigner calls ecrecover and reverts on a zero result; mint reverts unless the recovered address equals SIGNER (line 123). SIGNER is declared immutable (line 24) and assigned only in the constructor (line 85), so no function replaces it. On success NFT.mintFromGate mints the NFT to attestation.recipient and forwards msg.value to DEV (lines 136-147). Under EIP-8151 an account with real code recovers as address(0), so every mint sent by another caller reverts; an EIP-7702 delegation still recovers. mint does not check who calls it, and the attestation names recipient separately from the caller; SIGNER equals DEV, so the signer's account can send its own mint and vouch; other callers submitting the attestation cannot make it vouch, so the card is unfixed: third-party. At the block slotsRemaining() is 9,999, the signer account has no code, and the Minted event at block 25,082,767 minted token 1 to the signer address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No setter or upgrade path: SIGNER is immutable (immutable) and the runtime code carries no ERC-1271 selector (erc1271), so a signer with real code has no contract-signature fallback and no key replacement.
- Ruled out: No direct unsigned mint: every mint reaches _recoverSigner and reverts unless it returns SIGNER (recover, ecrecover).
- Ruled out: The study's scan and use leads for this address are empty; no replay exists to cite, so the evidence is the verified source and the on-chain mint (tx, minted).
- Ruled out: State at the block: slotsRemaining() is 9,999 (slots) and the signer account has no code (signer-code), so the mint is live today.
- Ruled out: Covered by the amended EIP-8151: no. The signer is DEV and can send its own mint and vouch (signer, dev, mint-open, payout, typehash, digest), but other callers submit the attestation and cannot make the fixed signer vouch, so it is unfixed: third-party under the PQ-17 rulings (#3442, #3437).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
