---
id: gnosissafeproxy-b6c4b2d4-signed-shortcut-lost
format: 2
title: Safe owners' ECDSA signatures stop counting once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still approve on-chain, and the owners
  can swap it out.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  name: GnosisSafeProxy
  code: verified
  code_url: https://etherscan.io/address/0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d#code
  proxy_of: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  copies: 1
value:
  usd: 332
  basis: held
activity: {}
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain instead, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: singleton
  storage: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000001195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  says: slot 0 of the proxy holds the Safe 1.3.0 singleton 0x1195b165
  for:
  - proxy_of
  - what
- id: delegate
  source: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  file: GnosisSafeProxy.sol
  line: 36
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the address in slot 0
  for:
  - proxy_of
- id: version
  call: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  fn: VERSION()(string)
  is: 1.3.0
  says: the code that runs here answers Safe version 1.3.0
  for:
  - what
- id: owners
  call: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  fn: getOwners()(address[])
  is:
  - '0x94e79b7108381ec545b8c0c00b5c947fff56438b'
  - '0xb01563280c074e705ee36d7321f567428ae49e99'
  - '0x65aab18b437e58c2baf065b35f69fddd4161b931'
  says: the Safe has three owners at the block
  for:
  - what
- id: threshold
  call: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owners must approve a transaction
  for:
  - what
- id: nonce
  call: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  fn: nonce()(uint256)
  is: '15'
  says: the Safe has executed 15 transactions
  for:
  - notes
- id: modules
  call: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '10'
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled
  for:
  - notes
- id: guard
  storage: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no transaction guard is set
  for:
  - notes
- id: o1
  code: '0x94e79b7108381ec545b8c0c00b5c947fff56438b'
  is: empty
  says: owner 0x94e7...438b has no code at the block
  for:
  - notes
- id: o2
  code: '0xb01563280c074e705ee36d7321f567428ae49e99'
  is: empty
  says: owner 0xb015...9e99 has no code at the block
  for:
  - notes
- id: o3
  code: '0x65aab18b437e58c2baf065b35f69fddd4161b931'
  is: empty
  says: owner 0x65aa...b931 has no code at the block
  for:
  - notes
- id: ecdsa
  source: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  file: Walliro.sol
  line: 297
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an entry with an ordinary v recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  file: Walliro.sol
  line: 299
  has: owners[currentOwner] != address(0)
  says: each signer must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  file: Walliro.sol
  line: 283
  has: isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a v=0 entry asks the owner contract through isValidSignature
  for:
  - notes
- id: legacy-bytes
  source: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  file: ISignatureValidator.sol
  line: 6
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value asked is the legacy isValidSignature(bytes,bytes) one
  for:
  - notes
- id: no-final
  bytecode: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the singleton
  for:
  - notes
- id: approved
  source: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  file: Walliro.sol
  line: 289
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  file: Walliro.sol
  lines:
  - 331
  - 335
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by a direct call, with no signature
  for:
  - action
  - justification
- id: approve-o1
  call: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x94e79b7108381ec545b8c0c00b5c947fff56438b'
  is: ''
  says: owner 0x94e7...438b can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o2
  call: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xb01563280c074e705ee36d7321f567428ae49e99'
  is: ''
  says: owner 0xb015...9e99 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o3
  call: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x65aab18b437e58c2baf065b35f69fddd4161b931'
  is: ''
  says: owner 0x65aa...b931 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: a non-owner cannot approve
  for:
  - notes
- id: swap
  source: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  file: OwnerManager.sol
  lines:
  - 92
  - 96
  has: authorized
  says: swapOwner is callable only by the Safe itself
  for:
  - action
  - evidence-2
  - justification
- id: selfauth
  source: '0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d'
  file: SelfAuthorized.sol
  line: 7
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - action
  - evidence-2
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6c4b2d4ab4e810a4ef062237e864471768d85c8'
  is: '31864871497726446'
  says: the Safe holds about 0.032 ETH at the block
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
- who: r-b6c4b2d4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe 1.3.0 wallet in use: an owner that takes real code keeps approveHash and direct execution,
    and the owners can swap it: moved to signed-shortcut-lost, INFORMATIONAL under PQ-19 (was LOW). Refuter agreed;
    no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 25 checks pass at block 26438999: ecrecover at Walliro.sol:297, v=1 approval at line 289, approveHash at 331-335 and the self-authorized swapOwner support the card"
  claims: "6be4bf822e910b678d698040d3bf87f5b25aaa10037dd6c3c7aa23f7176eb29f"
related: []
---

## What happens

This Safe 1.3.0 wallet has three owners and needs two of them to approve a transaction. Owners approve by ECDSA signature, by sending the transaction or by an on-chain approval. An owner whose account takes real code no longer counts by ECDSA; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d#code) recovers owner signatures with ecrecover; it also takes on-chain approvals and the sender's own approval.
- [swapOwner](https://etherscan.io/address/0x1195b1658eb9e5a6c65c2def0abb5747f54ca33d#code) replaces an owner through a transaction the Safe itself executes.

## Reviewer notes

### Mechanism

The address is a GnosisSafeProxy whose slot 0 holds the singleton 0x1195b165 (Walliro/WalliroL2, Safe 1.3.0 code); the proxy delegates every call to it (GnosisSafeProxy.sol line 36). Owners at the block: three EOAs, threshold 2; Safe nonce 15, so the wallet has executed transactions. checkNSignatures (Walliro.sol 238-302) reads 65-byte entries: v=0 asks the owner contract through the legacy isValidSignature(bytes,bytes) (line 283, magic 0x20c13b0b; the final ERC-1271 selector 0x1626ba7e is absent from the singleton's code), v=1 counts an owner that is msg.sender or approved the hash with approveHash (289, 331-335), v>30 and default recover with ecrecover (293, 297); each recovered address must be a stored owner in ascending order (299). Under EIP-8151 an owner whose account has real code stops recovering, so its off-chain ECDSA signature stops counting; it keeps approveHash and sending the transaction itself, and its code counts through v=0 only if it answers the legacy isValidSignature(bytes,bytes). swapOwner (OwnerManager.sol 92-96) is authorized, i.e. callable only by the Safe itself (SelfAuthorized.sol 7), through an executed Safe transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner already holding real code: all three owners have empty code at the block (code checks o1-o3).
- Ruled out: a module or guard that acts without owner signatures: getModulesPaginated returns no modules and the guard slot is zero at the block.
- Ruled out: unused address: the Safe nonce is 15 and it holds about 0.032 ETH at the block.
- Ruled out: a rated issue that breaks with nobody migrating: checkNSignatures calls ecrecover with all gas forwarded (Solidity built-in), no fixed gas amount; no replays exist for this row added in review.
- Ruled out: the row's old root issue (rotate a stored signer): a Safe owner keeps on-chain approval when its account takes real code, so the Safe does not refuse it; this is a lost signed shortcut, not a lost signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
