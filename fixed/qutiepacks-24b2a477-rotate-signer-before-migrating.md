---
id: qutiepacks-24b2a477-rotate-signer-before-migrating
format: 2
title: QUTIE signed pack mints and openings stop if the signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  name: QUTIEPacks
  code: verified
  code_url: https://etherscan.io/address/0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69f0554e003526d90b3927f52625f70f599d4a20'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call updateSigner with a new key before moving the signer account to real code.
evidence_level: source
checks:
- id: recover-mint
  source: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  file: contracts/QUTIEPacks.sol
  lines:
  - 303
  - 304
  has: require(recoveredSigner == signerAddress, "Invalid signature");
  says: mintPack accepts only a signature that recovers to the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: recover-reveal
  source: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  file: contracts/QUTIEPacks.sol
  lines:
  - 411
  - 412
  has: require(recoveredSigner == signerAddress, "Invalid signature");
  says: revealPackOpening accepts only a signature that recovers to the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile and asks no ERC-1271
  for:
  - what
- id: rotate
  source: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  file: contracts/QUTIEPacks.sol
  lines:
  - 606
  - 611
  has: function updateSigner(address _newSigner) external onlyOwner {
  says: the owner replaces the stored signer with updateSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setphase
  source: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  file: contracts/QUTIEPacks.sol
  lines:
  - 583
  - 587
  has: function setMintPhase(MintPhase _newPhase) external onlyOwner {
  says: the owner sets the mint phase and can reopen paid minting
  for:
  - what
- id: owner
  call: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  fn: owner()(address)
  is: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  says: the owner that can call updateSigner and setMintPhase
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  fn: signerAddress()(address)
  is: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  says: the stored signer is the owner's own address
  for:
  - action
  - evidence-2
- id: signer-eoa
  code: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - notes
- id: phase
  call: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  fn: currentPhase()(uint8)
  is: 1
  says: the phase is PAMS_HOLDER, so paid minting is closed
  for:
  - what
- id: mint-closed
  call: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  data: '0xff2472810000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Minting not open
  says: mintPack reverts at the block because the phase does not allow minting
  for:
  - what
- id: minted
  call: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  fn: totalPacksMinted()(uint256)
  is: 1
  says: one pack has been minted, which only a signer signature can open
  for:
  - notes
- id: pams-mint-src
  source: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  file: contracts/QUTIEPacks.sol
  lines:
  - 181
  - 182
  has: function claimPamsHolderPack(uint256 pamsTokenId) external nonReentrant {
  says: claimPamsHolderPack mints a pack in the PAMS_HOLDER phase, with no signature
  for:
  - what
- id: pams-phase-open
  call: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  fn: currentPhase()(uint8)
  is: 1
  says: the phase is PAMS_HOLDER, in which claimPamsHolderPack is open
  for:
  - what
- id: pams-claim-works
  call: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  data: '0xc4ab7f1d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x43c7c6747ec17ac5e42f69a721b5fca3df726a58'
  is: 0x
  says: 'the holder of PaM #1 can claim a pack at the block without any signature'
  for:
  - what
- id: owner-eoa
  nonce: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  is: 33
  says: the owner and signer account is live (33 transactions)
  for:
  - notes
- id: chums-points-here
  call: '0xac7842e3fa0485d0f2cf8f25469cbafe3375bf14'
  fn: packContract()(address)
  is: '0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60'
  says: the Chums contract set in this one trusts this address as its pack contract, so opening is live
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
- who: r-24b2a477, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: minting does not need a signature in the current phase: claimPamsHolderPack mints
    free packs to PaM holders with none, and pack 1 was minted that way; say signed (whitelist/public) mints and
    openings stop; what-3: ''both stop'' should be limited to mintPack and revealPackOpening; PaMs-holder claims
    keep working after the signer migrates (the card was edited after this answer)'
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: QUTIE Packs: paid mintPack and revealPackOpening accept only an ECDSA signature of the stored signer
    (the live owner''s own key), no ERC-1271; the owner can replace it with updateSigner. Migration notice, PQ-17,
    INFORMATIONAL. Corrections by the reader: after the refuter''s objection, adopted its checks that PaM holders
    claim packs unsigned and rewrote the title and What happens; after verify_card rejected a notes clause as unproven,
    dropped ''no owner function mints packs or opens them without a signature''.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPack and revealPackOpening require ecrecover == signerAddress (QUTIEPacks.sol:303-304, 411-412); owner/signer EOA can rotate via updateSigner (606-611); mint closed at block, stated"
  claims: "9b239cac9362085f8340cf6b4f1736e11d3b93e4286fb10796726934d87f64d2"
related: []
---

## What happens

Paid pack mints and openings into QUTIE Chums need an ECDSA signature from one stored signer key. Paid minting is closed at this block (the owner can reopen it); PaM holders claim packs unsigned. If the signer's account takes real code, signed mints and openings stop until the owner swaps the key.

## Evidence

- [mintPack and revealPackOpening](https://etherscan.io/address/0x24b2a477ef1c58990e9e2fbc39af0310ab7a1b60#code) require the recovered address to equal the stored signerAddress.
- The [owner](https://etherscan.io/address/0x69f0554e003526d90b3927f52625f70f599d4a20), which is also the signer, can replace the key with updateSigner.

## Reviewer notes

### Mechanism

mintPack (lines 265-339) needs phase WHITELIST or PUBLIC, builds a hash of chain id, contract, sender, nonce, expiry, pack number, free flag and phase, recovers it with OpenZeppelin ECDSA (ecrecover, no ERC-1271) and requires the result to equal signerAddress (lines 303-304). revealPackOpening (lines 368-430) does the same for the chum ids (lines 411-412) and then calls the Chums contract to mint. updateSigner (lines 606-611, onlyOwner) replaces signerAddress. At block 26,438,999 the phase is PAMS_HOLDER (1), so mintPack reverts with Minting not open; setMintPhase (onlyOwner) reopens it. One pack has been minted and opening it needs a signer signature. The signer and the owner are the same EOA, 0x69f0...4a20 (nonce 33); since updateSigner is called directly by the owner, the owner can still rotate after its own account takes real code. In the PAMS_HOLDER phase at the block, claimPamsHolderPack mints a pack to a PaM holder with no signature (a claim by the holder of PaM #1 succeeds), so only the signed mints and openings are affected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: OpenZeppelin ECDSA calls ecrecover only (ECDSA.sol line 148), and the contract has no other check.
- Ruled out: a direct path: claimPamsHolderPack mints without a signature only for PaMs holders in that phase.
- Ruled out: an unused implementation: the address is not a proxy, has its own owner, signer and state, and has minted one pack.
- Ruled out: a rated issue: the recovery forwards all gas through Solidity's ecrecover; no fixed gas amount and no signature rechecked later by another party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
