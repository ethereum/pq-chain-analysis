---
id: simplemultisig-c82abe4d-wallets-fixed-signers
format: 2
title: Multisig with six fixed owners locks its funds once four move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; three owners can first sign the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  name: SimpleMultiSig
  code: verified
  code_url: https://etherscan.io/address/0xc82abe4dfa94b9b5453d31274fb7500459a0d12d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 17597756
  basis: held
activity: {}
impact: funds-locked
action: Before a fourth owner moves its account to real code, have three owners sign the funds over to a wallet
  whose owners can change.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 71
  has: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  file: source/SimpleMultiSig-v2.0.1.sol
  lines:
  - 72
  - 77
  has: if (!isOwner[recovered]) {
  says: each recovered address must be an owner, in increasing order
  for:
  - evidence-1
  - what
- id: thrsrc
  source: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  file: source/SimpleMultiSig-v2.0.1.sol
  lines:
  - 92
  - 94
  has: if (sigR.length < threshold) {
  says: execute needs at least threshold signatures
  for:
  - evidence-1
  - justification
  - what
- id: executor
  source: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  file: source/SimpleMultiSig-v2.0.1.sol
  lines:
  - 98
  - 100
  has: if (executor != msg.sender && executor != address(0)) {
  says: the caller is only matched against the executor argument; it never replaces a signature
  for:
  - what
- id: immut
  source: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  file: source/SimpleMultiSig-v2.0.1.sol
  lines:
  - 20
  - 23
  has: address[] public ownersArr;           // immutable state
  says: owners and threshold are set only in the constructor; only the nonce changes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thr
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - justification
  - what
- id: noextra
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 6
  reverts: true
  says: the wallet has six owners
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  is: '8480110000000000000000'
  says: the wallet's ETH
  for:
  - what
- id: no1271
  selector: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet never asks an owner through ERC-1271
  for:
  - what
- id: o0
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x141894514a9c17a3345ee457a09da0088ba27216'
  says: owner 0
  for:
  - action
  - what
- id: c0
  code: '0x141894514a9c17a3345ee457a09da0088ba27216'
  is: empty
  says: owner 0 has no code
  for:
  - justification
  - what
- id: o1
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x23adb7c9810f99c44cd5b35b9e6929f6cec543ba'
  says: owner 1
  for:
  - action
  - what
- id: c1
  code: '0x23adb7c9810f99c44cd5b35b9e6929f6cec543ba'
  is: empty
  says: owner 1 has no code
  for:
  - justification
  - what
- id: o2
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0x397f3ab15deff0a5b60b533d14c61fb7043cb6ce'
  says: owner 2
  for:
  - action
  - what
- id: c2
  code: '0x397f3ab15deff0a5b60b533d14c61fb7043cb6ce'
  is: empty
  says: owner 2 has no code
  for:
  - justification
  - what
- id: o3
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  is: '0xbd3139268b1f531e6e7cff1d9f980497b3943b24'
  says: owner 3
  for:
  - action
  - what
- id: c3
  code: '0xbd3139268b1f531e6e7cff1d9f980497b3943b24'
  is: empty
  says: owner 3 has no code
  for:
  - justification
  - what
- id: o4
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0xc549dc75f8fc175616dc8a11534130a74159f284'
  says: owner 4
  for:
  - action
  - what
- id: c4
  code: '0xc549dc75f8fc175616dc8a11534130a74159f284'
  is: empty
  says: owner 4 has no code
  for:
  - justification
  - what
- id: o5
  call: '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  fn: ownersArr(uint256)(address)
  args:
  - 5
  is: '0xcbde3ab8ec6595e8e083b2b167d2a8d01c724422'
  says: owner 5
  for:
  - action
  - what
- id: c5
  code: '0xcbde3ab8ec6595e8e083b2b167d2a8d01c724422'
  is: empty
  says: owner 5 has no code
  for:
  - justification
  - what
- id: b-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  is: '100000000000'
  says: the wallet holds 1e-07 WETH
  for:
  - what
- id: b-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  is: '62789320000000000000000'
  says: the wallet holds 62,789.3 LINK
  for:
  - what
- id: b-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  is: '114953100000000000000000'
  says: the wallet holds 114,953 UNI
  for:
  - what
- id: b-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  is: '2000100000000000000000'
  says: the wallet holds 2,000.1 AAVE
  for:
  - what
- id: b-paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  is: '236840000000000000000'
  says: the wallet holds 236.84 PAXG
  for:
  - what
- id: b-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc82abe4dfa94b9b5453d31274fb7500459a0d12d'
  is: '100000000000000000'
  says: the wallet holds 0.1 ARB
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c82abe4d-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Multisig with six fixed owners locks its funds once four move to real code. Payouts need ECDSA signatures
    of three of its six fixed owners. An owner with real code cannot sign; once four do, funds lock. It holds about
    8,480 ETH, 114,953 UNI, 62,789 LINK, 2,000 AAVE, 237 PAXG, 0.1 ARB and dust WETH. Before a fourth owner moves
    its account to real code, have three owners sign the funds over to a wallet INFORMATIONAL PQ-17 (confirmed),
    moved from the old unrated entry. Refuter agreed.'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: The named executor, or any sender when the executor is zero, can have each of the three signing owners' wallets vouch before execute in the same transaction."
related: []
---

## What happens

Payouts need ECDSA signatures of three of its six fixed owners. An owner with real code cannot sign; once four do, funds lock. It holds about 8,480 ETH, 114,953 UNI, 62,789 LINK, 2,000 AAVE, 237 PAXG, 0.1 ARB and dust WETH.

## Evidence

- [execute](https://etherscan.io/address/0xc82abe4dfa94b9b5453d31274fb7500459a0d12d#code) recovers each signature with ecrecover and requires threshold owners; owners are set only at deployment.

## Reviewer notes

### Mechanism

execute (lines 82-124) requires at least threshold signatures, matches msg.sender only against the executor argument, builds the EIP-712 hash and calls validateSignatures (lines 60-80), which recovers each signature with ecrecover and requires owners in increasing order flagged in isOwner. Owners and threshold are written only in the constructor (lines 40-58); no function changes them and the contract is not a proxy. A recovered address with real code returns nothing under EIP-8151, so that owner stops counting.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a direct approval for an owner: none in the source.
- Ruled out: a way to replace owners or upgrade: the only state write after deployment is the nonce.
- Ruled out: owners already with code: none at the block.
- Ruled out: breaks by itself (gas): ecrecover forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
