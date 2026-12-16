---
id: spiritofsatoshi-3c3d5e05-rotate-signer-before-migrating
format: 2
title: Spirit of Satoshi tokens stop moving if their chip moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a chip's account moves to real code; the owner can remap that chip to a new one first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  name: SpiritOfSatoshi
  code: verified
  code_url: https://etherscan.io/address/0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Remap a chip to a new one with updateChips before that chip's account moves to real code.
evidence_level: source
checks:
- id: chip
  source: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  file: lib/PBT/src/IPBT.sol
  line: 19
  has: The address for the chip embedded in the physical item
  says: the signing key is a chip embedded in the physical item
  for:
  - what
- id: recover
  source: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  file: lib/PBT/src/PBTSimple.sol
  line: 177
  has: address chipAddr = signedHash.recover(signatureFromChip);
  says: the chip's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  file: lib/PBT/src/PBTSimple.sol
  lines:
  - 179
  - 183
  has: revert InvalidSignature();
  says: the call reverts unless the recovered chip is registered
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  file: lib/PBT/src/PBTSimple.sol
  lines:
  - 126
  - 128
  has: _mint(_msgSender(), tokenId);
  says: minting checks the chip's signature, then mints its token to the caller
  for:
  - what
- id: transfer
  source: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  file: lib/PBT/src/PBTSimple.sol
  lines:
  - 150
  - 155
  has: _transfer(ownerOf(tokenId), _msgSender(), tokenId);
  says: a transfer checks the chip's signature, then moves its token to the caller
  for:
  - what
- id: readonly
  source: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  file: lib/PBT/src/ERC721ReadOnly.sol
  line: 31
  has: revert("ERC721 public transferFrom not allowed");
  says: plain ERC-721 transfers revert
  for:
  - what
- id: minted
  call: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xd310e1d9f348f86287f091bf9df1bb6eeb026bec'
  says: token 1 is minted and has a holder
  for:
  - what
- id: setter
  source: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  file: src/SpiritOfSatoshi.sol
  line: 49
  has: function updateChips(address[] calldata chipAddressesOld, address[] calldata chipAddressesNew) external onlyOwner
    {
  says: the owner can update chips
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remap
  source: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  file: lib/PBT/src/PBTSimple.sol
  lines:
  - 78
  - 82
  has: _tokenDatas[newChipAddress] = TokenData(tokenId, newChipAddress, true);
  says: updateChips moves a chip's token id to a new chip address and deletes the old one
  for:
  - action
  - evidence-2
  - what
- id: deadline-code
  source: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  file: src/SpiritOfSatoshi.sol
  line: 50
  has: if (changeDeadline != 0 && block.timestamp > changeDeadline) {
  says: updateChips is blocked only once a non-zero change deadline has passed
  for:
  - action
  - evidence-2
  - justification
- id: deadline
  call: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  fn: changeDeadline()(uint128)
  is: 0
  says: no change deadline is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2'
  fn: owner()(address)
  is: '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
  says: the owner that can call updateChips
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a multisig that needs 3 signatures
  for:
  - evidence-2
  - justification
- id: safe-nonce
  call: '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
  fn: nonce()(uint256)
  is: 161
  says: the owner multisig has executed 161 transactions, so it is live
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3c3d5e05, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: SpiritOfSatoshi mints and moves need each chip''s ECDSA signature; owner Safe can
    remap chips with updateChips while changeDeadline is 0. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "0f490cfd9995ebbaefd87314d60f0791545a29ea329b69c22b6fff2069bb0fc0"
related: []
---

## What happens

Each token is tied to a chip in a physical item; minting and every transfer need the chip's ECDSA signature, and plain transfers always revert. If a chip's account moves to real code, its token cannot be minted or moved until the owner remaps it; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2#code) recovers the chip's signature with ECDSA and reverts unless that chip is registered.
- [updateChips](https://etherscan.io/address/0x3c3d5e05fb83be9ba9c85c72cfb6a82174eacec2#code) lets the owner, a 3-signature multisig, remap chips; no change deadline is set.

## Reviewer notes

### Mechanism

mintSpiritHoodie (open: canMint is true, 12 of 98 minted) and both transferTokenWithChip functions call _getTokenDataForChipSignature, which checks the block number is within the last 100 blocks, hashes the caller with that block's hash, recovers the signer with OpenZeppelin ECDSA (the ecrecover builtin, all gas forwarded) and reverts InvalidSignature unless _tokenDatas holds that chip. Minting gives the chip's token to the caller; a transfer moves it from its holder to the caller. approve, transferFrom and safeTransferFrom revert, so the chip's signature is the only way a token moves. updateChips (onlyOwner) moves a chip's token id to a new chip address and deletes the old one, unless changeDeadline is non-zero and passed; changeDeadline is 0 at the block, and setChangeDeadline can set it once. The owner is a multisig with threshold 3 that has executed 161 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a chip with code: _getTokenDataForChipSignature has none (PBTSimple lines 158-184).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the ecrecover builtin, which forwards all gas.
- Ruled out: a direct path: approve, transferFrom and both safeTransferFrom revert in ERC721ReadOnly.
- Ruled out: a closed path: canMint is true, supply is 12 of 98, token 1 has a holder, and changeDeadline is 0, so the owner can still remap chips. No transaction called the address in the 90 days to the block.
- Ruled out: unset keys: chip addresses are only in storage mappings and events; the minted tokens show chips were registered, but the current chip addresses were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
