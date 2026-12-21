---
id: nxv-7cdaf908-rotate-signer-before-migrating
format: 2
title: NXV wallet owners must be swapped out before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; the other two owners can swap that owner out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7cdaf908bb124bc1ac677bad5a023583627f65b1'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code
  proxy_of: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 2089
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction another owner signs, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x7cdaf908bb124bc1ac677bad5a023583627f65b1'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0x7cdaf908bb124bc1ac677bad5a023583627f65b1'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - notes
- id: version
  call: '0x7cdaf908bb124bc1ac677bad5a023583627f65b1'
  fn: VERSION()(string)
  is: 1.0.0
  says: the code that runs here answers NXV version 1.0.0
  for:
  - notes
- id: exec
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 122
  has: checkSignatures(txHash, "", signatures);
  says: execTransaction runs only after the signature check
  for:
  - what
- id: checkn
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  lines:
  - 157
  - 174
  has: function checkNSignatures(bytes32 txHash, bytes memory /* data */, bytes memory signatures, uint256 requiredSignatures)
  says: checkNSignatures is the signature check, a loop of threshold-many entries
  for:
  - evidence-1
- id: ecdsa
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 169
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: every entry is recovered with ECDSA; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 171
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "error-sig");
  says: each recovered address must be a stored owner, in ascending order
  for:
  - evidence-1
  - justification
  - what
- id: no-approvehash
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: approveHash(bytes32)
  absent: true
  says: the singleton has no approveHash
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the singleton has no legacy ERC-1271 function
  for:
  - what
- id: no-1271
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton has no final ERC-1271 function
  for:
  - evidence-1
  - what
- id: no-module
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: execTransactionFromModule(address,uint256,bytes,uint8)
  absent: true
  says: the singleton has no module execution path
  for:
  - what
- id: threshold
  call: '0x7cdaf908bb124bc1ac677bad5a023583627f65b1'
  fn: getThreshold()(uint256)
  is: '1'
  says: one owner signature is needed
  for:
  - action
  - justification
  - what
- id: owners
  call: '0x7cdaf908bb124bc1ac677bad5a023583627f65b1'
  fn: getOwners()(address[])
  is:
  - '0x4f53abffe01d8fa14e2b9d9a74d535f86d9e5c98'
  - '0x141d61669e0059930cd2a938155feeb43dd8f06e'
  - '0xb686fa85eed4e1d5695ec988b21fea184c5be1d1'
  says: the wallet has three owners
  for:
  - justification
  - what
- id: o1
  code: '0x4f53abffe01d8fa14e2b9d9a74d535f86d9e5c98'
  is: empty
  says: owner 0x4f53...5c98 has no code
  for:
  - notes
- id: o2
  code: '0x141d61669e0059930cd2a938155feeb43dd8f06e'
  is: empty
  says: owner 0x141d...f06e has no code
  for:
  - notes
- id: o3
  code: '0xb686fa85eed4e1d5695ec988b21fea184c5be1d1'
  is: empty
  says: owner 0xb686...e1d1 has no code
  for:
  - notes
- id: swap
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner is an authorized function
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/base/OwnerManager.sol
  lines:
  - 107
  - 109
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  for:
  - action
- id: selfauth
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: authorized means a call from the wallet itself, an executed wallet transaction
  for:
  - action
  - evidence-2
  - justification
- id: direct-swap
  call: '0x7cdaf908bb124bc1ac677bad5a023583627f65b1'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x4f53abffe01d8fa14e2b9d9a74d535f86d9e5c98'
  - '0x000000000000000000000000000000000000dead'
  from: '0x4f53abffe01d8fa14e2b9d9a74d535f86d9e5c98'
  reverts_with: Only be called from this contract
  says: an owner calling swapOwner directly is refused
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7cdaf908bb124bc1ac677bad5a023583627f65b1'
  is: '1034228771877554287'
  says: the wallet holds 1.03 ETH
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (NXV.sol:169-171) ecrecovers and requires a stored owner; no 1271/approveHash/module path; swapOwner is self-authorized, so rotation by other owners works."
  claims: "3e0e7472971f29ae932a5c04e62fd15fcfe8cd8146aabcc3d50b84edc937a275"
related: []
---

## What happens

This wallet, holding 1.03 ETH, runs a transaction when one of its three owners signs it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) recovers each signature with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) replaces an owner only through a transaction the wallet itself runs, which an owner must sign.

## Reviewer notes

### Mechanism

The NXVProxy delegates every call to the singleton in slot 0 (NXVProxy.sol line 42), NXV 0x3f99...14da (VERSION 1.0.0). execTransaction calls checkSignatures (NXV.sol 122), which runs checkNSignatures (157-174) with the threshold (1): each 65-byte entry goes to ecrecover (169) and must recover a stored owner (171). There is no contract-signature branch, approved-hash branch or module path. Under EIP-8151 an owner whose account has real code recovers to nothing and fails line 171. swapOwner is authorized: only the wallet itself may call it, so it needs an executed wallet transaction signed by an owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (approveHash, sender-is-owner): checkNSignatures has only the ecrecover branch and approveHash's selector is absent.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the singleton.
- Ruled out: a module path that skips signatures: execTransactionFromModule is absent.
- Ruled out: owners already affected: all three owners have empty code at the block.
- Ruled out: this address runs a different singleton (0x3f99...14da) than the parent card's NXV (0x1ddd...9297); the lines cited here are read from this singleton.
- Ruled out: the owners' quantum exposure is a separate wallet-owner-keys issue, not judged here; whose money the ETH is, and how often the wallet is used, are not shown by any check.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
