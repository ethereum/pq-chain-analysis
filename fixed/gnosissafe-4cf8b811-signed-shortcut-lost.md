---
id: gnosissafe-4cf8b811-signed-shortcut-lost
format: 2
title: Safe owner's ECDSA signature stops counting once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still send or approve on-chain, or
  swap itself out.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  name: GnosisSafe
  code: verified
  code_url: https://etherscan.io/address/0xe79e261d44fbbc975f1b08ea633495fecbc42b43#code
  proxy_of: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  copies: 10
  family: 0acfea640ab9e88e54b7d086291a0e7b
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Send Safe transactions directly or approve them on-chain, or swap the owner out, before its account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000e79e261d44fbbc975f1b08ea633495fecbc42b43'
  says: slot 0 of the proxy holds the Safe 1.3.0 singleton
  for:
  - proxy_of
- id: delegate
  source: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  file: GnosisSafeProxy.sol
  line: 36
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the address in slot 0
  for:
  - proxy_of
- id: version
  call: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  fn: VERSION()(string)
  is: 1.3.0
  says: the code that runs here answers Safe version 1.3.0
  for:
  - name
- id: gs-name
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/GnosisSafe.sol
  line: 19
  has: contract GnosisSafe is
  says: the singleton's verified contract is GnosisSafe
  for:
  - name
- id: ecdsa
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an entry with a default v recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/GnosisSafe.sol
  line: 301
  has: owners[currentOwner] != address(0)
  says: each signer must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/GnosisSafe.sol
  line: 285
  has: isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a v=0 entry asks the owner contract through isValidSignature
  for:
  - evidence-1
  - what
- id: legacy-magic
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value asked is the legacy isValidSignature(bytes,bytes) one
  for:
  - what
- id: no-final
  bytecode: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the singleton
  for:
  - notes
- id: approved
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/GnosisSafe.sol
  lines:
  - 333
  - 337
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by a direct call, with no signature
  for:
  - action
  - justification
- id: approve-o1
  call: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x398cc2b77c2abdeb9a2eda9ef6848f5b1521ac0b'
  is: ''
  says: the owner can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: a non-owner cannot approve
  for:
  - notes
- id: swap
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: ) public authorized {
  says: swapOwner is callable only by the Safe itself
  for:
  - action
  - evidence-2
  - justification
- id: selfauth
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0xe79e261d44fbbc975f1b08ea633495fecbc42b43'
  file: contracts/base/OwnerManager.sol
  lines:
  - 106
  - 108
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - evidence-2
- id: threshold
  call: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  fn: getThreshold()(uint256)
  is: '1'
  says: one owner approval is needed
  for:
  - evidence-2
  - what
- id: owners
  call: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  fn: getOwners()(address[])
  is:
  - '0x398cc2b77c2abdeb9a2eda9ef6848f5b1521ac0b'
  says: the Safe has one owner
  for:
  - what
- id: o1
  code: '0x398cc2b77c2abdeb9a2eda9ef6848f5b1521ac0b'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: o1-nonce
  nonce: '0x398cc2b77c2abdeb9a2eda9ef6848f5b1521ac0b'
  is: 25
  says: the owner has sent 25 transactions, so the key is live
  for:
  - notes
- id: nomodule
  storage: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  slot: '0xcc69885fda6bcc1a4ace058b4a62bf5e179ea78fd58a1ccd71c22cc9b688792f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the module list starts and ends at the sentinel: no module is enabled'
  for:
  - notes
- id: safe-nonce
  call: '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  fn: nonce()(uint256)
  is: '6'
  says: the Safe has run six transactions
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4cf8b8115d30b4f6b77965ccd2f1544d131e0ab3'
  is: '0'
  says: the Safe holds no ETH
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
- who: r-4cf8b811, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe 1.3.0 proxy (Sourcify-verified singleton, solc 0.8.7 build), one owner, threshold 1: if the
    owner''s account takes real code its ECDSA signature stops counting, but it can still execute directly (execTransaction
    with v=1 approval from the owner). Moved from rotate-signer-before-migrating to signed-shortcut-lost (PQ-19)
    per the Safe-owner rule; INFORMATIONAL, confirmed. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures uses ecrecover (GnosisSafe.sol:299) beside the v=1 direct/approveHash path (291, 333-337) and legacy 1271 (285); single owner, threshold 1, swapOwner self-authorized: all on node"
  claims: "2d37df7a1033b4bec98b6bd22e5e65de7a17c42a17ae955d22ed1c835e27385e"
related: []
---

## What happens

This Safe, which has run six transactions and holds no ETH, acts when its one owner approves: by ECDSA signature, on-chain approval or legacy isValidSignature(bytes,bytes). If the owner's account takes real code, its ECDSA signature no longer counts; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xe79e261d44fbbc975f1b08ea633495fecbc42b43#code) counts ECDSA signatures of stored owners; it also takes on-chain approvals and legacy ERC-1271.
- [swapOwner](https://etherscan.io/address/0xe79e261d44fbbc975f1b08ea633495fecbc42b43#code) replaces an owner through a transaction the Safe itself runs, which its one owner can approve.

## Reviewer notes

### Mechanism

The 124-byte GnosisSafeProxy delegates every call to the address in storage slot 0 (GnosisSafeProxy.sol line 36), which holds 0xe79e261d...2b43, a verified GnosisSafe 1.3.0 build (solc 0.8.7, VERSION 1.3.0). execTransaction calls checkNSignatures (GnosisSafe.sol 240-304), which reads threshold-many (1) 65-byte entries: v=0 asks the owner named in r through legacy isValidSignature(bytes,bytes), magic 0x20c13b0b (line 285; the final ERC-1271 selector 0x1626ba7e is not in the singleton); v=1 accepts the owner named in r if it sends the transaction or called approveHash (291, 333-337); v>30 and the default go to ecrecover (295, 299). Each address must be a stored owner (301). Under EIP-8151 ecrecover returns nothing for an owner with real code, so its off-chain ECDSA signature fails with GS026; a 7702 delegation still recovers. The owner keeps sending execTransaction itself and approveHash. swapOwner (OwnerManager.sol 94-108) is authorized, a call from the Safe itself (SelfAuthorized.sol line 8), which the single owner can approve. At the block: one owner 0x398c...ac0b with no code, threshold 1, Safe nonce 6, no module enabled, no ETH held.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code is not refused, since it still approves on-chain (approveHash or sending the transaction), so the code shows a lost signed shortcut, not a key that must be rotated first.
- Ruled out: an automatic ERC-1271 fallback for an owner with code: the ecrecover branches (lines 295, 299) check no code size; the owner must send a v=0 or v=1 entry instead.
- Ruled out: a module path that skips signatures: the modules list from the sentinel points back to the sentinel at the block (no module); a non-owner cannot approve a hash (GS030).
- Ruled out: an already-affected owner: the one owner has empty code at the block.
- Ruled out: the owner's quantum exposure (a forgeable owner key) is a separate wallet-owner-keys issue, not judged here.
- Ruled out: whose money: the Safe holds no ETH or priced tokens at the block, and nothing read shows whose its assets would be; whose is left empty.
- Ruled out: copies: the row names 10 addresses running this proxy code; each has its own owners and state and is judged on its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
