---
id: issuetokendistributionmanager-6b46b54b-rotate-signer-before-migrating
format: 2
title: Registrar signer accounts must be replaced before taking real code
status: candidate
severity: INFORMATIONAL
justification: A signature is accepted while its signer is a plain Registrar account; two are read.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b46b54bb95025c6aaa8be33d89cb0f99ab8f12f'
  name: IssueTokenDistributionManager
  code: verified
  code_url: https://etherscan.io/address/0xc2f179bc8d8cca01b784e873f31021345c7efc05#code
  proxy_of: '0xc2f179bc8d8cca01b784e873f31021345c7efc05'
  copies: 3
  family: 572ae318d7f983182966071cd3158618
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xc2f179bc8d8cca01b784e873f31021345c7efc05'
  file: contracts/IssueTokenDistributionManager.sol
  says: the code the clone runs declares the contract name IssueTokenDistributionManager
  has: contract IssueTokenDistributionManager is ExecutivePeerTreasury
  line: 299
  for:
  - name
- id: clone
  bytecode: '0x6b46b54bb95025c6aaa8be33d89cb0f99ab8f12f'
  has: 363d3d373d3d3d363d73c2f179bc8d8cca01b784e873f31021345c7efc055af43d82803e903d91602b57fd5bf3
  says: the address is a minimal clone of the contract at the implementation address
  for:
  - name
- id: slot1967
  storage: '0x6b46b54bb95025c6aaa8be33d89cb0f99ab8f12f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty, so the clone has no upgrade slot
  for:
  - notes
