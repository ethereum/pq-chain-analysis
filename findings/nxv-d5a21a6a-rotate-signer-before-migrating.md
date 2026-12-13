---
id: nxv-d5a21a6a-rotate-signer-before-migrating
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
  address: '0xd5a21a6a5fa059d54e620fc29f3364ed2e0ffa3e'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code
  proxy_of: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 159883
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction three owners sign, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0xd5a21a6a5fa059d54e620fc29f3364ed2e0ffa3e'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000001ddd5c586317d321aa99185011d2bc8d92209297'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0xd5a21a6a5fa059d54e620fc29f3364ed2e0ffa3e'
  file: XMultiSigProxy.sol
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  line: 35
  for:
  - notes
- id: version
  call: '0xd5a21a6a5fa059d54e620fc29f3364ed2e0ffa3e'
  fn: VERSION()(string)
  is: 1.0.0
  says: the code that runs here answers NXV version 1.0.0
  for:
  - notes
- id: exec
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  has: checkSignatures(txHash, "", signatures);
  says: execTransaction runs only after the signature check
  line: 122
  for:
  - what
- id: checkn
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  has: function checkNSignatures(bytes32 txHash, bytes memory /* data */, bytes memory signatures, uint256 requiredSignatures)
    public view {
  says: checkNSignatures is the signature check, a loop of threshold-many entries
  lines:
  - 157
  - 174
  for:
  - evidence-1
- id: ecdsa
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: every entry is recovered with ECDSA; there is no other branch
  line: 169
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "error-sig");
  says: each recovered address must be a stored owner, in ascending order
  line: 171
  for:
  - evidence-1
  - justification
  - what
- id: no-approvehash
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: approveHash(bytes32)
  absent: true
  says: the singleton has no approveHash
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the singleton has no legacy ERC-1271 function
  for:
  - what
- id: no-1271
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton has no final ERC-1271 function
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xd5a21a6a5fa059d54e620fc29f3364ed2e0ffa3e'
  fn: getThreshold()(uint256)
  is: '3'
  says: three owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0xd5a21a6a5fa059d54e620fc29f3364ed2e0ffa3e'
  fn: getOwners()(address[])
  is:
  - '0x3b5e729537a607480f64e97658e678df03aab4be'
  - '0x685ac8aee5ad107929b1e9ef2af2075cc5ba187d'
  - '0x6b46a856522310fa24b3d06286593d042b36eb61'
  - '0x6de00e0fc9a7673208efb1653a086fa51dcbc4bc'
  - '0x73194d6c6df7b4295d9b84c941b929cbcb2e657b'
  - '0xa63f89df6154429a60f59069659ba881036fd5b5'
  - '0xcbf74d4a780397cca5619773f415297aebcda411'
  - '0xfd585015998120b517dabb2388900e059f44b876'
  says: the wallet has eight owners
  for:
  - justification
  - what
- id: o1
  code: '0x3b5e729537a607480f64e97658e678df03aab4be'
  is: empty
  says: owner 0x3b5e...b4be has no code
  for:
  - notes
- id: o2
  code: '0x685ac8aee5ad107929b1e9ef2af2075cc5ba187d'
  is: empty
  says: owner 0x685a...187d has no code
  for:
  - notes
- id: o3
  code: '0x6b46a856522310fa24b3d06286593d042b36eb61'
  is: empty
  says: owner 0x6b46...eb61 has no code
  for:
  - notes
- id: o4
  code: '0x6de00e0fc9a7673208efb1653a086fa51dcbc4bc'
  is: empty
  says: owner 0x6de0...c4bc has no code
  for:
  - notes
- id: o5
  code: '0x73194d6c6df7b4295d9b84c941b929cbcb2e657b'
  is: empty
  says: owner 0x7319...657b has no code
  for:
  - notes
- id: o6
  code: '0xa63f89df6154429a60f59069659ba881036fd5b5'
  is: empty
  says: owner 0xa63f...d5b5 has no code
  for:
  - notes
- id: o7
  code: '0xcbf74d4a780397cca5619773f415297aebcda411'
  is: empty
  says: owner 0xcbf7...a411 has no code
  for:
  - notes
- id: o8
  code: '0xfd585015998120b517dabb2388900e059f44b876'
  is: empty
  says: owner 0xfd58...b876 has no code
  for:
  - notes
- id: swap
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/base/OwnerManager.sol
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner is an authorized function
  line: 99
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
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
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/common/SelfAuthorized.sol
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: authorized means a call from the wallet itself, an executed wallet transaction
  line: 10
  for:
  - action
  - evidence-2
  - justification
- id: direct-swap
  call: '0xd5a21a6a5fa059d54e620fc29f3364ed2e0ffa3e'
  fn: swapOwner(address,address,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x3b5e729537a607480f64e97658e678df03aab4be'
  - '0x000000000000000000000000000000000000dead'
  from: '0x3b5e729537a607480f64e97658e678df03aab4be'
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
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (NXV.sol:169-171) only ecrecovers stored owners; no 1271/approveHash, swapOwner is self-authorized, so rotate-before-migrating (PQ-17) holds"
  claims: "425df644d6072d4edbb421714a60c581cf8358b6a929f21aecc72e0dd0d7cb6f"
related: []
---

## What happens

This wallet runs a transaction when three of its eight owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) recovers each of the three signatures with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) replaces an owner only through a transaction the wallet itself runs, which three owners must sign.

## Reviewer notes

### Mechanism

The proxy delegates every call to the singleton in slot 0 (XMultiSigProxy.sol line 35), NXV 0x1ddd5c58...9297, version 1.0.0, the same singleton as the parent wallet. execTransaction calls checkSignatures (line 122), which runs checkNSignatures (157-174): each entry goes to ecrecover (line 169) and must recover a stored owner (line 171). No contract-signature, approved-hash or module branch. Under EIP-8151 an owner with real code recovers to nothing. swapOwner is authorized, so only the wallet itself can call it.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path: approveHash is absent and checkNSignatures has only the ecrecover branch.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the singleton.
- Ruled out: owners already affected: all eight owners have empty code at the block.
- Ruled out: whose money: nothing read shows it, left empty.
- Ruled out: use of this wallet: not read, so the card does not claim it is active.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
