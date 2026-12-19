---
id: plutoavatardelegator-66decab9-rotate-signer-before-migrating
format: 2
title: Signing key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signature counts only if it recovers to the stored signer; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  name: PlutoAvatarDelegator
  code: verified
  code_url: https://etherscan.io/address/0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb#code
  proxy_of: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  copies: 2
  family: f39e14c60c1b284c91ba8178bbd92aa2
  upgradeable: 'yes'
  admin: '0x130a174c9fca794a9d42013cf7d5fbf5da762f82'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setDesignatedSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  file: contracts/PlutoAvatarDelegator.sol
  has: contract PlutoAvatarDelegator is
  says: the contract is named PlutoAvatarDelegator
  line: 13
  for:
  - name
- id: mint
  source: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  file: contracts/PlutoAvatarDelegator.sol
  has: function payAndMintTokens(
  says: payAndMintTokens is a function of this contract
  line: 223
  for:
  - what
- id: mintcall
  source: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  file: contracts/PlutoAvatarDelegator.sol
  has: validateSignature(signature, msg.sender);
  says: payAndMintTokens calls validateSignature
  line: 235
  for:
  - what
- id: valid
  source: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  file: contracts/utils/whitelistWizard.sol
  has: isValidSignature(_signature, _caller);
  says: validateSignature calls isValidSignature
  lines:
  - 127
  - 134
  for:
  - what
- id: compare
  source: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  file: contracts/utils/whitelistWizard.sol
  has: if (getSigner(_signature) != designatedSigner) {
  says: isValidSignature reverts unless the recovered address equals the stored signer
  lines:
  - 96
  - 102
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  file: contracts/utils/whitelistWizard.sol
  has: ECDSAUpgradeable.recover(digest, _whitelist.signature)
  says: the signature is recovered with ECDSAUpgradeable.recover
  lines:
  - 84
  - 89
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  file: contracts/PlutoAvatarDelegator.sol
  has: function setDesignatedSigner(address _designatedSigner) external onlyOwner {
  says: the owner can replace the stored signer
  line: 472
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supplyline
  source: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  file: contracts/PlutoAvatarDelegator.sol
  has: maxTotalSupply >= mintAmount
  says: payAndMintTokens requires maxTotalSupply to be at least mintAmount
  lines:
  - 230
  - 233
  for:
  - what
- id: windows
  source: '0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  file: contracts/PlutoAvatarDelegator.sol
  has: MBC.endTime >= block.timestamp
  says: each sale window requires its end time at or after block.timestamp
  lines:
  - 307
  - 388
  for:
  - what
- id: signer
  call: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  fn: designatedSigner()(address)
  is: '0x719180577fa61807c75dc800a9345c5b393c7e1e'
  says: the stored signer
  for:
  - what
- id: scode
  code: '0x719180577fa61807c75dc800a9345c5b393c7e1e'
  is: empty
  says: the stored signer's account holds no code
  for:
  - what
- id: snonce
  nonce: '0x719180577fa61807c75dc800a9345c5b393c7e1e'
  is: 0
  says: the stored signer's account has sent no transaction
  for:
  - what
- id: owner
  call: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  fn: owner()(address)
  is: '0x537ea7db2c0b1dcc8d276d34100a94225e9ce40d'
  says: the owner address
  for:
  - action
  - justification
  - what
- id: ocode
  code: '0x537ea7db2c0b1dcc8d276d34100a94225e9ce40d'
  is: empty
  says: the owner's account holds no code
  for:
  - action
- id: supply
  call: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  fn: maxTotalSupply()(uint256)
  is: '0'
  says: maxTotalSupply reads 0
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: block time at the pinned block
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  is: '0'
  says: the ETH balance reads 0
  for:
  - notes
- id: impl
  storage: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb'
  says: the EIP-1967 implementation slot holds the implementation
  for:
  - notes
- id: admin
  storage: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000130a174c9fca794a9d42013cf7d5fbf5da762f82'
  says: the EIP-1967 admin slot holds the admin
  for:
  - notes
- id: win-mbc
  call: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  fn: MBC()(uint256,uint256)
  is:
  - 1689213600
  - 1689256800
  says: the MBC sale window start and end times
  for:
  - what
- id: win-investors
  call: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  fn: Investors()(uint256,uint256)
  is:
  - 1689213600
  - 1689256800
  says: the Investors sale window start and end times
  for:
  - what
- id: win-guaranteed
  call: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  fn: Guaranteed()(uint256,uint256)
  is:
  - 1689285300
  - 1689309000
  says: the Guaranteed sale window start and end times
  for:
  - what
- id: win-fcfs
  call: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  fn: FCFS()(uint256,uint256)
  is:
  - 1689309000
  - 1689312600
  says: the FCFS sale window start and end times
  for:
  - what
- id: win-public
  call: '0x66decab9413f50e6d8476ecd6fccc2ab4a5d08ef'
  fn: Public()(uint256,uint256)
  is:
  - 1689312600
  - 1789312600
  says: the Public sale window start and end times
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
- who: r-0x66decab9, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signature counts only if it recovers to the stored signer; the owner can
    replace that key first.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a read check; the signed path is shown closed from guards read (maxTotalSupply 0, all five sale end times before block time 1794969479)."
  claims: "af2d344f6ccac8fd832aad14f135b4809d4b04e2b9c5d1164651bc3aec8beeba"
related: []
---

## What happens

payAndMintTokens needs a signature that recovers to the stored signer. The stored signer is an address with no code that has sent no transaction. maxTotalSupply reads 0 and all five sale end times are before the block time. The owner can replace the signer.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb#code) reverts unless the recovered address equals the stored signer.
- [setDesignatedSigner](https://etherscan.io/address/0x6e69fc4aeb61cd10b0d3c6967111bc9dd83c53fb#code) is owner-only and replaces the signer.

## Reviewer notes

### Mechanism

Checks compare, ecdsa: the recovered address must equal the stored signer. Check setter: the owner replaces it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
