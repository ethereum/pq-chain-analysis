---
id: nxv-866d595c-rotate-signer-before-migrating
format: 2
title: NXV wallet owners must be swapped out before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; four other owners can swap that owner out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x866d595c42a05d2c2a18886fdcf5978f5e4afe01'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code
  proxy_of: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 459
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction two owners sign, before that owner's account moves to
  real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x866d595c42a05d2c2a18886fdcf5978f5e4afe01'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000003f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0x866d595c42a05d2c2a18886fdcf5978f5e4afe01'
  file: NXVProxy.sol
  line: 42
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - notes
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
    "error-sig");
  says: each recovered address must be a stored owner, in ascending order
  line: 171
  for:
  - evidence-1
  - what
- id: checkn
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  has: function checkNSignatures(bytes32 txHash, bytes memory /* data */, bytes memory signatures, uint256 requiredSignatures)
    public view {
  says: checkNSignatures is the signature check, a loop of threshold-many entries
  lines:
  - 157
  - 174
  for:
  - evidence-1
- id: exec
  source: '0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da'
  file: contracts/NXV.sol
  has: checkSignatures(txHash, "", signatures);
  says: execTransaction runs only after the signature check
  line: 122
  for:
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
  call: '0x866d595c42a05d2c2a18886fdcf5978f5e4afe01'
  fn: getThreshold()(uint256)
  is: '2'
  says: two owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x866d595c42a05d2c2a18886fdcf5978f5e4afe01'
  fn: getOwners()(address[])
  is:
  - '0x0242e00c7d3b00ab25eb495de68eeeadb911a8c5'
  - '0x3896932aa509325e56e95786172cf66604153385'
  - '0x42bb2ea7e941d03c37f1d3e5932aaf4c4629cc09'
  - '0x6b81f88703cfbc45fbb781e235c47a0fd88ee2c3'
  - '0x91c28b0688cc055900e081564c90aaad06458ac9'
  says: the wallet has five owners
  for:
  - justification
  - what
- id: o1
  code: '0x0242e00c7d3b00ab25eb495de68eeeadb911a8c5'
  is: empty
  says: owner 0x0242...a8c5 has no code
  for:
  - notes
- id: o2
  code: '0x3896932aa509325e56e95786172cf66604153385'
  is: empty
  says: owner 0x3896...3385 has no code
  for:
  - notes
- id: o3
  code: '0x42bb2ea7e941d03c37f1d3e5932aaf4c4629cc09'
  is: empty
  says: owner 0x42bb...cc09 has no code
  for:
  - notes
- id: o4
  code: '0x6b81f88703cfbc45fbb781e235c47a0fd88ee2c3'
  is: empty
  says: owner 0x6b81...e2c3 has no code
  for:
  - notes
- id: o5
  code: '0x91c28b0688cc055900e081564c90aaad06458ac9'
  is: empty
  says: owner 0x91c2...8ac9 has no code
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
  says: swapOwner puts the new owner in the old one's place
  line: 108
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
  call: '0x866d595c42a05d2c2a18886fdcf5978f5e4afe01'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0242e00c7d3b00ab25eb495de68eeeadb911a8c5'
  - '0x000000000000000000000000000000000000dead'
  from: '0x0242e00c7d3b00ab25eb495de68eeeadb911a8c5'
  reverts_with: Only be called from this contract
  says: an owner calling swapOwner directly is refused
  for:
  - action
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x866d595c42a05d2c2a18886fdcf5978f5e4afe01'
  is: '254556938642750404'
  says: the wallet holds 0.25 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (NXV.sol:169-171) is ECDSA-only against stored owners; swapOwner is wallet-self-authorized (SelfAuthorized.sol:10); no 1271/approveHash/module selector exists; fits PQ-17."
  claims: "8e997ff852688a288adc13a98710180a66e1f42a3c09f0d63bf13c19bdfbae7c"
related: []
---

## What happens

This wallet, holding 0.25 ETH, runs a transaction when two of its five owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) recovers each signature with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x3f99439d9e9bbc961cf3a25ed53309c8c42e14da#code) replaces an owner only through a transaction the wallet itself runs, which two owners must sign.

## Reviewer notes

### Mechanism

The NXVProxy delegates every call to the singleton in slot 0 (NXVProxy.sol line 42), NXV 0x3f99...14da (VERSION 1.0.0). execTransaction (NXV.sol line 122) calls checkSignatures, which runs checkNSignatures (157-174): each threshold-many entry goes to ecrecover (line 169) and must recover a stored owner in ascending order (line 171). No contract-signature, approved-hash or module branch exists; the three selectors are absent from the singleton's code. Under EIP-8151 an owner whose account has real code recovers to nothing and fails line 171. swapOwner is authorized: only a call from the wallet itself (SelfAuthorized.sol line 10), i.e. a transaction two owners sign.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (approveHash, sender-is-owner): checkNSignatures has only the ecrecover branch and approveHash is absent.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the singleton.
- Ruled out: a module path that skips signatures: execTransactionFromModule is absent.
- Ruled out: owners already affected: all five owners have empty code at the block.
- Ruled out: owners' own ECDSA key exposure is a separate wallet-owner-keys issue, not judged here.
- Ruled out: whose money: no check shows it; whose left empty.
- Ruled out: the sender gas limit and other rows on this address are separate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
