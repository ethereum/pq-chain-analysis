---
id: proxy-d91e14b8-signed-shortcut-lost
format: 2
title: Safe 0.1.0 owners lose ECDSA signing once their accounts take real code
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
  address: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x8942595a2dc5181df0465af0d7be08c8f23c93af#code
  proxy_of: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  copies: 512
  family: 59287f6753f4e22ed944d99bababc01c
  upgradeable: 'yes'
value:
  usd: 18674
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain instead, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  slot: '0x0'
  is: '0x0000000000000000000000008942595a2dc5181df0465af0d7be08c8f23c93af'
  says: slot 0 of the proxy holds the Gnosis Safe 0.1.0 master copy
  for:
  - proxy_of
- id: delegate
  source: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  file: Proxy.sol
  lines:
  - 24
  - 26
  has: let success := delegatecall(gas, masterCopy, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the address in slot 0
  for:
  - proxy_of
- id: version
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: VERSION()(string)
  is: 0.1.0
  says: the code that runs here answers Safe version 0.1.0
  for:
  - proxy_of
- id: upgrade
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  lines:
  - 384
  - 386
  has: authorized
  says: changeMasterCopy replaces the code the proxy runs, by a Safe transaction
  for:
  - upgradeable
- id: selfauth
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  line: 102
  has: require(msg.sender == address(this), "Method can only be called from this contract");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: exec
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  line: 614
  has: require(checkSignatures(keccak256(txHashData), txHashData, signatures, true), "Invalid signatures provided");
  says: execTransaction runs only with enough owner approvals
  for:
  - what
- id: ecdsa
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  line: 702
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an entry with any v other than 0 or 1 recovers the owner with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  line: 704
  has: if (currentOwner <= lastOwner || owners[currentOwner] == address(0)) {
  says: each address must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: contractsig
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  line: 685
  has: if (!ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)) {
  says: a v=0 entry asks the owner contract named in r, without any recovery
  for:
  - evidence-1
  - what
- id: legacy-iface
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  lines:
  - 530
  - 534
  has: returns (bool isValid) {}
  says: the interface asked is isValidSignature(bytes,bytes) returning a bool
  for:
  - evidence-1
- id: no-final
  bytecode: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  has: 1626ba7e
  absent: true
  says: the final ERC-1271 selector is absent from the master copy
  for:
  - notes
- id: approved
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  line: 693
  has: if (msg.sender != currentOwner && approvedHashes[currentOwner][dataHash] == 0) {
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  lines:
  - 744
  - 745
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
- id: approve-o1
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xe3c0f7db1643b1fc69e5555c307b172922b56719'
  is: ''
  says: owner 0xe3c0f7db… can approve a hash by a direct call at the block
  for:
  - action
  - evidence-2
- id: approve-o2
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x9709ea50776aec1f5573c4c453e52fc5800c6f4c'
  is: ''
  says: owner 0x9709ea50… can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o3
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x2e39edd055956913f4fbe6a328106b6b83f97ddb'
  is: ''
  says: owner 0x2e39edd0… can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Only owners can approve a hash
  says: a non-owner cannot approve
  for:
  - notes
- id: swap
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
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
- id: swapwrite
  source: '0x8942595a2dc5181df0465af0d7be08c8f23c93af'
  file: GnosisSafe.sol
  lines:
  - 302
  - 304
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - action
  - evidence-2
- id: owners
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: getOwners()(address[])
  is:
  - '0xe3c0f7db1643b1fc69e5555c307b172922b56719'
  - '0x9709ea50776aec1f5573c4c453e52fc5800c6f4c'
  - '0x2e39edd055956913f4fbe6a328106b6b83f97ddb'
  says: the Safe has three owners
  for:
  - evidence-3
  - what
- id: threshold
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner approvals are needed
  for:
  - evidence-3
  - what
- id: o1
  code: '0xe3c0f7db1643b1fc69e5555c307b172922b56719'
  is: empty
  says: owner 0xe3c0f7db… has no code
  for:
  - evidence-3
- id: o2
  code: '0x9709ea50776aec1f5573c4c453e52fc5800c6f4c'
  is: empty
  says: owner 0x9709ea50… has no code
  for:
  - evidence-3
- id: o3
  code: '0x2e39edd055956913f4fbe6a328106b6b83f97ddb'
  is: empty
  says: owner 0x2e39edd0… has no code
  for:
  - evidence-3
- id: o1-nonce
  nonce: '0xe3c0f7db1643b1fc69e5555c307b172922b56719'
  is: 286
  says: owner 0xe3c0f7db… has nonce 286
  for:
  - notes
- id: o2-nonce
  nonce: '0x9709ea50776aec1f5573c4c453e52fc5800c6f4c'
  is: 284
  says: owner 0x9709ea50… has nonce 284
  for:
  - notes
- id: o3-nonce
  nonce: '0x2e39edd055956913f4fbe6a328106b6b83f97ddb'
  is: 293
  says: owner 0x2e39edd0… has nonce 293
  for:
  - notes
- id: modules
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: getModules()(address[])
  is:
  - '0x6a123310cb39ba56e242298fec5ab790f07b3ac1'
  says: one module is enabled
  for:
  - evidence-3
- id: mod-name
  call: '0x6a123310cb39ba56e242298fec5ab790f07b3ac1'
  fn: NAME()(string)
  is: DutchX Seller Module
  says: the module is a DutchX Seller Module
  for:
  - evidence-3
- id: mod-impl
  storage: '0x6a123310cb39ba56e242298fec5ab790f07b3ac1'
  slot: '0x0'
  is: '0x000000000000000000000000e3ebeb3a6a535131f2861f866d98d555580aa84d'
  says: the module proxy runs code 0xe3ebeb3a…
  for:
  - notes
- id: mod-operator
  source: '0xe3ebeb3a6a535131f2861f866d98d555580aa84d'
  file: .sol
  line: 1066
  has: require(isOperator[msg.sender], "Method can only be called by an operator");
  says: only the module's operators can call executeWhitelisted
  for:
  - evidence-3
- id: mod-dest
  source: '0xe3ebeb3a6a535131f2861f866d98d555580aa84d'
  file: .sol
  line: 1069
  has: require(to == dutchXAddress || isWhitelistedToken[to], "Destination address is not allowed");
  says: the module calls only DutchX or whitelisted tokens, so it cannot call the Safe's owner functions
  for:
  - evidence-3
- id: mod-ops
  call: '0x6a123310cb39ba56e242298fec5ab790f07b3ac1'
  fn: getWhitelistedOperators()(address[])
  is:
  - '0x49b75c67b412293d8f39cb1fc8d7b8a0c0d27f8c'
  says: the module has one operator
  for:
  - notes
- id: mod-dx
  call: '0x6a123310cb39ba56e242298fec5ab790f07b3ac1'
  fn: dutchXAddress()(address)
  is: '0xb9812e2fa995ec53b5b6df34d21f9304762c5497'
  says: the module's DutchX address
  for:
  - notes
- id: nonce
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: nonce()(uint256)
  is: '5'
  says: the Safe has run five transactions
  for:
  - what
- id: nonce-before
  call: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  fn: nonce()(uint256)
  at: 13378888
  is: '4'
  says: the fifth Safe transaction ran at block 13,378,889
  for:
  - what
- id: last-tx
  tx: '0xb2387ff6fd86d1583a2fb083367d0338a23ce2f665493b12eb2d79c4492100a3'
  to: '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  ok: true
  says: the Safe's last transaction, at block 13,378,889 on 2021-10-08, succeeded
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe'
  is: '10348034219000000000'
  says: the Safe holds 10.35 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d91e14b8, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Gnosis Safe 0.1.0 proxy family (singleton 0x8942...93af; 512 addresses, this the richest: 10.35
    ETH). Moved rotate-signer (LOW) -> signed-shortcut-lost, INFORMATIONAL PQ-19, liveness: an owner with real code
    loses only its ECDSA confirmation and keeps approveHash / sending (v=1) and the legacy isValidSignature (v=0).
    Three owners without code, threshold 2. The DutchX seller module cannot change owners. Consistent with gnosissafe-0a4fd9eb.
    Refuter agreed with no objection.'
related: []
---

## What happens

This Safe holds 10.35 ETH; two of its three owners approve a transaction by ECDSA signature, on-chain approval or an owner contract's isValidSignature. The last ran on 2021-10-08. An owner whose account takes real code no longer counts by ECDSA signature; an EIP-7702 delegation keeps working.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x8942595a2dc5181df0465af0d7be08c8f23c93af#code) recovers owner signatures with ecrecover; it also takes on-chain approvals and asks owner contracts via isValidSignature(bytes,bytes).
- [approveHash](https://etherscan.io/address/0x8942595a2dc5181df0465af0d7be08c8f23c93af#code) lets an owner approve by its own call; swapOwner replaces an owner by a Safe transaction.
- [The Safe](https://etherscan.io/address/0xd91e14b8124bcb8986d35048b41ebb7172d4f4fe#readContract) has three owners without code and needs two; its one module, a DutchX Seller Module, cannot change owners.

## Reviewer notes

### Mechanism

The 363-byte Proxy delegates every call to the address in storage slot 0 (Proxy.sol lines 24-26), the Gnosis Safe 0.1.0 master copy 0x8942595a2dc5181df0465af0d7be08c8f23c93af (VERSION 0.1.0). execTransaction (GnosisSafe.sol 593-628) requires checkSignatures (658-710), which reads threshold-many (2) 65-byte entries: v=0 names an owner contract in r and asks it through isValidSignature(bytes,bytes), which must return true (line 685); v=1 names an owner in r that sends the transaction or approved the hash with approveHash (693, 741-746); any other v recovers with ecrecover (702). Each address must be a stored owner, in ascending order (704). Under EIP-8151 the ecrecover branch returns no owner once its account has real code; v=0 and v=1 recover nothing, so an owner whose new code answers isValidSignature(bytes,bytes) with true, or can call approveHash or execTransaction, keeps counting. swapOwner, addOwnerWithThreshold, removeOwner and changeMasterCopy are authorized (msg.sender must be the Safe), so they run only as Safe transactions with two approvals. At the block the three owners have no code, the threshold is 2, the Safe nonce is 5 (the fifth transaction ran at block 13,378,889, 2021-10-08) and it holds 10.35 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 512 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code is not refused, since it still approves on-chain (approveHash or sending the transaction), so the code shows a lost signed shortcut, not a key that must be rotated first.
- Ruled out: an automatic ERC-1271 fallback for owners with code: the ecrecover branch (line 702) checks no code; the owner must send a different entry type (v=0 or v=1). The final ERC-1271 selector 0x1626ba7e is not in the master copy.
- Ruled out: a module path around the owners: the one enabled module 0x6a123310cb39ba56e242298fec5ab790f07b3ac1 (NAME DutchX Seller Module, code 0xe3ebeb3a6a535131f2861f866d98d555580aa84d) lets its operator 0x49b75c67b412293d8f39cb1fc8d7b8a0c0d27f8c call only DutchX 0xb9812e2fa995ec53b5b6df34d21f9304762c5497 or whitelisted tokens, with a fixed set of functions; it checks no owner signature and cannot change owners.
- Ruled out: an unused address: the Safe holds 10.35 ETH and its three owners are accounts without code with nonces 286, 284 and 293, so a Safe transaction can still run.
- Ruled out: copies: 512 addresses run this code; this card speaks of this address alone, the richest copy.
- Ruled out: the family replay 0x8c72d1e9ccf828e2072c4a241c13d940c752676edf984bf8c7f3fe63bf8cc1b7: it calls another copy of this code, not this Safe; not cited. It succeeds under EIP-8151 alone in the dossier.
- Ruled out: the owners' quantum exposure (forgeable owner keys) is a separate wallet-owner-keys issue, not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
