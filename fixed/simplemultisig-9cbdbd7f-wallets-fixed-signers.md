---
id: simplemultisig-9cbdbd7f-wallets-fixed-signers
format: 2
title: Multisig with five fixed owners locks its funds once three move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; three owners can first sign the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  name: SimpleMultiSig
  code: verified
  code_url: https://etherscan.io/address/0x9cbdbd7fa768ad6e9546ff57238722fa9b925329#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 27998622
  basis: held
activity: {}
impact: funds-locked
action: Before a third owner moves its account to real code, have three owners sign the funds over to a wallet whose
  owners can change.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  file: source/SimpleMultiSig-v2.0.1.sol
  line: 71
  has: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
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
  source: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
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
  source: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  file: source/SimpleMultiSig-v2.0.1.sol
  lines:
  - 98
  - 100
  has: if (executor != msg.sender && executor != address(0)) {
  says: the caller is only matched against the executor argument; it never replaces a signature
  for:
  - what
- id: immut
  source: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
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
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: threshold()(uint256)
  is: 3
  says: three owner signatures are needed
  for:
  - action
  - justification
  - what
- id: noextra
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 5
  reverts: true
  says: the wallet has five owners
  for:
  - action
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '4269794731627585678847'
  says: the wallet's ETH
  for:
  - what
- id: no1271
  selector: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the wallet never asks an owner through ERC-1271
  for:
  - what
- id: o0
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x1c2d661d959d952048c0b7aa5841cedaf4f4bdcb'
  says: owner 0
  for:
  - action
  - what
- id: c0
  code: '0x1c2d661d959d952048c0b7aa5841cedaf4f4bdcb'
  is: empty
  says: owner 0 has no code
  for:
  - justification
  - what
- id: o1
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x3bfde25b0f39a15a4e2bcb61eac2a1c97b4842cd'
  says: owner 1
  for:
  - action
  - what
- id: c1
  code: '0x3bfde25b0f39a15a4e2bcb61eac2a1c97b4842cd'
  is: empty
  says: owner 1 has no code
  for:
  - justification
  - what
- id: o2
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0xba7d68f3aed42268bd3339af17a9d067866ec087'
  says: owner 2
  for:
  - action
  - what
- id: c2
  code: '0xba7d68f3aed42268bd3339af17a9d067866ec087'
  is: empty
  says: owner 2 has no code
  for:
  - justification
  - what
- id: o3
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  is: '0xda80812a37a78ec3e462d183029024a838937a23'
  says: owner 3
  for:
  - action
  - what
- id: c3
  code: '0xda80812a37a78ec3e462d183029024a838937a23'
  is: empty
  says: owner 3 has no code
  for:
  - justification
  - what
- id: o4
  call: '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  fn: ownersArr(uint256)(address)
  args:
  - 4
  is: '0xf083e8c8a561ee373bcc90dab52446e69ad905df'
  says: owner 4
  for:
  - action
  - what
- id: c4
  code: '0xf083e8c8a561ee373bcc90dab52446e69ad905df'
  is: empty
  says: owner 4 has no code
  for:
  - justification
  - what
- id: b-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '4432645370394'
  says: the wallet holds 4.43265e+06 USDT
  for:
  - what
- id: b-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '4457537947753'
  says: the wallet holds 4.45754e+06 USDC
  for:
  - what
- id: b-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '100000000000'
  says: the wallet holds 1e-07 WETH
  for:
  - what
- id: b-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '132989000'
  says: the wallet holds 1.32989 WBTC
  for:
  - what
- id: b-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '115385419678890000236839'
  says: the wallet holds 115,385 LINK
  for:
  - what
- id: b-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '112413444101490000000000'
  says: the wallet holds 112,413 UNI
  for:
  - what
- id: b-aave
  call: '0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '4659188736670000000000'
  says: the wallet holds 4,659.19 AAVE
  for:
  - what
- id: b-mkr
  call: '0x9f8f72aa9304c8b593d555f12ef6589cc3a579a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '1850648431318'
  says: the wallet holds 1.85065e-06 MKR
  for:
  - what
- id: b-tusd
  call: '0x0000000000085d4780b73119b644ae5ecd22b376'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '100000000000000'
  says: the wallet holds 0.0001 TUSD
  for:
  - what
- id: b-paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '1407959900000000000000'
  says: the wallet holds 1,407.96 PAXG
  for:
  - what
- id: b-rlusd
  call: '0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '3821396969187326080420053'
  says: the wallet holds 3.8214e+06 RLUSD
  for:
  - what
- id: b-arb
  call: '0xb50721bcf8d664c30412cfbc6cf7a15145234ad1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cbdbd7fa768ad6e9546ff57238722fa9b925329'
  is: '2461610000000000000000'
  says: the wallet holds 2,461.61 ARB
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9cbdbd7f-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Multisig with five fixed owners locks its funds once three move to real code. Payouts need ECDSA
    signatures of three of its five fixed owners. An owner with real code cannot sign; once three do, funds lock.
    It holds about 4,270 ETH, 4.46M USDC, 4.43M USDT, 3.82M RLUSD, 1,408 PAXG, 115k LINK, 112k UNI, 4,659 AAVE,
    2,462 ARB, 1.33 WBTC and dust WETH, MKR and TUSD. Before a third owner moves its account to real code, have
    three owners sign the funds over to a wallet whose INFORMATIONAL PQ-17 (confirmed), moved from the old unrated
    entry. Refuter agreed.'
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: The named executor, or any sender when the executor is zero, can have each of the three signing owners' wallets vouch before execute in the same transaction."
related: []
---

## What happens

Payouts need ECDSA signatures of three of its five fixed owners. An owner with real code cannot sign; once three do, funds lock. It holds about 4,270 ETH, 4.46M USDC, 4.43M USDT, 3.82M RLUSD, 1,408 PAXG, 115k LINK, 112k UNI, 4,659 AAVE, 2,462 ARB, 1.33 WBTC and dust WETH, MKR and TUSD.

## Evidence

- [execute](https://etherscan.io/address/0x9cbdbd7fa768ad6e9546ff57238722fa9b925329#code) recovers each signature with ecrecover and requires threshold owners; owners are set only at deployment.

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
