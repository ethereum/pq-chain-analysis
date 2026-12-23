---
id: uxuysmartlogic-05f83522-signed-shortcut-lost
format: 2
title: UxuySmartLogic loses admin- and entry-run batches if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; it can still call executeBatch directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x05f83522a535360b0300a8519f379075041a2862"
  name: "UxuySmartLogic"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x05f83522a535360b0300a8519f379075041a2862#code
  proxy_of: "0x68f2a9688bcfa153939d15e593ac675b466a8146"
  copies: 26
  family: "0x1848858ebe77de20c86de0d1de5ee1013b2b944174493509e4622579223d4632"
  upgradeable: "yes"
  admin: "0x30aaf420a60946c26bd2644b9742e802005d6c8a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Call executeBatch directly, or change the admin/entry, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0x05f83522a535360b0300a8519f379075041a2862"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000068f2a9688bcfa153939d15e593ac675b466a8146"
  says: the proxy runs the verified UxuySmartLogic implementation
  for:
  - notes
- id: owner
  call: "0x05f83522a535360b0300a8519f379075041a2862"
  fn: owner()(address)
  is: "0x30aaf420a60946c26bd2644b9742e802005d6c8a"
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
  - admin
- id: owner-code
  code: "0x30aaf420a60946c26bd2644b9742e802005d6c8a"
  is: delegation
  target: "0xa2c6eb5f4095a19571a206f39612faadbbe702cf"
  says: the owner is a key-held account with an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: "0x30aaf420a60946c26bd2644b9742e802005d6c8a"
  is: 1
  says: the owner has sent one transaction
  for:
  - evidence-3
  - notes
- id: admin
  call: "0x05f83522a535360b0300a8519f379075041a2862"
  fn: admin()(address)
  is: "0x65ac2099f848192b7bcf35ee23c3cf7e07ec02fa"
  says: the separate admin address
  for:
  - what
  - notes
- id: entry
  call: "0x05f83522a535360b0300a8519f379075041a2862"
  fn: entry()(address)
  is: "0x743cb7d6d8fbbf93806dec9b7700743a2641dae2"
  says: the separate entry address
  for:
  - what
  - notes
- id: entrysig
  source: "0x68f2a9688bcfa153939d15e593ac675b466a8146"
  file: contracts/UxuySmartLogic.sol
  lines: [173, 176]
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, params.ownerSignature);
  says: executeBatchByEntry needs ECDSA to recover the owner from a signature the entry presents
  for:
  - evidence-1
  - justification
  - what
- id: adminsig
  source: "0x68f2a9688bcfa153939d15e593ac675b466a8146"
  file: contracts/UxuySmartLogic.sol
  lines: [139, 143]
  has: address recoveredSigner = ECDSA.recover(ethSignedMessageHash, params.ownerSignature);
  says: executeBatchByAdmin needs the same ECDSA recovery unless the admin is pre-authorized
  for:
  - evidence-1
  - what
- id: no1271
  selector: "0x68f2a9688bcfa153939d15e593ac675b466a8146"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: executebatch-src
  source: "0x68f2a9688bcfa153939d15e593ac675b466a8146"
  file: contracts/UxuySmartLogic.sol
  lines: [112, 116]
  has: external whenNotPaused onlyOwner nonReentrant{
  says: executeBatch is the owner's own direct path, gated only by onlyOwner, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner-src
  source: "0x68f2a9688bcfa153939d15e593ac675b466a8146"
  file: contracts/UxuySmartLogic.sol
  lines: [54, 57]
  has: require(msg.sender == owner, "Not the owner");
  says: onlyOwner checks the caller's address, not a signature
  for:
  - action
  - evidence-2
  - what
- id: exec-owner
  call: "0x05f83522a535360b0300a8519f379075041a2862"
  data: "0x47e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x30aaf420a60946c26bd2644b9742e802005d6c8a"
  is: 0x
  says: the owner can call executeBatch directly, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: "0x05f83522a535360b0300a8519f379075041a2862"
  data: "0x47e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: 'Not the owner'
  says: another address cannot call executeBatch
  for:
  - evidence-2
- id: changeowner-src
  source: "0x68f2a9688bcfa153939d15e593ac675b466a8146"
  file: contracts/UxuySmartLogic.sol
  lines: [89, 93]
  has: pendingOwnerChange[newOwner] = block.timestamp + 7 days;
  says: the owner can also start a new, 7-day-delayed owner change directly
  for:
  - action
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-19
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeBatchByEntry/ByAdmin recover the owner by ECDSA (lines 142/175); executeBatch is onlyOwner by msg.sender (54-57, 112-129); checks ok."
  claims: "5c69bd7e730ed58dcc1a64dcfbf5e29ed01a2cb4d61888a4eebd17078b38bba7"
related: []
---

## What happens

This UxuySmartLogic wallet lets its admin or entry run owner-signed batches by ECDSA; if the owner's account takes real code those signed batches fail, but the owner can still call executeBatch directly, with no signature.

## Evidence

- [executeBatchByEntry and executeBatchByAdmin](https://sourcify.dev/server/repo-ui/1/0x68f2a9688bcfa153939d15e593ac675b466a8146) need ECDSA to recover the owner from a presented signature.
- [executeBatch](https://sourcify.dev/server/repo-ui/1/0x68f2a9688bcfa153939d15e593ac675b466a8146) and the owner-change functions accept a direct call from the owner, with no signature.
- The [owner](https://etherscan.io/address/0x30aaf420a60946c26bd2644b9742e802005d6c8a) is a key-held account with an EIP-7702 delegation, which still recovers under EIP-8151.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of UxuySmartLogic 0x68f2a9688bcfa153939d15e593ac675b466a8146, initialized, with three distinct roles: owner, admin and entry. executeBatchByAdmin (lines 132-165) and executeBatchByEntry (lines 168-197) both build a message hash over the batch and recover its signer with ECDSA.recover (lines 142/175), reverting unless the recovered address equals the stored owner; the admin path skips this only inside a pre-authorized window the owner itself sets (setAdminAuthorization). executeBatch (lines 112-129) needs none of that: it is gated only by the onlyOwner modifier (lines 54-57), which checks msg.sender == owner directly. changeOwner/confirmChangeOwner (lines 89-101) let the owner start and, after 7 days, complete a direct owner change, also with no signature. The owner 0x30aaf420a60946c26bd2644b9742e802005d6c8a has an EIP-7702 delegation (nonce 1), not real code.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 26 addresses running this proxy code; no account of this family holds value, so the first row was taken (per the brief).
- Ruled out: a wallet fully locked by its stored key (PQ-17): the owner keeps the full batch-execution act by direct call (executeBatch), so what admin/entry lose is a signed shortcut, not a key the wallet refuses until it is replaced.
- Ruled out: an ERC-1271 route: the implementation has no isValidSignature selector; both signed paths use plain ECDSA.recover only.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unset owner: owner() returns a non-zero address and nonce() (the batch-execution nonce) reads 0, consistent with an initialized, unused wallet.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
