---
id: hempbased-bc81fc1a-rotate-signer-before-migrating
format: 2
title: Hempbased allowlist mint stops if its signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  name: Hempbased
  code: verified
  code_url: https://etherscan.io/address/0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x92613369748e974e81a34025c581054df13189ab'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 25
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: mintfn
  source: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  file: contracts/Hempbased.sol
  lines:
  - 60
  - 66
  has: signerIsValid(HASH_1, _signature)
  says: whitelistMint requires a valid signature and charges the allowlist price
  for:
  - what
- id: mintto
  source: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  file: contracts/Hempbased.sol
  line: 68
  has: _safeMint(msg.sender, _quantity);
  says: the signed mint gives the NFTs to the buyer who calls it
  for:
  - notes
- id: recover
  source: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  file: contracts/Hempbased.sol
  lines:
  - 234
  - 236
  has: messagehash.toEthSignedMessageHash().recover(
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  file: contracts/Hempbased.sol
  line: 237
  has: require(signer == SIGNER, "Signature not valid");
  says: the recovered address must equal the stored SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  file: contracts/Hempbased.sol
  lines:
  - 94
  - 96
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace SIGNER
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  fn: owner()(address)
  is: '0x92613369748e974e81a34025c581054df13189ab'
  says: the owner at the block is a non-zero address
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  fn: SIGNER()(address)
  is: '0x54039c037d777476e0d3068e53bd7b09131389d5'
  says: one signer key is stored at the block
  for:
  - what
- id: signercode
  code: '0x54039c037d777476e0d3068e53bd7b09131389d5'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: starttime
  call: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  fn: whitelistBatchTime()(uint256)
  is: '1676826000'
  says: the allowlist mint start is 19 February 2023, in the past at the block
  for:
  - what
- id: startmod
  source: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  file: contracts/Hempbased.sol
  line: 253
  has: require(block.timestamp >= _startTime, "Not yet started");
  says: the only time guard is a start time; there is no end
  for:
  - what
- id: withdraw-owner
  source: '0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f'
  file: contracts/Hempbased.sol
  lines:
  - 132
  - 135
  has: payable(owner()).call{
  says: withdraw, owner-only, sends the contract's whole ETH balance (the sale income) to the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bc81fc1a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the contract''s money is only sale proceeds that withdraw() sends to the owner, so value.whose
    should be operator, not users (the card was edited after this answer)'
- who: reader-75, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hempbased (verified NFT): whitelistMint accepts only a signature that recovers to the stored
    SIGNER, an account without code, with no ERC-1271 path; the owner, a live account without code, replaces it
    with setSigner. A signer that takes real code stops allowlist mints until replaced: PQ-17, INFORMATIONAL (was
    LOW), liveness. Live at the block: started 19 Feb 2023, no end, per-buyer limit 2, no cap, no pause. Refuter
    objection resolved by me: whose said users, but the contract holds only sale income, which withdraw sends to
    the owner; set whose to operator with a check of those lines. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signerIsValid requires ECDSA recover == SIGNER (Hempbased.sol:230-237), setSigner is onlyOwner (:94-96); whitelistBatchTime 1676826000 read at block, start-only guard, so the path is live"
  claims: "64b1c3b463e8de691d1f52e5df1d97bbcd209bc3c6db5559aa5c3bb3ae10c38b"
- who: "skylenet:T-01a263f0-012f-7646-b6a4-3f878c728e2b, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signerIsValid requires recover == SIGNER (Hempbased.sol:237) with no ERC-1271 path, setSigner is onlyOwner, and the mint started 19 Feb 2023 with no end: live, as stated"
  claims: "64b1c3b463e8de691d1f52e5df1d97bbcd209bc3c6db5559aa5c3bb3ae10c38b"
related: []
---

## What happens

Hempbased lets allowlisted buyers mint NFTs at the allowlist price when one stored signer key signed for them. The allowlist mint opened in February 2023 and has no end time. If the signer's account takes real code, the mint refuses every signature; an EIP-7702 delegation keeps working.

## Evidence

- [signerIsValid](https://etherscan.io/address/0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f#code) recovers the signature with ECDSA and requires it to equal the stored SIGNER.
- [setSigner](https://etherscan.io/address/0xbc81fc1a96eb2870f390fc1e8fb374fca2bb1d8f#code) lets the owner replace SIGNER.

## Reviewer notes

### Mechanism

whitelistMint (Hempbased.sol lines 60-69) runs withinWhitelistAllocatedSupply (lines 210-218: at most WHITELIST_ALLOCATION, 2, per sender, no setter), hasMintStarted(whitelistBatchTime) (lines 252-255), signerIsValid (lines 230-239) and ethValueCheck(whitelistPrice). signerIsValid hashes (this, keccak256('BATCH_1'), msg.sender), applies the eth-signed-message prefix, recovers with OpenZeppelin ECDSA and requires the result to equal the stored SIGNER (line 237). SIGNER is 0x54039c...89d5 at the block, an account without code; setSigner (lines 94-96, onlyOwner) replaces it; the owner is 0x92613369...89ab. whitelistBatchTime is 1676826000 (19 Feb 2023) at the block, so the path is live; setMintTime (lines 122-128, onlyDelegates) could move it. No pause and no total supply check on this path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: signerIsValid has none (lines 230-239).
- Ruled out: a direct twin of the signed act: publicMint (lines 71-79) needs no signature but sells at mintPrice under a separate allocation, a different act; crossmintPublic answers only crossmintAddress; teamMint is owner-only.
- Ruled out: a dormant path: whitelistBatchTime read at the block is the 2023 start, with no end time.
- Ruled out: a rated issue: OpenZeppelin ECDSA forwards all gas to the precompile, and the dossier lists no replays for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
