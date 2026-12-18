---
id: nxtsweatshirtpbt-2f5aea78-rotate-signer-before-migrating
format: 2
title: NXT sweatshirt chip keys must be replaced before they take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a chip key's account takes real code; the owner Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  name: NxtSweatshirtPBT
  code: verified
  code_url: https://etherscan.io/address/0x2f5aea7813cb146bf79a87cc918f26c686328a25#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a chip key with updateChips before the address of that chip takes real code, and set no change deadline
  before then.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  file: lib/PBT/src/PBTSimple.sol
  line: 177
  has: address chipAddr = signedHash.recover(signatureFromChip);
  says: the chip signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  file: lib/PBT/src/PBTSimple.sol
  lines:
  - 179
  - 183
  has: TokenData memory tokenData = _tokenDatas[chipAddr];
  says: the recovered address must be in the stored chip map, else InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  file: src/NxtSweatshirtPBT.sol
  lines:
  - 23
  - 37
  has: _mintTokenWithChip(signatureFromChip, blockNumberUsedInSig);
  says: minting needs canMint, supply below 250 and a chip signature
  for:
  - what
- id: transfer
  source: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  file: lib/PBT/src/PBTSimple.sol
  line: 154
  has: _transfer(ownerOf(tokenId), _msgSender(), tokenId);
  says: a chip signature moves the token to the caller
  for:
  - what
- id: xfer-off
  call: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  fn: transferFrom(address,address,uint256)()
  args:
  - '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
  - '0x000000000000000000000000000000000000dead'
  - '1'
  reverts_with: ERC721 public transferFrom not allowed
  says: the plain ERC-721 transfer is disabled
  for:
  - what
- id: canmint
  call: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  fn: canMint()(bool)
  is: 'true'
  says: minting is open at the block
  for:
  - what
- id: supply
  call: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  fn: supply()(uint8)
  is: '58'
  says: 58 tokens are minted
  for:
  - what
- id: update
  source: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  file: src/NxtSweatshirtPBT.sol
  lines:
  - 47
  - 52
  has: function updateChips(address[] calldata chipAddressesOld, address[] calldata chipAddressesNew) external onlyOwner
    {
  says: the owner can replace chip addresses unless a change deadline has passed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setdeadline
  source: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  file: src/NxtSweatshirtPBT.sol
  lines:
  - 66
  - 71
  has: function setChangeDeadline(uint128 timestamp) external onlyOwner {
  says: the owner can set a change deadline once, after which updateChips is closed
  for:
  - action
- id: deadline
  call: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  fn: changeDeadline()(uint128)
  is: '0'
  says: no change deadline is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x2f5aea7813cb146bf79a87cc918f26c686328a25'
  fn: owner()(address)
  is: '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
  says: the owner is this Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe with a threshold of 3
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
- who: r-2f5aea78, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NxtSweatshirtPBT mints and moves its tokens only on an ECDSA signature from a stored chip key
    (minting open, 58 of 250 minted). A chip key whose account takes real code stops counting, so it is a PQ-17
    migration notice, INFORMATIONAL, re-rated from LOW: the owner, a 3-of-6 Safe, replaces the key with updateChips
    first, while no change deadline is set. The refuter agreed with no objections; no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches the re-run checks and the cited source lines; updateChips is open with no deadline, owner is a threshold-3 Safe; INFORMATIONAL PQ-17 fits."
  claims: "b462b0d842453c4408ff3f5eb8fe2aacfd6abcb1b21fb47bb8347e35bc1c04f7"
related: []
---

## What happens

This token mints and moves only on an ECDSA signature from a stored chip key; minting is open, 58 of 250 minted. A chip key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner, a Safe with threshold 3, can replace chip keys; no change deadline is set.

## Evidence

- [The chip check](https://etherscan.io/address/0x2f5aea7813cb146bf79a87cc918f26c686328a25#code) recovers the signer with ECDSA and requires its address in the stored chip map.
- [updateChips](https://etherscan.io/address/0x2f5aea7813cb146bf79a87cc918f26c686328a25#code) lets the owner swap chip keys while no change deadline is set.

## Reviewer notes

### Mechanism

_getTokenDataForChipSignature (PBTSimple.sol, lines 158-184) requires a block at most 100 blocks old, hashes msg.sender and its blockhash with the eth_sign prefix, recovers the signer with ECDSA (line 177) and requires the address in _tokenDatas, else InvalidSignature. mintNxtSweatshirtPBT (NxtSweatshirtPBT.sol, lines 23-37) needs canMint and supply below 250, then mints the chip's token to the caller; transferTokenWithChip moves the chip's token to the caller. ERC-721 transfers and approvals revert (ERC721ReadOnly). updateChips (NxtSweatshirtPBT.sol, lines 47-52, onlyOwner) swaps a stored chip address unless changeDeadline is set and past; it is 0 at the block, and setChangeDeadline (lines 66-71) can set it once. The owner is a Safe with threshold 3 of 6 owners, none with code. Under EIP-8151 a chip address with real code no longer recovers, so its token can be neither minted nor moved until the owner replaces the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a chip with code: the check has none (PBTSimple.sol, lines 158-184).
- Ruled out: a direct path that avoids the signature: transferFrom reverts with 'ERC721 public transferFrom not allowed'; approvals revert too (ERC721ReadOnly.sol, lines 13-40).
- Ruled out: a closed path: canMint is true, supply is 58 of 250, changeDeadline is 0, and the owner is a Safe whose six owners hold no code.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin's ECDSA through Solidity's ecrecover, which forwards all gas.
- Ruled out: a signature others already rely on: the chip signs the caller and a block hash at most 100 blocks old, checked in the same call that mints or moves the token.
- Ruled out: a proxy or template copy: the address holds its own 8,980-byte verified code, with no proxy slot and no DELEGATECALL; the dossier lists no copies.
- Ruled out: who holds a chip key: the code only calls the signer a chip, so the action is addressed to the owner, who can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
