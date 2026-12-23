---
id: gnosissafe-72ee53e8-signed-shortcut-lost
format: 2
title: Safe owners' ECDSA signatures stop counting once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: An owner with real code loses only its ECDSA signature; it can still approve on-chain, and the owners
  can swap it out.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  name: GnosisSafe
  code: verified
  code_url: https://etherscan.io/address/0xac6072986e985aabe7804695ec2d8970cf7541a2#code
  proxy_of: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  copies: 6
  family: 411dbb44b3a9282e7bc6b2abf63ea683
value:
  usd: 24
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain instead, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000ac6072986e985aabe7804695ec2d8970cf7541a2'
  says: slot 0 of the proxy holds the Safe 0.0.2 singleton
  for:
  - proxy_of
- id: delegate
  source: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  file: PayingProxy.sol
  line: 54
  has: let success := delegatecall(gas, masterCopy, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the address in slot 0
  for:
  - proxy_of
- id: version
  call: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  fn: VERSION()(string)
  is: 0.0.2
  says: the code that runs here answers Safe version 0.0.2
  for:
  - name
- id: gs-name
  source: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  file: GnosisSafe.sol
  line: 477
  has: contract GnosisSafe is MasterCopy
  says: the singleton's verified contract is GnosisSafe
  for:
  - name
- id: ecdsa
  source: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  file: GnosisSafe.sol
  line: 640
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an entry with any other v recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  file: GnosisSafe.sol
  line: 642
  has: if (currentOwner <= lastOwner || owners[currentOwner] == 0) {
  says: each signer must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  file: GnosisSafe.sol
  line: 623
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)
  says: a v=0 entry asks the owner contract through isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: legacy-sel
  bytecode: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  has: '0x20c13b0b'
  says: the singleton calls the legacy isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: no-final
  bytecode: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the singleton
  for:
  - notes
- id: approved
  source: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  file: GnosisSafe.sol
  line: 631
  has: if (msg.sender != currentOwner && approvedHashes[currentOwner][dataHash] == 0) {
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  file: GnosisSafe.sol
  lines:
  - 679
  - 684
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by a direct call, with no signature
  for:
  - action
  - justification
- id: approve-o1
  call: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xd0f550f78946fb03c3c653a7e2ed53295cb1473d'
  is: ''
  says: owner 0xd0f5...473d can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o4
  call: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x8a3bbc9fa50f7d6ce19f8cfe1b933977b68de96e'
  is: ''
  says: owner 0x8a3b...e96e can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only owners can approve a hash
  says: a non-owner cannot approve
  for:
  - notes
- id: swap
  source: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  file: GnosisSafe.sol
  lines:
  - 291
  - 293
  has: authorized
  says: swapOwner is callable only by the Safe itself
  for:
  - action
  - evidence-2
  - justification
- id: selfauth
  source: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  file: GnosisSafe.sol
  line: 102
  has: require(msg.sender == address(this), "Method can only be called from this contract");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0xac6072986e985aabe7804695ec2d8970cf7541a2'
  file: GnosisSafe.sol
  lines:
  - 302
  - 304
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - evidence-2
- id: threshold
  call: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner approvals are needed
  for:
  - evidence-2
  - what
- id: owners
  call: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  fn: getOwners()(address[])
  is:
  - '0xd0f550f78946fb03c3c653a7e2ed53295cb1473d'
  - '0xd26bfb757059148c26be321eb65da65c1735f182'
  - '0x3114336acd33246a532a1c29313956ec937186d1'
  - '0x8a3bbc9fa50f7d6ce19f8cfe1b933977b68de96e'
  says: the Safe has four owners
  for:
  - what
- id: o1
  code: '0xd0f550f78946fb03c3c653a7e2ed53295cb1473d'
  is: empty
  says: owner 0xd0f5...473d has no code
  for:
  - notes
- id: o2
  code: '0xd26bfb757059148c26be321eb65da65c1735f182'
  is: empty
  says: owner 0xd26b...f182 has no code
  for:
  - notes
- id: o3
  code: '0x3114336acd33246a532a1c29313956ec937186d1'
  is: empty
  says: owner 0x3114...86d1 has no code
  for:
  - notes
- id: o4
  code: '0x8a3bbc9fa50f7d6ce19f8cfe1b933977b68de96e'
  is: empty
  says: owner 0x8a3b...e96e has no code
  for:
  - notes
- id: n1
  nonce: '0xd0f550f78946fb03c3c653a7e2ed53295cb1473d'
  is: 0
  says: owner 0xd0f5...473d has a nonce of 0
  for:
  - notes
- id: n2
  nonce: '0xd26bfb757059148c26be321eb65da65c1735f182'
  is: 0
  says: owner 0xd26b...f182 has a nonce of 0
  for:
  - notes
- id: n3
  nonce: '0x3114336acd33246a532a1c29313956ec937186d1'
  is: 0
  says: owner 0x3114...86d1 has a nonce of 0
  for:
  - notes
- id: n4
  nonce: '0x8a3bbc9fa50f7d6ce19f8cfe1b933977b68de96e'
  is: 0
  says: owner 0x8a3b...e96e has a nonce of 0
  for:
  - notes
- id: nomodule
  call: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  fn: getModules()(address[])
  is: []
  says: no module is enabled, so no path skips owner approvals
  for:
  - notes
- id: domain
  call: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  fn: domainSeparator()(bytes32)
  is: '0x65b1d46f12073b8d0b68651ff509888705697f8ac1cd9e9f58025016fd91fabc'
  says: the Safe was set up, so execTransaction is open
  for:
  - notes
- id: safe-nonce
  call: '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  fn: nonce()(uint256)
  is: '48'
  says: the Safe has run 48 transactions
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x72ee53e890f6a0065dc6c35382f6528a474d8515'
  is: '13358063703334294'
  says: the Safe holds about 0.0134 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-72ee53e8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe 0.0.2 PayingProxy: an owner with real code loses only its ECDSA signature, approveHash and
    the legacy isValidSignature stay; moved to signed-shortcut-lost, PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The PayingProxy runs Safe 0.0.2 (proxy_of backed by slot0 and delegate). checkSignatures takes ECDSA, approveHash/sender approval, or legacy isValidSignature, so an owner with code keeps a direct path. PQ-19 INFORMATIONAL; the open whose question keeps it a candidate."
  claims: "7a2a872e45989344bf012a7784b4236d671b2801512a451195619425dba8b61b"
related: []
---

## What happens

This Safe, which has run 48 transactions, acts when two of its four owners approve: by ECDSA signature, on-chain approval or legacy isValidSignature(bytes,bytes). An owner whose account takes real code no longer counts by ECDSA signature; an EIP-7702 delegation keeps working.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xac6072986e985aabe7804695ec2d8970cf7541a2#code) counts ECDSA signatures of stored owners; it also takes on-chain approvals and legacy ERC-1271.
- [swapOwner](https://etherscan.io/address/0xac6072986e985aabe7804695ec2d8970cf7541a2#code) replaces an owner through a transaction the Safe itself runs, which needs two of its owners.

## Reviewer notes

### Mechanism

The PayingProxy delegates every call to the address in its storage slot 0 (PayingProxy.sol line 54), which holds the Safe 0.0.2 singleton 0xac607298...41a2 (VERSION 0.0.2). execTransaction calls checkSignatures (GnosisSafe.sol 596-650), which reads threshold-many (2) entries: v=0 asks the owner named in r through the legacy isValidSignature(bytes,bytes) (line 623, bool result); v=1 accepts the owner named in r if it sends the transaction or called approveHash (631, 679-684); any other v goes to ecrecover (640). Each address must be a stored owner in ascending order (642). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so its off-chain ECDSA signature fails; a 7702 delegation still recovers. That owner keeps approveHash and sending execTransaction itself. swapOwner (291-306) is authorized, a call from the Safe itself (line 102), so replacing an owner needs two owners. At the block: four owners, all without code and each with a nonce of 0; threshold 2; Safe nonce 48; no module enabled; about 0.0134 ETH held.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code is not refused, since it still approves on-chain (approveHash or sending the transaction, lines 631 and 679-684), so the code shows a lost signed shortcut, not a key that must be rotated first.
- Ruled out: an automatic ERC-1271 fallback for owners with code: the ecrecover branch (line 640) checks no code size; the owner must send a v=0 or v=1 entry instead. The legacy selector 0x20c13b0b is in the singleton and the final ERC-1271 selector 0x1626ba7e is not.
- Ruled out: a module path that skips owner approvals: getModules returns an empty list at the block.
- Ruled out: owners already affected: all four owners have empty code at the block.
- Ruled out: a dormant path: domainSeparator is set and the threshold is 2 at the block, so execTransaction is open; no transaction called this address in the 90 days to the block (study data).
- Ruled out: a rated effect with nobody migrating: the study lists no replay for this code and no constant gas amount for its recovery.
- Ruled out: the owners' quantum exposure (forgeable owner keys) is a separate wallet-owner-keys issue, not judged here; copies of this code at other addresses are not described here.

### Questions

- Whose money does this Safe hold (about 0.0134 ETH): the owners' own, or a team's? Nothing read at the block shows it, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
