---
id: swaperc1155mcuaeupgradeable-4fa3712b-rotate-signer-before-migrating
format: 2
title: Claim signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The stored signer has no code and its owner can replace it; nothing breaks unless that signer takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fa3712b439519b13ec32f89f0df0c4827329c0b'
  name: SwapERC1155MCUAEUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31#code
  proxy_of: '0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31'
  copies: 2
  family: 59aad388ffa0b12b3f896a87932be5dc
  upgradeable: 'yes'
  admin: '0x7407a2c5ace8179aa432dec53bc141ad3d21abb8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the trusted signer with updateTrustedSignerAddress before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31'
  file: contracts/mc-uae-nft/SwapERC1155MCUAEUpgradeable.sol
  line: 14
  has: contract SwapERC1155MCUAEUpgradeable is
  says: the implementation's contract declaration
  for:
  - name
- id: claim-fn
  source: '0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31'
  file: contracts/mc-uae-nft/SwapERC1155MCUAEUpgradeable.sol
  line: 142
  has: function claimBatch(
  says: the signed function's header
  for:
  - what
- id: claim-recover
  source: '0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31'
  file: contracts/mc-uae-nft/SwapERC1155MCUAEUpgradeable.sol
  line: 158
  has: address signer = hash.toEthSignedMessageHash().recover(signature_);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: claim-compare
  source: '0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31'
  file: contracts/mc-uae-nft/SwapERC1155MCUAEUpgradeable.sol
  line: 159
  has: require(signer == _trustedSignerAddress,
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - what
- id: claim-body
  source: '0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31'
  file: contracts/mc-uae-nft/SwapERC1155MCUAEUpgradeable.sol
  lines:
  - 142
  - 173
  has: recover(signature_)
  says: the whole claimBatch body, with its guards
  for:
  - what
- id: rotate-src
  source: '0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31'
  file: contracts/mc-uae-nft/SwapERC1155MCUAEUpgradeable.sol
  line: 183
  has: function updateTrustedSignerAddress(address trustedSignerAddress_) external virtual onlyOwner {
  says: the setter carries the onlyOwner modifier
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x4fa3712b439519b13ec32f89f0df0c4827329c0b'
  fn: trustedSignerAddress()(address)
  is: '0x362dd7315035cc74b671e6e72296afed27c89206'
  says: the stored signer at the block
  for:
  - justification
  - what
- id: signer-code
  code: '0x362dd7315035cc74b671e6e72296afed27c89206'
  is: empty
  says: the signer account holds no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x362dd7315035cc74b671e6e72296afed27c89206'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: unpaused
  call: '0x4fa3712b439519b13ec32f89f0df0c4827329c0b'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: owner
  call: '0x4fa3712b439519b13ec32f89f0df0c4827329c0b'
  fn: owner()(address)
  is: '0x62d6df500a243840c07df1c016c062d3ec9d5a22'
  says: the owner at the block
  for:
  - action
  - justification
- id: rotate-guard
  call: '0x4fa3712b439519b13ec32f89f0df0c4827329c0b'
  data: '0xa3a9ac11000000000000000000000000362dd7315035cc74b671e6e72296afed27c89206'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: the setter refuses a caller that is not the owner
  for:
  - action
  - evidence-2
  - justification
- id: rotate-ok
  call: '0x4fa3712b439519b13ec32f89f0df0c4827329c0b'
  data: '0xa3a9ac11000000000000000000000000362dd7315035cc74b671e6e72296afed27c89206'
  from: '0x62d6df500a243840c07df1c016c062d3ec9d5a22'
  reverts: false
  says: the same call from the owner does not revert
  for:
  - action
  - evidence-2
- id: erc1271
  bytecode: '0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31'
  has: '0x1626ba7e'
  absent: true
  says: the implementation has no 1626ba7e selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x4fa3712b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer has no code and its owner can replace it; nothing breaks
    unless that signer takes real code. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed by a passing check: claimBatch lines 158-159 recover and compare with _trustedSignerAddress; signer 0x362d\u2026 has empty code and nonce 0; updateTrustedSignerAddress is onlyOwner (guard refuses a stranger, owner call does not revert); paused() false. Liveness of the claim path (maxBlockNumber_, _whitelistedTokens) is stated as an open question of a candidate, as rule 6 allows; severity INFORMATIONAL fits a migration notice with a live owner setter."
  claims: "84a18e70237a3f87e86a2c822cd092e21ba43e9a57a97d6da27799911a49a37f"
related: []
---

## What happens

claimBatch recovers its signature with ECDSA and requires the recovered address to equal the stored trusted signer. The stored signer is an address with no code that has sent no transaction. paused() reads false.

## Evidence

- [claimBatch](https://etherscan.io/address/0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31#code) recovers the signature and compares the recovered address with the stored signer.
- [updateTrustedSignerAddress](https://etherscan.io/address/0x9e033a58c61dc30479cd9b1b1d85ce31830b7f31#code) replaces the stored signer; a caller other than the owner is refused.

## Reviewer notes

### Mechanism

claim-body shows claimBatch recovering the signature (claim-recover) and comparing the recovered address with the stored signer (claim-compare). rotate-src shows the setter; rotate-guard and rotate-ok show the owner read by owner is the caller it accepts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271 shows the implementation's bytecode has no 1626ba7e selector; claim-body is the whole signed function.

### Questions

- claimBatch also requires block.number <= maxBlockNumber_, an argument the caller supplies, and an enabled token entry in a private mapping (_whitelistedTokens): neither is read here, so whether a claim can run is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