- id: adminslot
  storage: '0x6b46b54bb95025c6aaa8be33d89cb0f99ab8f12f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: header
  source: '0xc2f179bc8d8cca01b784e873f31021345c7efc05'
  file: contracts/IssueTokenDistributionManager.sol
  says: the signed function header
  has: function addReferrerEmailHashAsExpander(
  line: 1875
  for:
  - what
- id: recover
  source: '0xc2f179bc8d8cca01b784e873f31021345c7efc05'
  file: contracts/IssueTokenDistributionManager.sol
  says: the signature is recovered with ecrecover
  has: address signer = ecrecover(ethHash, v, r, s);
  line: 1917
  for:
  - evidence-1
  - justification
  - what
- id: admin
  source: '0xc2f179bc8d8cca01b784e873f31021345c7efc05'
  file: contracts/IssueTokenDistributionManager.sol
  says: the recovered address must be a Registrar admin at the controller
  has: isPlatformAdmin(signer, KECCAK_REGISTRAR)
  line: 1922
  for:
  - evidence-1
  - justification
  - what
- id: expiry
  source: '0xc2f179bc8d8cca01b784e873f31021345c7efc05'
  file: contracts/IssueTokenDistributionManager.sol
  says: the call reverts after the expiry
  has: if (block.timestamp > expiry) revert();
  line: 1881
  for:
  - notes
- id: hashgate
  source: '0xc2f179bc8d8cca01b784e873f31021345c7efc05'
  file: contracts/IssueTokenDistributionManager.sol
  says: the call reverts unless the sale manager reports the hash active
  has: isReferrerEmailHashActive(expanderCommitHash)
  line: 1889
  for:
  - notes
- id: ctrl
  call: '0x6b46b54bb95025c6aaa8be33d89cb0f99ab8f12f'
  fn: peerTreasuryController()(address)
  is: '0xba3d5f87eb1b0bf2a217111e89e76cb0a861ec13'
  says: the clone's controller address
  for:
  - notes
- id: sm
  call: '0x6b46b54bb95025c6aaa8be33d89cb0f99ab8f12f'
  fn: saleManager()(address)
  is: '0x1d3f378cd82eaf25857d6293d4d1da5fe0a01157'
  says: the clone's sale manager address
  for:
  - notes
- id: reg1
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: isPlatformAdmin(address,bytes32)(bool)
  args:
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: true
  says: the first listed Registrar account is a Registrar admin
  for:
  - justification
  - what
- id: reg2
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: isPlatformAdmin(address,bytes32)(bool)
  args:
  - '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: true
  says: the second listed Registrar account is a Registrar admin
  for:
  - justification
  - what
- id: viactrl
  call: '0xba3d5f87eb1b0bf2a217111e89e76cb0a861ec13'
  fn: isPlatformAdmin(address,bytes32)(bool)
  args:
  - '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: true
  says: the clone's controller gives the same answer for the first account
  for:
  - notes
- id: count
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  fn: getEntityCount(bytes32)(uint256)
  args:
  - '0x237b4bd968dd8bab5e0d673abd9d0e0e6aead9d4d09d6535a789006d3bdc373f'
  is: 2
  says: two Registrar entries are counted
  for:
  - what
- id: code1
  code: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: empty
  says: the first Registrar account has no code
  for:
  - justification
  - what
- id: code2
  code: '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  is: empty
  says: the second Registrar account has no code
  for:
  - justification
  - what
- id: nonce1
  nonce: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  min: 1
  says: the first Registrar account has sent transactions
  for:
  - what
- id: nonce2
  nonce: '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  is: 0
  says: the second Registrar account has sent no transaction
  for:
  - what
- id: own
  call: '0x6b46b54bb95025c6aaa8be33d89cb0f99ab8f12f'
  data: '0xefe4cf6f1111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004139e61d0105639c2c606733fe7f8de884544fdfb61a76b141386cfd8aca4e0a0e68aa0c8e4f3500f38f2a2f68e3730f978a55b2457e57388ad22c6c3b72960eea1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x13eafb2eb779772c7103f211d15ee4160d69a5f4':
      stateDiff:
        '0x8f64826de5b4ee33064ac081e63c88396fdf578845258408fcbc6d4067531dfd': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x1d3f378cd82eaf25857d6293d4d1da5fe0a01157':
      code: '0x60015f5260205ff3'
  is: 0x
  says: with a throwaway key set as Registrar and a stub sale manager, its signature passes and the call returns
  for:
  - what
- id: other
  call: '0x6b46b54bb95025c6aaa8be33d89cb0f99ab8f12f'
  data: '0xefe4cf6f1111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000f48657000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004117a63b0601bb9d4486f634ec6a2af6789254dd306d280f1301390ed79aa73ff358917b0b48a1ed6ee22d3dd64d66fc98de6deee3ac2a9d97cce2aa8ddb5d5a861c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x13eafb2eb779772c7103f211d15ee4160d69a5f4':
      stateDiff:
        '0x8f64826de5b4ee33064ac081e63c88396fdf578845258408fcbc6d4067531dfd': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x1d3f378cd82eaf25857d6293d4d1da5fe0a01157':
      code: '0x60015f5260205ff3'
  reverts: true
  says: the same call with another key's signature reverts
  for:
  - what
- id: guardreg
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  data: '0xeaee5eaf00000000000000000000000000000000000000000000000000000000000000800000000000000000000000003e465255e16a12a28612cfdad70896d23bd3da7f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000952656769737472617200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017900000000000000000000000000000000000000000000000000000000000000'
  from: '0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a call to the controller function with selector 0xeaee5eaf from the first Registrar returns true
  for:
  - what
- id: guardstr
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  data: '0xeaee5eaf00000000000000000000000000000000000000000000000000000000000000800000000000000000000000003e465255e16a12a28612cfdad70896d23bd3da7f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000952656769737472617200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017900000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000a1'
  reverts: true
  says: the same call from a stranger reverts
  for:
  - what
- id: guardreg2
  call: '0x13eafb2eb779772c7103f211d15ee4160d69a5f4'
  data: '0xeaee5eaf00000000000000000000000000000000000000000000000000000000000000800000000000000000000000003e465255e16a12a28612cfdad70896d23bd3da7f00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000952656769737472617200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017900000000000000000000000000000000000000000000000000000000000000'
  from: '0x60c45e6db8d82a660cac6de8c90c603b1b174023'
  reverts: true
  says: the same call from the second Registrar account reverts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6b46b54b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A signature is accepted while its signer is a plain Registrar account; two
    are read. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover (1917) then isPlatformAdmin(signer, KECCAK_REGISTRAR) (1922); reg1/reg2/code1/code2/nonce1/nonce2, the own/other pair and guardreg/guardstr/guardreg2 back every sentence."
  claims: "b2f2cb4d5cdea33f3e3109b790b309b487fba198305debc3e0672c848eb90064"
related: []
---

## What happens

A call is accepted when its signature recovers to an address the controller lists as a Registrar admin. Two such addresses are read: neither has code, and one has sent transactions. The first can call a controller function that the second and a stranger cannot.

## Evidence

- [addReferrerEmailHashAsExpander](https://etherscan.io/address/0xc2f179bc8d8cca01b784e873f31021345c7efc05#code) recovers the signer with ecrecover and asks the controller if it is a Registrar admin.

## Reviewer notes

### Mechanism

recover and admin: the recovered address is passed to the controller's Registrar check. own and other: one signature changed, the call passes or reverts. guardreg, guardstr, guardreg2: who can call the controller function with selector 0xeaee5eaf.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: no check shows how the controller replaces a Registrar entry; the controller source is not read.

### Questions

- Does any expander hash read active on the sale manager, and does the controller function with selector 0xeaee5eaf add or replace Registrar entries? The sale manager lists no hashes to read, and the controller source is not read.
- Who else besides the first Registrar account can call that controller function?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
