---
id: nxv-3f1ada2c-rotate-signer-before-migrating
format: 2
title: NXV wallet owners must be swapped out before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; the other owners can swap that owner out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code
  proxy_of: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 1171902
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction two owners sign, before that owner's account moves to
  real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton
  for:
  - notes
- id: version
  call: '0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81'
  fn: VERSION()(string)
  is: 1.0.0
  says: the code here answers NXV version 1.0.0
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
  says: each recovered address must be a stored owner
  for:
  - evidence-1
  - what
- id: no-approvehash
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: approveHash(bytes32)
  absent: true
  says: the singleton has no approveHash
  for:
  - what
- id: no-1271
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton has no final ERC-1271 function
  for:
  - what
- id: no-1271-legacy
  selector: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the singleton has no legacy ERC-1271 function
  for:
  - what
- id: threshold
  call: '0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: owners
  call: '0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81'
  fn: getOwners()(address[])
  is:
  - '0x24d26044abe9f75746ce7be7423c34f63095fdc4'
  - '0xa4b1b0479020d0aceffc104f59a777f5e810f1a9'
  - '0xfd5d2509d49af48b0edc5385d6548f04e3649a36'
  says: the wallet has three owners
  for:
  - justification
  - what
- id: o1
  code: '0x24d26044abe9f75746ce7be7423c34f63095fdc4'
  is: empty
  says: owner 1 has no code
  for:
  - notes
- id: o2
  code: '0xa4b1b0479020d0aceffc104f59a777f5e810f1a9'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: o3
  code: '0xfd5d2509d49af48b0edc5385d6548f04e3649a36'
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
  call: '0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x24d26044abe9f75746ce7be7423c34f63095fdc4'
  - '0x000000000000000000000000000000000000dead'
  from: '0x24d26044abe9f75746ce7be7423c34f63095fdc4'
  reverts_with: Only be called from this contract
  says: an owner calling swapOwner directly is refused
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81'
  is: '261891375740151851280'
  says: the wallet holds ETH
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (NXV.sol:169-171) takes ecrecover owners only; no approveHash or isValidSignature; swapOwner is self-authorized (SelfAuthorized.sol:10), 2-of-3 owners, no code."
  claims: "e39cf31fe7d6b2f82d26820f5384c33a089e743afec36988a8375cf538c8482e"
related: []
---

## What happens

This wallet runs a transaction when two of its three owners sign it with ECDSA. It has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) recovers each signature with ECDSA and requires a stored owner.
- [swapOwner](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) runs only from the wallet itself, which two owners must sign.

## Reviewer notes

### Mechanism

The NXVProxy delegates every call to the singleton in slot 0 (NXV 1.0.0, NXV.sol). execTransaction calls checkSignatures (line 122), which runs checkNSignatures: each entry goes to ecrecover (line 169) and must recover a stored owner in ascending order (line 171). No contract-signature branch, no approved-hash branch; approveHash and both isValidSignature selectors are absent. Under EIP-8151 an owner with real code recovers to nothing. swapOwner is self-authorized, so it needs a wallet transaction signed by two owners.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (approveHash or sender-is-owner): none in checkNSignatures.
- Ruled out: an ERC-1271 path for owners: both selectors absent.
- Ruled out: owners already affected: all three owners have empty code at the block.
- Ruled out: this address differs from the parent card: 2 of 3 owners, another singleton (0x3f99...14da), 261.9 ETH.
- Ruled out: whose money: no check shows it; left empty.
- Ruled out: the owners' quantum exposure is a separate issue, not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
