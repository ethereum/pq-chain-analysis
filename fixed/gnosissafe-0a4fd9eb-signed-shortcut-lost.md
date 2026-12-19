---
id: gnosissafe-0a4fd9eb-signed-shortcut-lost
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
  address: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  name: GnosisSafe
  code: verified
  code_url: https://etherscan.io/address/0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a#code
  proxy_of: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  copies: 965
  family: 132235e39b2554a55aa75d85533b26a4
value:
  usd: 70879
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain instead, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000b6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  says: slot 0 of the proxy holds the Safe 1.0.0 singleton
  for:
  - proxy_of
- id: delegate
  source: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  file: Proxy.sol
  lines:
  - 28
  - 30
  has: let success := delegatecall(gas, masterCopy, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the address in slot 0
  for:
  - proxy_of
- id: version
  call: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  fn: VERSION()(string)
  is: 1.0.0
  says: the code that runs here answers Safe version 1.0.0
  for:
  - name
- id: gs-name
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  file: GnosisSafe.sol
  line: 542
  has: contract GnosisSafe is MasterCopy
  says: the singleton's verified contract is GnosisSafe
  for:
  - name
- id: ecdsa
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  file: GnosisSafe.sol
  line: 727
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an entry with any other v recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  file: GnosisSafe.sol
  line: 729
  has: owners[currentOwner] != address(0)
  says: each signer must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  file: GnosisSafe.sol
  line: 714
  has: isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a v=0 entry asks the owner contract through isValidSignature
  for:
  - evidence-1
  - what
- id: legacy-bytes
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  file: GnosisSafe.sol
  line: 524
  has: bytes4 constant internal EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value asked is the legacy isValidSignature(bytes,bytes) one
  for:
  - what
- id: no-final
  bytecode: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the singleton
  for:
  - notes
- id: approved
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  file: GnosisSafe.sol
  line: 720
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "Hash has not been approved");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  file: GnosisSafe.sol
  lines:
  - 763
  - 768
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by a direct call, with no signature
  for:
  - action
  - justification
- id: approve-o1
  call: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xeefc64d684a2de1566b9a3368150cc882aa0b683'
  is: ''
  says: owner 0xeefc...b683 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o2
  call: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x1fb0a7f180c46aacf90f4c4ea6cf763e17833f3a'
  is: ''
  says: owner 0x1fb0...3f3a can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only owners can approve a hash
  says: a non-owner cannot approve
  for:
  - notes
- id: swap
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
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
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  file: GnosisSafe.sol
  line: 102
  has: require(msg.sender == address(this), "Method can only be called from this contract");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a'
  file: GnosisSafe.sol
  lines:
  - 302
  - 304
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - evidence-2
- id: threshold
  call: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner approvals are needed
  for:
  - evidence-2
  - what
- id: owners
  call: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  fn: getOwners()(address[])
  is:
  - '0xeefc64d684a2de1566b9a3368150cc882aa0b683'
  - '0x1fb0a7f180c46aacf90f4c4ea6cf763e17833f3a'
  says: the Safe has two owners
  for:
  - what
- id: o1
  code: '0xeefc64d684a2de1566b9a3368150cc882aa0b683'
  is: empty
  says: owner 0xeefc...b683 has no code
  for:
  - notes
- id: o2
  code: '0x1fb0a7f180c46aacf90f4c4ea6cf763e17833f3a'
  is: empty
  says: owner 0x1fb0...3f3a has no code
  for:
  - notes
- id: nomodule
  call: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  fn: getModules()(address[])
  is: []
  says: no module is enabled, so no path skips owner approvals
  for:
  - notes
- id: safe-nonce
  call: '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  fn: nonce()(uint256)
  is: '3'
  says: the Safe has run three transactions
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a4fd9ebe5d8ebf63b1ab77a3296e2d79884b48e'
  is: '39277992810000000000'
  says: the Safe holds 39.28 ETH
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
- who: r-0a4fd9eb, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe 1.0.0 proxy (slot 0 -> singleton 0xb602...a35a, VERSION 1.0.0; proxy_of and name GnosisSafe
    stated with checks, the tool read proxy_of empty), 2-of-2 with two EOA owners, no module, 39.28 ETH. Moved from
    rotate-signer-before-migrating (PQ-17) to signed-shortcut-lost (PQ-19), INFORMATIONAL, per the Safe-owner rule:
    checkSignatures counts ECDSA signatures of stored owners but also on-chain approval (approveHash or sending
    the transaction, line 720) and legacy isValidSignature(bytes,bytes) (magic 0x20c13b0b; 0x1626ba7e absent), so
    an owner whose account takes real code loses only its off-chain ECDSA signature and still approves on chain;
    approveHash from either owner succeeds at the block. Action: swapOwner (needs both owners) or approve on chain
    before an owner moves to real code. whose left not established (nothing read shows whose the ETH is). Refuter
    agreed with no objection; reader read the sheet, no correction.'
related: []
---

## What happens

This Safe, which has run three transactions, acts when both owners approve: by ECDSA signature, on-chain approval or legacy isValidSignature(bytes,bytes). An owner whose account takes real code no longer counts by ECDSA signature; an EIP-7702 delegation keeps working.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a#code) counts ECDSA signatures of stored owners only; it also takes on-chain approvals and legacy ERC-1271.
- [swapOwner](https://etherscan.io/address/0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a#code) replaces an owner through a transaction the Safe itself runs, which needs both of its owners.

## Reviewer notes

### Mechanism

The 110-byte proxy delegates every call to the address in its storage slot 0 (Proxy.sol line 28), which holds the Safe 1.0.0 singleton 0xb6029ea3...a35a (VERSION 1.0.0), so that code runs here with this proxy's state. execTransaction (GnosisSafe.sol 607-643) hashes the transaction with the nonce and calls checkSignatures (672-732), which reads threshold-many (2) 65-byte entries: v=0 asks the owner named in r through the legacy isValidSignature(bytes,bytes), magic 0x20c13b0b (line 714; the final ERC-1271 selector 0x1626ba7e is not in the singleton); v=1 accepts the owner named in r if it sends the transaction or called approveHash (720, 763-768); any other v goes to ecrecover(dataHash, v, r, s) (727). Each address must be a stored owner in ascending order (729). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so that owner's off-chain ECDSA signature fails with 'Invalid owner provided'; a 7702 delegation still recovers. The owner keeps approveHash and sending execTransaction itself, and the legacy isValidSignature if its code answers it. swapOwner (291-309) is authorized, a call from the Safe itself, so replacing an owner needs both owners. At the block: owners 0xeefc...b683 and 0x1fb0...3f3a, both without code; threshold 2; Safe nonce 3; no module enabled; 39.28 ETH held.

### Checks

- Header facts: this address alone, at block 26,438,999; 965 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code is not refused, since it still approves on-chain (approveHash or sending the transaction), so the code shows a lost signed shortcut, not a key that must be rotated first.
- Ruled out: an automatic ERC-1271 fallback for owners with code: the ecrecover branch (line 727) checks no code size; the owner must send a different entry type (v=0 or v=1).
- Ruled out: a module path that skips signatures: getModules returns an empty list at the block.
- Ruled out: already-affected owners: both owners have empty code at the block.
- Ruled out: the family replay 0x993bcd17...dd90: it calls another Safe (0x9d94ef33...53d5) of the same singleton, signed by an address that is not an owner here; not cited.
- Ruled out: the owners' quantum exposure (forgeable owner keys) is a separate wallet-owner-keys issue, not judged here.
- Ruled out: whose money: nothing read shows whether the 39.28 ETH is a team's or a person's; whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
