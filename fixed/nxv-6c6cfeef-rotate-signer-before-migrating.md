---
id: nxv-6c6cfeef-rotate-signer-before-migrating
format: 2
title: NXV wallet owners must be swapped out before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; two of the other four owners can swap that owner
  out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c6cfeef4695d0fab25c0d9e14591e6b488ead52'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code
  proxy_of: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 86
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction two owners sign, before that owner's account moves to
  real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x6c6cfeef4695d0fab25c0d9e14591e6b488ead52'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0x6c6cfeef4695d0fab25c0d9e14591e6b488ead52'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - notes
- id: version
  call: '0x6c6cfeef4695d0fab25c0d9e14591e6b488ead52'
  fn: VERSION()(string)
  is: 1.0.0
  says: the code that runs here answers NXV version 1.0.0
  for:
  - notes
- id: exec
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  has: checkSignatures(txHash, "", signatures);
  says: execTransaction runs only after the signature check
  line: 122
  for:
  - what
- id: checkn
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  has: function checkNSignatures(bytes32 txHash, bytes memory /* data */, bytes memory signatures, uint256 requiredSignatures)
    public view {
  says: checkNSignatures is the only signature check, a loop of threshold-many entries
  lines:
  - 157
  - 174
  for:
  - evidence-1
- id: ecdsa
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: every entry is recovered with ECDSA; there is no other branch
  line: 169
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
  says: each recovered address must be a stored owner, in ascending order
  line: 171
  for:
  - evidence-1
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
  - notes
- id: threshold
  call: '0x6c6cfeef4695d0fab25c0d9e14591e6b488ead52'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x6c6cfeef4695d0fab25c0d9e14591e6b488ead52'
  fn: getOwners()(address[])
  is:
  - '0x15b0e09ee8016fe4c4118ea5a92c7bed81261318'
  - '0x18fecb406db3de2486a27266d864c17caf643ef5'
  - '0x6373db8dc401cdc1071f7494a2892981dc72e635'
  - '0x7e4b2e5e6df4ab065774f35a10a6b2a096304607'
  - '0xde1f42ff1818d008df3d50a26d4bd1afbf367fb9'
  says: the wallet has five owners
  for:
  - justification
  - what
- id: o1
  code: '0x15b0e09ee8016fe4c4118ea5a92c7bed81261318'
  is: empty
  says: owner 0x15B0...1318 has no code
  for:
  - notes
- id: o2
  code: '0x18fecb406db3de2486a27266d864c17caf643ef5'
  is: empty
  says: owner 0x18fe...3EF5 has no code
  for:
  - notes
- id: o3
  code: '0x6373db8dc401cdc1071f7494a2892981dc72e635'
  is: empty
  says: owner 0x6373...e635 has no code
  for:
  - notes
- id: o4
  code: '0x7e4b2e5e6df4ab065774f35a10a6b2a096304607'
  is: empty
  says: owner 0x7E4B...4607 has no code
  for:
  - notes
- id: o5
  code: '0xde1f42ff1818d008df3d50a26d4bd1afbf367fb9'
  is: empty
  says: owner 0xDe1f...7fb9 has no code
  for:
  - notes
- id: swap
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/base/OwnerManager.sol
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner is an authorized function
  line: 99
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/base/OwnerManager.sol
  has: owners[prevOwner] = newOwner;
  says: swapOwner puts the new owner in the old one's place and removes the old one
  lines:
  - 107
  - 109
  for:
  - action
  - evidence-2
- id: selfauth
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/common/SelfAuthorized.sol
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: authorized means a call from the wallet itself, an executed wallet transaction
  line: 10
  for:
  - action
  - evidence-2
  - justification
- id: direct-swap
  call: '0x6c6cfeef4695d0fab25c0d9e14591e6b488ead52'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x15b0e09ee8016fe4c4118ea5a92c7bed81261318'
  - '0x000000000000000000000000000000000000dead'
  from: '0x15b0e09ee8016fe4c4118ea5a92c7bed81261318'
  reverts_with: Only be called from this contract
  says: an owner calling swapOwner directly is refused
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c6cfeef4695d0fab25c0d9e14591e6b488ead52'
  is: '47643786942711129'
  says: the wallet holds 0.048 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (NXV.sol:169,171) takes only ecrecover of stored owners; no 1271/approveHash path; swapOwner is self-authorized, so owners rotate first (PQ-17)."
  claims: "b9e56784cd347cf5a4f3f868850ac99d4e421d1a4fcf366681d81518e0a7f9b3"
related: []
---

## What happens

This wallet, holding 0.05 ETH, runs a transaction when two of its five owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) recovers each of the two signatures with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) replaces an owner only through a transaction the wallet itself runs, which two owners must sign.

## Reviewer notes

### Mechanism

The NXVProxy delegates every call to the singleton in slot 0 (NXVProxy.sol line 42), NXV 0x3f99...14da (VERSION 1.0.0). execTransaction calls checkSignatures (NXV.sol line 122), which runs checkNSignatures (157-174) with the threshold (2): each 65-byte entry goes to ecrecover (line 169) and must recover a stored owner in ascending order (line 171). There is no contract-signature branch, no approved-hash branch and no msg.sender check; approveHash, both isValidSignature selectors and execTransactionFromModule are absent from the singleton. Under EIP-8151 an owner whose account has real code recovers to nothing and fails line 171. swapOwner is authorized (SelfAuthorized.sol line 10: only the wallet itself), so it runs only through an executed wallet transaction signed by two owners. Same code path as the parent card's wallet, a different singleton deployment with the same source lines.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (approveHash or sender-is-owner branch, which would make this a lost signed shortcut): checkNSignatures has only the ecrecover branch and approveHash is absent.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the singleton.
- Ruled out: a module path that skips signatures: execTransactionFromModule is absent.
- Ruled out: owners already affected: all five owners have empty code at the block.
- Ruled out: this wallet differs from the parent card's: other singleton, threshold 2 of 5, holds 0.05 ETH.
- Ruled out: the owners' quantum exposure (forgeable ECDSA keys) is a separate wallet-owner-keys issue, not judged here.

### Questions

- Whether the wallet is still in use (calls in the last 90 days) needs event logs; none were read, and the card does not claim it. Whose the 0.05 ETH is shows in no check, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
