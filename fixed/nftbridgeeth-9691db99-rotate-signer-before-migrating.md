---
id: nftbridgeeth-9691db99-rotate-signer-before-migrating
format: 2
title: Signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures of a stored signer stop counting once its account takes real code; its owner can replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9691db99ffd860be9ce3c92ca782255f1dbe2ac4'
  name: NFTBridgeETH
  code: verified
  code_url: https://etherscan.io/address/0x115d10855b7a0a6b578f7712495fc48d530f2ac7#code
  proxy_of: '0x115d10855b7a0a6b578f7712495fc48d530f2ac7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1fd2d95b4033f48e0806b0fbc6cfa549a681c22a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x115d10855b7a0a6b578f7712495fc48d530f2ac7'
  file: contracts/nft/NFTBridgeETH.sol
  line: 15
  has: contract NFTBridgeETH is
  says: the implementation contract is named NFTBridgeETH
  for:
  - name
- id: impl
  storage: '0x9691db99ffd860be9ce3c92ca782255f1dbe2ac4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000115d10855b7a0a6b578f7712495fc48d530f2ac7'
  says: the proxy's implementation slot holds the implementation address
  for:
  - proxy_of
- id: upg
  source: '0x9691db99ffd860be9ce3c92ca782255f1dbe2ac4'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy has an admin-only upgradeTo
  for:
  - upgradeable
- id: startsig
  source: '0x115d10855b7a0a6b578f7712495fc48d530f2ac7'
  file: contracts/nft/NFTBridgeETH.sol
  line: 66
  has: require(_isSignatureValid(signature, keccak256(abi.encode(migration))), "Signature error");
  says: start requires a valid signature
  for:
  - evidence-1
  - what
- id: valid
  source: '0x115d10855b7a0a6b578f7712495fc48d530f2ac7'
  file: contracts/nft/NFTBridgeETH.sol
  lines:
  - 83
  - 88
  has: ECDSAUpgradeable.recover(ECDSAUpgradeable.toEthSignedMessageHash(dataHash), signature) == signer;
  says: the whole check function compares the ECDSA recovery with the stored signer and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x115d10855b7a0a6b578f7712495fc48d530f2ac7'
  file: contracts/nft/NFTBridgeETH.sol
  line: 87
  has: ECDSAUpgradeable.recover(
  says: the signer is recovered with ECDSA
  for:
  - justification
  - what
- id: signer
  call: '0x9691db99ffd860be9ce3c92ca782255f1dbe2ac4'
  fn: signer()(address)
  args: []
  is: '0xa9fe06f4e2728b60e6f797d06decbac0b573a0e0'
  says: the stored signer reads this address
  for:
  - what
- id: setter
  source: '0x115d10855b7a0a6b578f7712495fc48d530f2ac7'
  file: contracts/nft/NFTBridgeETH.sol
  line: 31
  has: function setSigner(address signer_) public onlyOwner {
  says: setSigner replaces the signer and is owner-only
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x9691db99ffd860be9ce3c92ca782255f1dbe2ac4'
  fn: owner()(address)
  args: []
  is: '0x15b9e4debf6ea46692f00a580f43a09573b1ed4e'
  says: the owner reads this address
  for:
  - action
  - justification
  - what
- id: scode
  code: '0xa9fe06f4e2728b60e6f797d06decbac0b573a0e0'
  is: empty
  says: the signer account holds no code
  for:
  - what
- id: snonce
  nonce: '0xa9fe06f4e2728b60e6f797d06decbac0b573a0e0'
  is: 0
  says: the signer account has sent no transaction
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
reviews:
- who: r-0x9691db99, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures of a stored signer stop counting once its account takes real
    code; its owner can replace it.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: start (NFTBridgeETH.sol:66) needs _isSignatureValid, whose whole body (83-88) is ECDSA recover == signer; setSigner (31) is onlyOwner; signer 0xa9fe..a0e0 has no code, nonce 0."
  claims: "bf124e31b1cb499ee26af141429c7f5e28b90b763c73ee1d8dfc0e4d2c7784e0"
related: []
---

## What happens

The signed start function accepts a signature only if ECDSA recovery returns the stored signer. An account that takes real code stops being recovered. The owner-only setSigner replaces the signer. The signer account holds no code and has sent no transaction.

## Evidence

- [start](https://etherscan.io/address/0x115d10855b7a0a6b578f7712495fc48d530f2ac7#code) requires a signature whose ECDSA recovery equals the stored signer.

## Reviewer notes

### Mechanism

startsig requires the signature check; valid compares the ECDSA recovery with the stored signer; signer reads the stored signer through the proxy; setter and owner show who replaces it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: valid covers the whole check function and has only the ECDSA recovery compared with the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
