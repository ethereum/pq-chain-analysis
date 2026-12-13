---
id: cvcollectibles-25dca748-signed-shortcut-lost
format: 2
title: cvCollectibles relayed calls stop for accounts that take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an account moves to real code, and the same functions stay open to a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  name: cvCollectibles
  code: verified
  code_url: https://etherscan.io/address/0x25dca74800852cd9e384970a9e6a29151ff0ed8f#code
  copies: 24
  family: fab896d2cf67569445cebe4a58d13a07
  upgradeable: 'no'
  admin: '0xfccb96245ece8c0c0ba80992a5719cba1e2f504f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call mint and setURI directly from the owner account once it takes real code; relayed calls stop working
  for it.
evidence_level: source
checks:
- id: ecdsa
  source: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  file: cvCollectibles.sol
  lines:
  - 1425
  - 1426
  has: ecrecover(
  says: verify() requires the named user to equal the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  file: cvCollectibles.sol
  lines:
  - 1388
  - 1389
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check, the contract calls itself with the user's address appended
  for:
  - evidence-1
  - what
- id: direct-sender
  source: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  file: cvCollectibles.sol
  lines:
  - 1227
  - 1238
  has: sender = msg.sender;
  says: for any call not from the contract itself, the acting account is the direct caller
  for:
  - evidence-1
  - justification
  - what
- id: direct-approve
  source: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  file: cvCollectibles.sol
  line: 880
  has: from == _msgSender() || isApprovedForAll(from, _msgSender())
  says: transfers accept the holder or an approved operator as the caller, with no signature
  for:
  - justification
  - what
- id: owner-only-uri
  source: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  file: cvCollectibles.sol
  line: 1460
  has: function setURI(string memory uri_) public onlyOwner {
  says: setURI is owner-only and callable directly
  for:
  - action
- id: owner-only-mint
  source: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  file: cvCollectibles.sol
  line: 1474
  has: ) public onlyOwner {
  says: mint is owner-only and callable directly
  for:
  - action
- id: owner
  call: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  fn: owner()(address)
  is: '0xfccb96245ece8c0c0ba80992a5719cba1e2f504f'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-delegation
  code: '0xfccb96245ece8c0c0ba80992a5719cba1e2f504f'
  is: delegation
  says: the owner account holds an EIP-7702 delegation, not real code, so its signatures still recover
  for:
  - action
- id: owner-nonce
  call: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  fn: getNonce(address)(uint256)
  args:
  - '0xfccb96245ece8c0c0ba80992a5719cba1e2f504f'
  is: '0'
  says: the owner has never had a relayed call executed
  for:
  - what
- id: no-tokens
  storage: '0x25dca74800852cd9e384970a9e6a29151ff0ed8f'
  slot: '0x9'
  is: '0'
  says: the token id counter is zero, so mint has never been called
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-25dca748, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; cvCollectibles executeMetaTransaction accepts only an ECDSA match,
    direct calls stay open. Dormant: no token minted, owner live. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction requires ecrecover == account, direct call acts as sender; state stated: no token minted, owner never relayed"
  claims: "1fa962e5a3b41a0a7e5c8f65b7c0eada8cea5df49cdb1c56376dee5b5d70f4f1"
related: []
---

## What happens

This ERC-1155 collection runs a relayed call when the named account signed it with ECDSA; a direct call does the same. An account that takes real code loses only the relayed path; an EIP-7702 delegation keeps it. No token is minted yet, and its owner has never relayed a call.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x25dca74800852cd9e384970a9e6a29151ff0ed8f#code) runs a call only if ecrecover returns the named account; a direct call acts as its sender.

## Reviewer notes

### Mechanism

executeMetaTransaction (lines 1360-1394) builds a MetaTransaction from the user's nonce, checks verify(), which requires the named userAddress to equal ecrecover of the EIP-712 hash (lines 1416-1432), then calls the contract itself with userAddress appended (lines 1388-1389). _msgSender (ContextMixin, lines 1222-1241) reads that appended address only when msg.sender is the contract itself, else it is msg.sender. So setApprovalForAll, safeTransferFrom, safeBatchTransferFrom, and the owner-only mint and setURI all work by a direct call from the same account. Under EIP-8151 ecrecover returns nothing for an account with real code, so verify fails for it and only the relayed path is lost. Storage at the block: inited is 1 (slot 4), the owner (slot 7) and creator (slot 8) are 0xfccb96245ece8c0c0ba80992a5719cba1e2f504f, the token id counter (slot 9, between creator and _name in declaration order; slot 10 holds the name SavageDogs Wearable) is 0, so mint was never called. The owner account holds an EIP-7702 delegation, which still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: verify() has none (lines 1416-1432).
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover builtin forwards the available gas, and the dossier lists no replay that fails under EIP-8151 alone.
- Ruled out: a proxy or upgrade path: the tool reads the address as not upgradeable, and the code is called directly; it is initialized by its own constructor (inited is 1).
- Ruled out: a rechecked signature held by another party: a relayed call is executed at once and the nonce increments, so no signature is checked later.
- Ruled out: the 23 other addresses with the same code have their own state and are not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
