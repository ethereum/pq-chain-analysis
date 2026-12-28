---
id: somacard-c7b9a5da-rotate-signer-before-migrating
format: 2
title: Soma card claims stop if the voucher signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the voucher key's account takes real code; the owner can replace that key with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad'
  name: SomaCard
  code: verified
  code_url: https://etherscan.io/address/0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher key with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad'
  file: src/SomaCard.sol
  lines:
  - 147
  - 148
  has: if (recovered != signer) revert BadSignature();
  says: claim recovers the voucher signature with ECDSA and reverts unless it is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad'
  file: src/SomaCard.sol
  lines:
  - 150
  - 152
  has: _safeMint(to, tokenId);
  says: a valid voucher mints the next card to the address named in it
  for:
  - what
  - whose
- id: setsigner
  source: '0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad'
  file: src/SomaCard.sol
  lines:
  - 102
  - 105
  has: function setSigner(address signer_) external onlyOwner {
  says: the owner replaces the signer with a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad'
  fn: owner()(address)
  is: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x7fa70944eb2e093ce8199ae617d68cd910e0854b'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, which can send transactions
  for:
  - action
  - justification
- id: signer
  call: '0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad'
  fn: signer()(address)
  is: '0xe425b747a1174acbd38440cfd9746e785d712803'
  says: the stored voucher signer at the block
  for:
  - what
- id: signercode
  code: '0xe425b747a1174acbd38440cfd9746e785d712803'
  is: empty
  says: the signer's account has no code yet, so its vouchers still count
  for:
  - what
- id: minted
  call: '0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad'
  fn: minted()(uint256)
  is: 3
  says: 3 cards are minted at the block
  for:
  - what
- id: pending
  call: '0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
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
- who: r-c7b9a5da, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the NFT is minted to the address named in the signed voucher, not to whoever submits
    it (a relayer can submit); it should say ''mints a numbered NFT to the address named in a voucher signed by
    one stored key'' (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SomaCard: a claim needs a voucher signed by one stored key; the owner can replace it. PQ-17, INFORMATIONAL.
    The refuter: the NFT goes to the address in the voucher, not to the submitter; corrected.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim reverts unless ECDSA recovers the stored signer and mints to the address in the voucher; the owner's direct setSigner replaces it: PQ-17, covered."
  claims: "fb9060e4519482093f2ddeef34133f6cb8bd57efeb64898a6c3a253ec2921170"
related: []
---

## What happens

This Web Summit card mints a numbered NFT to the address named in a voucher signed by one stored key; 3 of 200 are minted. If that key's account takes real code, every claim reverts until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad#code) recovers the voucher signature with ECDSA and reverts unless it matches the stored signer.
- [setSigner](https://etherscan.io/address/0xc7b9a5da31eed857cdc5fa76735a641c5d38fdad#code) lets the [owner](https://etherscan.io/address/0x7fa70944eb2e093ce8199ae617d68cd910e0854b) replace the signer key.

## Reviewer notes

### Mechanism

claim(to, claimId, signature) (SomaCard.sol, lines 138-154) builds the EIP-712 hash of CardVoucher(to, claimId), recovers it with OpenZeppelin ECDSA.recover (line 147) and reverts BadSignature unless the recovered address equals the stored signer (line 148); it then marks the claimId used and mints the next token id to `to` (lines 150-152), up to MAX_SUPPLY 200. Anyone may submit a voucher. setSigner (lines 102-106, onlyOwner) replaces the signer with any non-zero address. At block 26,438,999 the signer is 0xe425…2803, an account with no code; the owner is 0x7fa7…854b, an EOA with an EIP-7702 delegation; no ownership transfer is pending; 3 cards are minted, 197 remain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claim has none (lines 146-148).
- Ruled out: a mint without a voucher: SomaCard has no owner mint; its external functions are setSigner, setArtURI, freezeArt and claim (lines 102-154).
- Ruled out: a rated finding for vouchers already handed out: the owner can already void them without any migration by calling setSigner, so migrating adds nothing for their holders.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
