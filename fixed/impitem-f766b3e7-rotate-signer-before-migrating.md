---
id: impitem-f766b3e7-rotate-signer-before-migrating
format: 2
title: Ether Kingdoms item owner must hand over the minting key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops if the owner's account takes real code; the owner can still transfer ownership by a
  direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  name: ImpItem
  code: verified
  code_url: https://etherscan.io/address/0xf766b3e7073f5a6483e27de20ea6f59b30b28f87#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Transfer ownership to a key that stays a plain account before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  file: ImpItem.sol
  line: 42
  has: return ecrecover(toEthSignedMessageHash(hash), v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  file: ImpItem.sol
  lines:
  - 689
  - 692
  has: abi.encodePacked(msg.sender, _tokenId, _uri)
  says: mint signs over the caller, the token id and the URI
  for:
  - what
- id: match
  source: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  file: ImpItem.sol
  lines:
  - 695
  - 697
  has: require(addressRecovered == owner);
  says: the recovered address must be the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  file: ImpItem.sol
  lines:
  - 90
  - 98
  has: function transferOwnership(address _newOwner) public onlyOwner {
  says: the owner replaces itself by a direct call checked on msg.sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  fn: owner()(address)
  is: '0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c'
  says: the owner is set
  for:
  - action
  - justification
- id: ownercode
  code: '0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c'
  is: empty
  says: the owner is a plain account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c'
  is: 89
  says: the owner has sent transactions
  for:
  - notes
- id: name
  call: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  fn: name()(string)
  is: Ether Kingdoms Items
  says: the token's name on chain
  for:
  - what
- id: supply
  call: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  fn: totalSupply()(uint256)
  is: '2907'
  says: 2,907 items are minted
  for:
  - notes
- id: owner-nonce-now
  nonce: '0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c'
  is: 89
  says: the owner has sent 89 transactions
  for:
  - what
- id: supply-now
  call: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  fn: totalSupply()(uint256)
  is: '2907'
  says: 2907 items now
  for:
  - what
- id: supply-2021
  call: '0xf766b3e7073f5a6483e27de20ea6f59b30b28f87'
  fn: totalSupply()(uint256)
  is: '2907'
  at: 12753026
  says: 'already 2907 items right after the last recorded recovery: no mint since mid-2021'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f766b3e7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: ImpItem mints need the owner''s ECDSA signature; no mint since mid-2021
    (added after the refuter''s objection); owner can transferOwnership; refuter re-checked and agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Ether Kingdoms item owner must hand over the minting key before taking real code: all 12 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other ca"
  claims: "493edea8c4e06f81bbbdc3c8d2da337928d485be2b4a5253c3e3c513ea6ffaf6"
related: []
---

## What happens

This Ether Kingdoms Items token mints an item to the caller only with the owner's ECDSA signature. No item has been minted since mid-2021; the owner key is live. If the owner's account takes real code, minting stops until ownership moves to another key; a 7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xf766b3e7073f5a6483e27de20ea6f59b30b28f87#code) recovers the signer with ECDSA and requires it to be the owner; transferOwnership lets the owner name a new one.

## Reviewer notes

### Mechanism

mint(uint,string,bytes) (lines 689-701) hashes msg.sender, the token id and the URI, recovers the signer with ECRecovery.recover (ecrecover over the eth-signed-message hash, line 42) and requires it to equal the stored owner (line 697); then _mint gives the token to the caller. No pause, cap or window guards mint; the only other guard is that the token id is not minted yet. The owner is an EOA with no code and nonce 89, so the path is live. transferOwnership (lines 90-99, onlyOwner) checks msg.sender, not a signature, so an owner whose account takes real code can still hand ownership to a plain key. The contract holds no ETH or priced tokens; 2,907 items are minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or code-size branch for the owner: mint has none (lines 689-697).
- Ruled out: a mint without the signature: _mint is internal and only mint calls it (lines 457, 626, 701).
- Ruled out: a gas issue: the recovery uses Solidity's ecrecover, which forwards all gas; the dossier lists no replay.
- Ruled out: renounced or unset owner: owner() returns 0x6e83d1bba29a66fef2ed82dc46b486b46c70f29c, an account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
