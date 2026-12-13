---
id: nxv-3715ebd8-rotate-signer-before-migrating
format: 2
title: NXV wallet owners must be swapped out before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an owner's account takes real code; five other owners can swap that owner out first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d'
  name: NXV
  code: verified
  code_url: https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code
  proxy_of: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  copies: 80
  family: e41c77f855610a70e75dafea9fe77662
value:
  usd: 5445307
  basis: held
activity: {}
impact: liveness
action: Swap out an owner with swapOwner, in a transaction three owners sign, before that owner's account moves
  to real code.
evidence_level: source
checks:
- id: slot0
  storage: '0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000001ddd5c586317d321aa99185011d2bc8d92209297'
  says: slot 0 of the proxy holds the NXV singleton
  for:
  - notes
- id: delegate
  source: '0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d'
  file: GnosisSafeProxy.sol
  line: 36
  has: let success := delegatecall(gas(), _singleton, 0, calldatasize(), 0, 0)
  says: the proxy delegates calls to the singleton in slot 0
  for:
  - notes
- id: version
  call: '0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d'
  fn: VERSION()(string)
  is: 1.0.0
  says: this address answers NXV version 1.0.0
  for:
  - notes
- id: exec
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  line: 122
  has: checkSignatures(txHash, "", signatures);
  says: execTransaction runs only after the signature check
  for:
  - what
- id: checkn
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  lines:
  - 157
  - 174
  has: function checkNSignatures(bytes32 txHash, bytes memory /* data */, bytes memory signatures, uint256 requiredSignatures)
    public view {
  says: checkNSignatures is the only signature check, a loop of threshold-many entries
  for:
  - evidence-1
- id: ecdsa
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  line: 169
  has: currentOwner = ecrecover(txHash, v, r, s);
  says: every entry is recovered with ECDSA; there is no other branch
  for:
  - evidence-1
  - justification
  - what
- id: ownercheck
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/NXV.sol
  line: 171
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
  says: each recovered address must be a stored owner, in ascending order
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
  - what
- id: no-1271
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the singleton has no final ERC-1271 function
  for:
  - what
- id: no-1271-legacy
  selector: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the singleton has no legacy ERC-1271 function
  for:
  - what
- id: threshold
  call: '0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d'
  fn: getThreshold()(uint256)
  is: '3'
  says: three owner signatures are needed
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owners
  call: '0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d'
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
  says: owner 1 has no code
  for:
  - notes
- id: o2
  code: '0x685ac8aee5ad107929b1e9ef2af2075cc5ba187d'
  is: empty
  says: owner 2 has no code
  for:
  - notes
- id: o3
  code: '0x6b46a856522310fa24b3d06286593d042b36eb61'
  is: empty
  says: owner 3 has no code
  for:
  - notes
- id: o4
  code: '0x6de00e0fc9a7673208efb1653a086fa51dcbc4bc'
  is: empty
  says: owner 4 has no code
  for:
  - notes
- id: o5
  code: '0x73194d6c6df7b4295d9b84c941b929cbcb2e657b'
  is: empty
  says: owner 5 has no code
  for:
  - notes
- id: o6
  code: '0xa63f89df6154429a60f59069659ba881036fd5b5'
  is: empty
  says: owner 6 has no code
  for:
  - notes
- id: o7
  code: '0xe5007e63a8a17c386e91d718965bcfb61efe9a99'
  is: empty
  says: owner 7 has no code
  for:
  - notes
- id: o8
  code: '0xfd585015998120b517dabb2388900e059f44b876'
  is: empty
  says: owner 8 has no code
  for:
  - notes
- id: swap
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/base/OwnerManager.sol
  line: 99
  has: function swapOwner(address prevOwner, address oldOwner, address newOwner) public authorized {
  says: swapOwner is an authorized function
  for:
  - action
  - evidence-2
  - justification
- id: selfauth
  source: '0x1ddd5c586317d321aa99185011d2bc8d92209297'
  file: contracts/common/SelfAuthorized.sol
  line: 10
  has: require(msg.sender == address(this), "Only be called from this contract");
  says: authorized means a call from the wallet itself, an executed wallet transaction
  for:
  - action
  - evidence-2
  - justification
- id: direct-swap
  call: '0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d'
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
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d'
  is: '5450709840000'
  says: the wallet holds 5,450,709.84 USDT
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
  note: "tools/verify_card.py, another model, from --prepare: checkNSignatures (contracts/NXV.sol:169-171) ecrecovers three signatures from stored owners with no other path; swapOwner is self-authorized; brief checks all passed."
  claims: "120a629fc5e82775a90168033a08d7c1698f24286bd5d5b19a92d67618dbb837"
related: []
---

## What happens

This wallet, holding 5.45 million USDT, runs a transaction when three of its eight owners sign it with ECDSA; it has no on-chain approval and no contract-signature path. An owner whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) recovers each of the three signatures with ECDSA and requires a stored owner.
- [swapOwner](https://etherscan.io/address/0x1ddd5c586317d321aa99185011d2bc8d92209297#code) replaces an owner only through a transaction the wallet itself runs, which three owners must sign.

## Reviewer notes

### Mechanism

The proxy delegates every call to the NXV singleton in slot 0 (GnosisSafeProxy.sol line 36). execTransaction (NXV.sol 105-133) calls checkSignatures (line 122), which runs checkNSignatures (157-174): each of three entries goes to ecrecover (line 169) and must recover a stored owner in ascending order (line 171). No contract-signature branch, approveHash, ERC-1271 or sender branch exists. Under EIP-8151 an owner whose account has real code recovers to nothing. swapOwner is authorized: only a wallet transaction reaches it.

### Checks

- Header facts: this address alone, at block 26,438,999; 80 addresses run this code.
- Ruled out: a direct approval path: only the ecrecover branch exists and approveHash is absent from the singleton.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector is in the singleton.
- Ruled out: owners already affected: all eight owners have empty code at the block.
- Ruled out: whose the 5.45 million USDT is: no check shows it; left empty.
- Ruled out: this address differs from the parent card's wallet: eight owners instead of seven, other owners and a USDT holding instead of ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
