---
id: nxv-921fec0c-rotate-signer-before-migrating
format: 2
title: NXV wallet owners must be swapped out before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; two other owners can swap that owner out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x921fec0cf420d5aa3b5a009ce538998ba3011c83'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code
  proxy_of: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 2
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction two owners sign, before that owner's account moves to
  real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x921fec0cf420d5aa3b5a009ce538998ba3011c83'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  says: slot 0 holds the NXV singleton
  for:
  - notes
- id: version
  call: '0x921fec0cf420d5aa3b5a009ce538998ba3011c83'
  fn: VERSION()(string)
  is: 1.0.0
  says: the code that runs here answers NXV version 1.0.0
  for:
  - notes
- id: delegate
  source: '0x921fec0cf420d5aa3b5a009ce538998ba3011c83'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton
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
  line: 157
  has: function checkNSignatures(bytes32 txHash
  says: checkNSignatures is the signature check
  for:
  - evidence-1
- id: ecdsa
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 169
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: every entry is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  line: 171
  has: owners[currentOwner] != address(0)
  says: each recovered address must be a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: no-approvehash
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: approveHash(bytes32)
  absent: true
  says: no approveHash
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271
  for:
  - what
- id: no-1271
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no final ERC-1271
  for:
  - evidence-1
  - what
- id: threshold
  call: '0x921fec0cf420d5aa3b5a009ce538998ba3011c83'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x921fec0cf420d5aa3b5a009ce538998ba3011c83'
  fn: getOwners()(address[])
  is:
  - '0x98db09e28063bd3575ba72c0454c11c9a2694255'
  - '0xd2174aec0dd908f4d9a4e6293b965cbdb99df0a6'
  - '0xdc27723ef8be3d474bd2420594ee3f40f21465a5'
  says: the wallet has three owners
  for:
  - justification
  - what
- id: o1
  code: '0x98db09e28063bd3575ba72c0454c11c9a2694255'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: o2
  code: '0xd2174aec0dd908f4d9a4e6293b965cbdb99df0a6'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: o3
  code: '0xdc27723ef8be3d474bd2420594ee3f40f21465a5'
  is: empty
  says: owner 3 has no code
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
  says: swapOwner puts the new owner in the old one's place
  for:
  - action
  - evidence-2
- id: selfauth
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: authorized means a call from the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: direct-swap
  call: '0x921fec0cf420d5aa3b5a009ce538998ba3011c83'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x98db09e28063bd3575ba72c0454c11c9a2694255'
  - '0x000000000000000000000000000000000000dead'
  from: '0x98db09e28063bd3575ba72c0454c11c9a2694255'
  reverts_with: Only be called from this contract
  says: an owner calling swapOwner directly is refused
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: NXV.sol:169 ecrecover with owners[] check (171); no approveHash, ERC-1271 or module path; swapOwner is wallet-only (SelfAuthorized.sol:10); 2-of-3 owners can rotate."
  claims: "121f792093b8f8051d1c06cc99691099b629237acc76f339777d5c0761ca35b8"
related: []
---

## What happens

This wallet runs a transaction when two of its three owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) recovers each signature with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) replaces an owner only through a transaction the wallet itself runs, which two owners must sign.

## Reviewer notes

### Mechanism

The NXVProxy delegates every call to the singleton in slot 0 (NXVProxy.sol line 42), NXV 0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da (VERSION 1.0.0, the same source lines as the parent card's singleton). execTransaction calls checkSignatures (NXV.sol 122), which runs checkNSignatures (157-174): each of threshold-many 65-byte entries goes to ecrecover (line 169) and must recover a stored owner in ascending order (line 171). No contract-signature branch, no approved-hash branch; approveHash, both isValidSignature selectors and the module path are absent. swapOwner is callable only by the wallet itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (approveHash or sender-is-owner): absent from the singleton, so not PQ-19.
- Ruled out: an ERC-1271 path for owners: neither isValidSignature selector is in the singleton.
- Ruled out: owners already affected: all three owners have empty code at the block.
- Ruled out: whose money: no check shows it; the wallet holds 0.001 ETH.
- Ruled out: this address's use: not read; the card does not claim activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
