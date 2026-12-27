---
id: qutiepacks-afdfabe0-rotate-signer-before-migrating
format: 2
title: QUTIE pack mint signer key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints and pack opening break only if the signer key moves to real code; the owner can replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  name: QUTIEPacks
  code: verified
  code_url: https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69f0554e003526d90b3927f52625f70f599d4a20'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with updateSigner before moving the owner and signer account to real code.
evidence_level: source
checks:
- id: recover-mint
  source: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  file: contracts/QUTIEPacks.sol
  lines:
  - 303
  - 304
  has: require(recoveredSigner == signerAddress, "Invalid signature");
  says: mintPack recovers the signature with ECDSA and requires it to equal the stored signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: recover-open
  source: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  file: contracts/QUTIEPacks.sol
  lines:
  - 411
  - 412
  has: address recoveredSigner = ethSignedHash.recover(signature);
  says: revealPackOpening recovers the signature with ECDSA and compares it with signerAddress
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  file: contracts/QUTIEPacks.sol
  lines:
  - 622
  - 627
  has: function updateSigner(address _newSigner) external onlyOwner {
  says: updateSigner, owner-only, replaces the stored signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setphase
  source: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  file: contracts/QUTIEPacks.sol
  lines:
  - 583
  - 587
  has: function setMintPhase(MintPhase _newPhase) external onlyOwner {
  says: the owner can change the mint phase
  for:
  - evidence-3
- id: signer
  call: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  fn: signerAddress()(address)
  is: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  says: the signer key at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  fn: owner()(address)
  is: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
- id: signercode
  code: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  is: empty
  says: the signer and owner account has no code at the block
  for:
  - evidence-2
- id: signernonce
  nonce: '0x69f0554e003526d90b3927f52625f70f599d4a20'
  is: 33
  says: the owner account has sent 33 transactions, so it is live
  for:
  - notes
- id: phase
  call: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  fn: currentPhase()(uint8)
  is: '0'
  says: the mint phase is CLOSED at the block
  for:
  - evidence-3
  - what
- id: minted
  call: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  fn: totalPacksMinted()(uint256)
  is: '0'
  says: no pack has been minted at the block
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
- id: pams-claim
  source: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  file: contracts/QUTIEPacks.sol
  lines:
  - 181
  - 187
  has: require(pamsNFT.ownerOf(pamsTokenId) == msg.sender, "Not PaM owner");
  says: claimPamsHolderPack is gated only by phase and PaM ownership
  for:
  - notes
- id: pams-mint
  source: '0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1'
  file: contracts/QUTIEPacks.sol
  lines:
  - 196
  - 200
  has: _safeMint(msg.sender, packId);
  says: the PaMs claim mints a pack with no signature check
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
- who: r-afdfabe0, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/what-2/justification: packs are also minted without any signature by claimPamsHolderPack(Batch)
    in the PaMs-holder phase; the card should say only the signed mint (mintPack) and pack opening need the key,
    and the PaMs claim is unaffected (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: refuter: PaMs-holder mints need no signature; text corrected to the signed mint and opening'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPack and revealPackOpening require the recovered signer; the PaMs claim mints with none, and the card limits itself to the signed paths; owner live."
  claims: "d9f1aea5639f9338cfc9d0c9a158bff869c5ee92cb5d933f76cd6caa52510201"
related: []
---

## What happens

This pack NFT accepts its signed mint, and opens packs, only with a backend signature that must recover to one stored signer key. If that key's account takes real code, both are refused until the owner sets a new key; an EIP-7702 delegation keeps working. Minting is closed today and no pack exists.

## Evidence

- [mintPack and revealPackOpening](https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code) recover the signature with ECDSA and require it to equal signerAddress.
- [updateSigner](https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code) lets the owner replace the key; the owner and the signer are the same account without code.
- At the block the [contract](https://etherscan.io/address/0xafdfabe07284d4fd1bef18f5c7fcb5cfa17300b1#code) is in its closed phase with no pack minted; the owner can open it with setMintPhase.

## Reviewer notes

### Mechanism

mintPack (lines 265-339) and revealPackOpening (lines 368-430) build a message hash, recover it with OpenZeppelin ECDSA.recover (the ecrecover builtin, all gas forwarded, ECDSA.sol line 148) and revert unless the result equals the stored signerAddress (lines 303-304 and 411-412). The owner replaces signerAddress with updateSigner (lines 622-627) and opens minting with setMintPhase (lines 583-587). At block 26,438,999 signerAddress and owner() are both 0x69f0554e003526d90b3927f52625f70f599d4a20, an account without code with nonce 33; currentPhase is 0 (CLOSED), totalPacksMinted is 0 and chumsContract is unset, and the contract holds no ETH. The owner key, which also holds the signer role, still controls updateSigner by a direct call even after its account takes real code, since onlyOwner checks msg.sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintPack and revealPackOpening have none (lines 303-304, 411-412).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the ecrecover builtin (ECDSA.sol line 148), which forwards all gas.
- Ruled out: a path closed for good: the phase is CLOSED but the owner, a live account without code, can reopen it with setMintPhase.
- Ruled out: a signature others already relied on: mint and reveal signatures are short-lived backend authorisations checked once in the same transaction that uses them, and no pack exists at the block.
- Ruled out: a stop of all minting: claimPamsHolderPack and claimPamsHolderPacksBatch mint in the PaMs-holder phase with no signature; opening those packs still needs one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
