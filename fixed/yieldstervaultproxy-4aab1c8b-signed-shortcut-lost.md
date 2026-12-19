---
id: yieldstervaultproxy-4aab1c8b-signed-shortcut-lost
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
  address: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  name: YieldsterVaultProxy
  code: verified
  code_url: https://etherscan.io/address/0x665c287d43d75b8f01064043562d3b0aaed75b36#code
  proxy_of: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  copies: 2
  family: ee142ff27a3480c5b567eada4581293e
value:
  usd: 18
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Swap an owner out with swapOwner, or have it approve on-chain instead, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000665c287d43d75b8f01064043562d3b0aaed75b36'
  says: slot 0 of the proxy holds the Safe 1.4.1 singleton
  for:
  - proxy_of
- id: delegate
  source: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  file: YieldsterVaultProxy.sol
  lines:
  - 45
  - 47
  has: delegatecall(
  says: the proxy delegates every call to the address in slot 0
  for:
  - proxy_of
- id: version
  call: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  fn: VERSION()(string)
  is: 1.4.1
  says: the code that runs here answers Safe version 1.4.1
  for:
  - notes
- id: ecdsa
  source: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  file: node_modules/@safe-global/safe-contracts/contracts/Safe.sol
  line: 329
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: an entry with v other than 0, 1 or above 30 recovers the owner from an ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  file: node_modules/@safe-global/safe-contracts/contracts/Safe.sol
  line: 331
  has: owners[currentOwner] != address(0)
  says: each signer must be a stored owner, in ascending order
  for:
  - evidence-1
  - what
- id: erc1271
  source: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  file: node_modules/@safe-global/safe-contracts/contracts/Safe.sol
  line: 315
  has: ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE
  says: a v=0 entry asks the owner contract through isValidSignature
  for:
  - evidence-1
  - what
- id: legacy-bytes
  source: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  file: node_modules/@safe-global/safe-contracts/contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value asked is the legacy isValidSignature(bytes,bytes) one
  for:
  - what
- id: no-final
  bytecode: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the singleton
  for:
  - notes
- id: approved
  source: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  file: node_modules/@safe-global/safe-contracts/contracts/Safe.sol
  line: 321
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: a v=1 entry counts an owner that sends the transaction or approved the hash on-chain
  for:
  - evidence-1
  - justification
  - what
- id: approvehash
  source: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  file: node_modules/@safe-global/safe-contracts/contracts/Safe.sol
  lines:
  - 342
  - 345
  has: approvedHashes[msg.sender][hashToApprove] = 1;
  says: approveHash lets an owner approve a hash by a direct call, with no signature
  for:
  - action
  - evidence-3
  - justification
- id: approve-o1
  call: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x5854700ee6a8e5ce09fea44b8f15b3e87d6552ef'
  is: ''
  says: owner 0x5854...52ef can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o2
  call: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x7963ce57641f5ba268bd3a347870eca3a34c9146'
  is: ''
  says: owner 0x7963...9146 can approve a hash by a direct call at the block
  for:
  - action
- id: approve-o3
  call: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xafa18ad81ab33a93424e49f8c6f558b838e2fa8b'
  is: ''
  says: owner 0xafa1...fa8b can approve a hash by a direct call at the block
  for:
  - action
- id: approve-other
  call: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  fn: approveHash(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: GS030
  says: a non-owner cannot approve
  for:
  - notes
- id: swap
  source: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  file: node_modules/@safe-global/safe-contracts/contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner is callable only by the Safe itself
  for:
  - action
  - evidence-2
  - justification
- id: selfauth
  source: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  file: node_modules/@safe-global/safe-contracts/contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself, an executed Safe transaction
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0x665c287d43d75b8f01064043562d3b0aaed75b36'
  file: node_modules/@safe-global/safe-contracts/contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - evidence-2
- id: threshold
  call: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner approvals are needed
  for:
  - evidence-2
  - what
- id: owners
  call: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  fn: getOwners()(address[])
  is:
  - '0x5854700ee6a8e5ce09fea44b8f15b3e87d6552ef'
  - '0x7963ce57641f5ba268bd3a347870eca3a34c9146'
  - '0xafa18ad81ab33a93424e49f8c6f558b838e2fa8b'
  says: the Safe has three owners
  for:
  - what
- id: o1
  code: '0x5854700ee6a8e5ce09fea44b8f15b3e87d6552ef'
  is: empty
  says: owner 0x5854...52ef has no code
  for:
  - notes
- id: o2
  code: '0x7963ce57641f5ba268bd3a347870eca3a34c9146'
  is: empty
  says: owner 0x7963...9146 has no code
  for:
  - notes
- id: o3
  code: '0xafa18ad81ab33a93424e49f8c6f558b838e2fa8b'
  is: empty
  says: owner 0xafa1...fa8b has no code
  for:
  - notes
- id: o3-nonce
  nonce: '0xafa18ad81ab33a93424e49f8c6f558b838e2fa8b'
  is: 0
  says: owner 0xafa1...fa8b has sent no transaction
  for:
  - notes
- id: nomodule
  call: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '10'
  is:
  - []
  - '0x0000000000000000000000000000000000000001'
  says: no module is enabled, so no path skips owner approvals
  for:
  - notes
- id: noguard
  storage: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no transaction guard is set
  for:
  - notes
- id: safe-nonce
  call: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  fn: nonce()(uint256)
  is: '5'
  says: the Safe has run five transactions
  for:
  - notes
- id: tx1
  tx: '0x4b1685fddd612c57ff4120c1fb6b63d95167ce57642bd3d8449d36b5e39032b5'
  to: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  ok: true
  says: owner 0x7963...9146 approved a hash on-chain (approveHash) and it succeeded
  for:
  - evidence-3
  - what
- id: tx2
  tx: '0x7ae6c40e34e4876d06e986a71e2756c1db0aca7faf90d0eb71258bf26d4af649'
  to: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  ok: true
  says: owner 0x5854...52ef approved the same hash on-chain and it succeeded
  for:
  - what
- id: tx3
  tx: '0xfd2871f7e0738b02efea04846f169305b841d1fa17f00a8a919ffbfdc3d68813'
  to: '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  ok: true
  says: owner 0x7963...9146 approved a hash on-chain and it succeeded
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4aab1c8bd1bbddb2a462674f889c5f58ab376594'
  is: '10000000000000000'
  says: the Safe holds 0.01 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-4aab1c8b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Safe 1.4.1 behind a proxy, 2 of 3 EOA owners: an owner that takes real code loses only its ECDSA
    signature and keeps approveHash and executing itself. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL. Refuter
    agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: slot 0 points to Safe 1.4.1; checkSignatures takes ECDSA, approvedHashes or legacy 1271; approveHash and swapOwner are direct; 2 of 3 owners, all EOAs"
  claims: "bead647a40d41b0e44a266322587eef2d63c3ad85c88d8352e58305364cb7aee"
related: []
---

## What happens

This Safe acts when two of its three owners approve: by ECDSA signature, on-chain approval or legacy isValidSignature(bytes,bytes). Its owners approve on-chain today. An owner whose account takes real code no longer counts by ECDSA signature; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x665c287d43d75b8f01064043562d3b0aaed75b36#code) counts ECDSA signatures of stored owners; it also takes on-chain approvals and legacy ERC-1271.
- [swapOwner](https://etherscan.io/address/0x665c287d43d75b8f01064043562d3b0aaed75b36#code) replaces an owner through a transaction the Safe itself runs, which needs two of its three owners.
- [An owner's on-chain approval](https://etherscan.io/tx/0x4b1685fddd612c57ff4120c1fb6b63d95167ce57642bd3d8449d36b5e39032b5) of a Safe transaction, sent without any signature check.

## Reviewer notes

### Mechanism

The proxy (YieldsterVaultProxy.sol, lines 29-58) delegates every call to the address in storage slot 0, the verified Safe 1.4.1 singleton 0x665c...5b36 (VERSION 1.4.1), so that code runs with this proxy's state. execTransaction calls checkNSignatures (Safe.sol 274-334), which reads threshold-many (2) entries: v=0 asks the owner named in r through the legacy isValidSignature(bytes,bytes), magic 0x20c13b0b (line 315; 0x1626ba7e is absent from the singleton); v=1 accepts the owner named in r if it sends the transaction or called approveHash (321, 342-346); v>30 and other v go to ecrecover (325, 329). Each address must be a stored owner in ascending order (331). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so its off-chain ECDSA signature fails with GS026; a 7702 delegation still recovers. The owner keeps approveHash and sending execTransaction itself. swapOwner (OwnerManager.sol 99-112) is authorized, a call from the Safe itself (SelfAuthorized.sol 8-16). At the block: three owners without code, threshold 2, Safe nonce 5, no module, no guard, 0.01 ETH held.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's stored-key rotation issue: an owner with real code is not refused, since it still approves on-chain (approveHash or sending the transaction), so the code shows a lost signed shortcut, not a key that must be rotated first.
- Ruled out: an automatic ERC-1271 fallback for owners with code: the ecrecover branches (lines 325, 329) check no code size; the owner must send a v=0 or v=1 entry.
- Ruled out: a module or guard path that skips owners: getModulesPaginated returns an empty list and the guard slot is zero at the block.
- Ruled out: already-affected owners: all three owners have empty code at the block.
- Ruled out: the address not being in use: owners sent approveHash transactions to it in the 90 days before the block, and its Safe nonce is 5.
- Ruled out: whose money: nothing read shows whose the 0.01 ETH is; whose is left empty. The proxy's contract name mentions Yieldster, but no check ties this Safe to a team, so project is left empty.
- Ruled out: owner 0xafa1...fa8b has sent no transaction (nonce 0); it is presumed live, and the other two owners meet the threshold.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
