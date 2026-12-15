---
id: movernft1v2-0769747d-signer-upgrade-only
format: 2
title: Claim signer key is set at setup and changes only by upgrade
status: confirmed
severity: INFORMATIONAL
justification: Signatures from the stored key stop counting if its account takes real code; only an upgrade replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  name: MoverNFT1v2
  code: verified
  code_url: https://etherscan.io/address/0xcf55b32955abece275cd67406e1da6815b33da71#code
  proxy_of: '0xcf55b32955abece275cd67406e1da6815b33da71'
  copies: 2
  family: f0d3558ba00a06b8a39ee48d6d97938c
  upgradeable: 'yes'
  admin: '0x9d2efa062ab5b3cef05ec569fa5f6d8044c03466'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the proxy admin upgrade to code with a new key before moving the stored key's account to real code.
evidence_level: source
checks:
- id: name
  source: '0xcf55b32955abece275cd67406e1da6815b33da71'
  file: MoverNFT1v2.sol
  line: 2247
  has: contract MoverNFT1v2 is Initializable
  says: the contract is named MoverNFT1v2
  for:
  - name
- id: claim
  source: '0xcf55b32955abece275cd67406e1da6815b33da71'
  file: MoverNFT1v2.sol
  line: 2379
  has: function claimNFTToAddress(address receiver, bytes memory sig) public {
  says: claimNFTToAddress takes a receiver and a signature
  for:
  - what
- id: ecdsa
  source: '0xcf55b32955abece275cd67406e1da6815b33da71'
  file: MoverNFT1v2.sol
  lines:
  - 2383
  - 2385
  has: require(signer == _custodian, "wrong signature");
  says: the recovered signer must equal the stored key
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcf55b32955abece275cd67406e1da6815b33da71'
  file: MoverNFT1v2.sol
  lines:
  - 2459
  - 2476
  has: return ecrecover(message, v, r, s);
  says: the recovery function returns ecrecover's result
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0xcf55b32955abece275cd67406e1da6815b33da71'
  file: MoverNFT1v2.sol
  lines:
  - 2253
  - 2256
  has: _custodian = custodian;
  says: initialize stores the key
  for:
  - justification
  - what
- id: upgrade
  source: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  file: AdminUpgradeabilityProxy.sol
  line: 405
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's upgradeTo is for the admin
  for:
  - action
  - justification
  - upgradeable
- id: implslot
  storage: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cf55b32955abece275cd67406e1da6815b33da71'
  says: the implementation slot holds the implementation address
  for:
  - proxy_of
- id: adminslot
  storage: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000009d2efa062ab5b3cef05ec569fa5f6d8044c03466'
  says: the admin slot holds the admin address
  for:
  - action
  - admin
  - upgradeable
- id: key
  storage: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  slot: '0x1f5'
  is: '0x0000000000000000000000004c18d1af4261dbb9e497e3dd883024e5eb51272b'
  says: the storage slot holding the stored key reads this address
  for:
  - what
- id: keycode
  code: '0x4c18d1af4261dbb9e497e3dd883024e5eb51272b'
  is: empty
  says: the stored key's account holds no code
  for:
  - what
- id: keynonce
  nonce: '0x4c18d1af4261dbb9e497e3dd883024e5eb51272b'
  min: 1102
  says: the stored key's account has sent transactions
  for:
  - what
- id: limit
  call: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  fn: _claimLimit()(uint256)
  is: 5341
  says: the claim limit
  for:
  - what
- id: claimed
  call: '0x0769747d4cac06bc2320e0bb1efb31d53fa0aaa1'
  fn: _totalClaimed()(uint256)
  is: 75
  says: the claims so far
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews: []
related: []
---

## What happens

Claims mint an NFT when the signature recovers to the stored key. The stored key is set in initialize. Its account holds no code and has sent transactions. The claim limit reads 5341 and 75 are claimed.

## Evidence

- [claimNFTToAddress](https://etherscan.io/address/0xcf55b32955abece275cd67406e1da6815b33da71#code) requires the recovered signer to equal the stored key.

## Reviewer notes

### Mechanism

claim: claimNFTToAddress. ecdsa: it requires the recovered signer to equal the stored key. recover: the recovery returns the precompile's result directly. init: initialize stores the key. upgrade: the proxy's upgradeTo is for the admin only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: the recovery function (recover) returns ecrecover's result with nothing else in its body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
