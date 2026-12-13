---
id: nxv-749141f0-rotate-signer-before-migrating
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
  address: '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code
  proxy_of: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 382215
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction three owners sign, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000001ddd5c586317d321aa99185011d2bc8d92209297'
  says: slot 0 of this proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
  file: XMultiSigProxy.sol
  line: 35
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates every call to the singleton in slot 0
  for:
  - notes
- id: version
  call: '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
  fn: VERSION()(string)
  is: 1.0.0
  says: the code that runs here answers NXV version 1.0.0
  for:
  - notes
- id: exec
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  says: execTransaction runs only after the signature check
  has: checkSignatures(txHash, "", signatures);
  line: 122
  for:
  - what
- id: checkn
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  says: checkNSignatures is the signature check
  has: function checkNSignatures(bytes32 txHash, bytes memory /* data */, bytes memory signatures, uint256 requiredSignatures)
    public view {
  line: 157
  for:
  - evidence-1
- id: ecdsa
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  says: every entry is recovered with ECDSA
  has: currentOwner = ecrecover(txHash, v, r, s);
  line: 169
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  says: each recovered address must be a stored owner, in ascending order
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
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
- id: no-module
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: execTransactionFromModule(address,uint256,bytes,uint8)
  absent: true
  says: the singleton has no module execution path
  for:
  - what
- id: threshold
  call: '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
  fn: getThreshold()(uint256)
  is: '3'
  says: three owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
  fn: getOwners()(address[])
  is:
  - '0x3b5e729537a607480f64e97658e678df03aab4be'
  - '0x685ac8aee5ad107929b1e9ef2af2075cc5ba187d'
  - '0x6b46a856522310fa24b3d06286593d042b36eb61'
  - '0x6de00e0fc9a7673208efb1653a086fa51dcbc4bc'
  - '0x73194d6c6df7b4295d9b84c941b929cbcb2e657b'
  - '0xa63f89df6154429a60f59069659ba881036fd5b5'
  - '0xe5007e63a8a17c386e91d718965bcfb61efe9a99'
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
  code: '0xe5007e63a8a17c386e91d718965bcfb61efe9a99'
  is: empty
  says: owner 0xe500...9a99 has no code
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
  says: swapOwner is an authorized function
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  line: 99
  for:
  - action
  - evidence-2
  - justification
- id: swapwrite
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/base/OwnerManager.sol
  says: swapOwner puts the new owner in the old one's place and removes the old one
  has: owners[prevOwner] = newOwner;
  lines:
  - 107
  - 109
  for:
  - action
  - evidence-2
- id: selfauth
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/common/SelfAuthorized.sol
  says: authorized means a call from the wallet itself, an executed wallet transaction
  has: require(msg.sender == address(this), "Only be called from this contract");
  line: 10
  for:
  - action
  - evidence-2
  - justification
- id: direct-swap
  call: '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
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
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108'
  is: '211804994842187592009'
  says: the wallet holds 211.8 ETH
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
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (NXV.sol:169,171) takes ECDSA owners only; swapOwner is self-authorized (SelfAuthorized.sol:10); no 1271/approveHash/module path, so PQ-17 holds."
  claims: "c18b5d72dbe560617f88e8fb3df0e5f8611ebe8847551ac0d37406023412fcc9"
related: []
---

## What happens

This wallet, holding 211.8 ETH, runs a transaction when three of its eight owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) recovers each of the three signatures with ECDSA and requires a stored owner; it takes no other approval.
- [swapOwner](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) replaces an owner only through a transaction the wallet itself runs, which three owners must sign.

## Reviewer notes

### Mechanism

The proxy delegates every call to the singleton in slot 0 (XMultiSigProxy.sol line 35), NXV 0x1ddd5c58...9297, VERSION 1.0.0, the same singleton as the parent wallet. execTransaction calls checkSignatures (NXV.sol 122), which runs checkNSignatures (157): each of threshold-many entries goes to ecrecover (169) and must recover a stored owner in ascending order (171). No contract-signature, approved-hash or module branch exists. Under EIP-8151 an owner with real code recovers to nothing and fails line 171. swapOwner is authorized: only the wallet itself may call it, so it needs a transaction three owners sign.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path (approveHash, sender-is-owner): checkNSignatures has only the ecrecover branch and approveHash is absent, so not a lost signed shortcut.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the singleton.
- Ruled out: a module path that skips signatures: execTransactionFromModule is absent.
- Ruled out: owners already affected: all eight owners have empty code at the block.
- Ruled out: whose money: nothing read shows whose the 211.8 ETH is; left empty.
- Ruled out: the owners' quantum exposure is a separate wallet-owner-keys issue, not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
