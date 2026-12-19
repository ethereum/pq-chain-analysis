---
id: brownxbeanz-e652abbf-rotate-signer-before-migrating
format: 2
title: BrownXBeanz needs a chip key replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a chip key's account takes real code; the owner Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2'
  name: BrownXBeanz
  code: verified
  code_url: https://etherscan.io/address/0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2'
  file: lib/PBT/src/PBTSimple.sol
  line: 177
  has: address chipAddr = signedHash.recover(signatureFromChip);
  says: the chip signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: stored
  source: '0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2'
  file: lib/PBT/src/PBTSimple.sol
  lines:
  - 179
  - 183
  has: TokenData memory tokenData = _tokenDatas[chipAddr];
  says: the recovered address must be in the stored chip map, else InvalidSignature
  for:
  - evidence-1
  - what
- id: transfer
  source: '0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2'
  file: lib/PBT/src/PBTSimple.sol
  line: 154
  has: _transfer(ownerOf(tokenId), _msgSender(), tokenId);
  says: a chip signature moves the token to the caller
  for:
  - what
- id: update
  source: '0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2'
  file: src/BrownXBeanz.sol
  lines:
  - 47
  - 52
  has: function updateChips(address[] calldata chipAddressesOld, address[] calldata chipAddressesNew) external onlyOwner
    {
  says: the owner can replace chip addresses unless a change deadline has passed
  for:
  - evidence-2
  - justification
  - what
- id: deadline
  call: '0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2'
  fn: changeDeadline()(uint128)
  is: '0'
  says: no change deadline is set
  for:
  - evidence-2
  - what
- id: owner
  call: '0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2'
  fn: owner()(address)
  is: '0x2ae6b0630ebb4d155c6e04fcb16840ffa77760aa'
  says: the owner is this address
  for:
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
- id: supply
  call: '0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2'
  fn: supply()(uint16)
  is: '374'
  says: 374 tokens are minted, held by their owners
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e652abbf, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty although the owner Safe can call updateChips to replace a chip key first;
    the card should say so in a verb-first line (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BrownXBeanz needs a chip key replaced before its account takes real code. BrownXBeanz moves tokens
    on an ECDSA signature from a chip key stored in the contract. A chip key whose account takes real code stops
    counting; an EIP-7702 delegation keeps working. The owner, a Safe with threshold 3, can replace chip keys; no
    change deadline is set. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter disagree, objections
    kept as the reader''s notes, none a failing part: action: left empty although the owner Safe can call updateChips
    to replace a chip key first; the card should say so in a verb-first line. Reader (overnight rule): whose set
    to null (no check shows whose money it is).'
related: []
---

## What happens

BrownXBeanz moves tokens on an ECDSA signature from a chip key stored in the contract. A chip key whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner, a Safe with threshold 3, can replace chip keys; no change deadline is set.

## Evidence

- [The chip check](https://etherscan.io/address/0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2#code) recovers the signer with ECDSA, then looks the address up in the stored chip map.
- [updateChips](https://etherscan.io/address/0xe652abbfa31ea7d322facd8dfdc4bd98b99625d2#code) lets the owner swap chip keys while no change deadline is set.

## Reviewer notes

### Mechanism

_getTokenDataForChipSignature (PBTSimple.sol, lines 168-183) hashes msg.sender and a recent blockhash, recovers the signer with ECDSA and requires its address in _tokenDatas, else InvalidSignature. mint (BrownXBeanz.sol, line 23) and transferTokenWithChip use it; the ERC-721 transferFrom and approvals are disabled (ERC721ReadOnly). updateChips (BrownXBeanz.sol, lines 47-52, onlyOwner) swaps a stored chip address unless changeDeadline is set and past; it is 0 at the block. The owner is a Safe 1.3.0 with threshold 3. Under EIP-8151 a chip address with real code would no longer recover, so its token could not be minted or moved until the owner replaces the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the check has none (PBTSimple.sol, lines 168-183).
- Ruled out: a direct path that avoids the signature: transferFrom, safeTransferFrom and approvals revert (ERC721ReadOnly.sol, lines 13-40).
- Ruled out: a closed path: the owner can still call updateChips; changeDeadline is 0, so no deadline applies yet, though the owner could set one.
- Ruled out: who holds a chip key: the code does not say; it only calls the signer a chip. The action is left empty for that reason.
- Ruled out: a gas fault: no fixed gas amount in the recovery path; a real mint (tx 0x52f3d8ea639b61129ca832840b14da79d255341394b1dcfc688befb1b65e761b, block 26137046) went through an ERC-4337 entry point, recovered a chip address with no code, and succeeded.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
