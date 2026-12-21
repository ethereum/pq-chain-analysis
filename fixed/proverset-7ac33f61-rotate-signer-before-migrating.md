---
id: proverset-7ac33f61-rotate-signer-before-migrating
format: 2
title: Enabled provers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Looks up the recovered address; an enabled prover must be replaced before its account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ac33f611c8db4fe7ca9f4b85b16635c3aa8f7d8'
  name: ProverSet
  code: verified
  code_url: https://etherscan.io/address/0x7efc4f401f7d89375219f62b0985d059263bb549#code
  proxy_of: '0x7efc4f401f7d89375219f62b0985d059263bb549'
  copies: 2
  family: b602d2110100d2b506f9ccf48dcde7cd
  upgradeable: 'yes'
  admin: '0xdbaaa3712a6bb19dbdc6913b57bbef2e75d2d52f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Enable a replacement prover with enableProver and disable the old one before its account takes real code.
evidence_level: source
checks:
- id: fn
  source: '0x7efc4f401f7d89375219f62b0985d059263bb549'
  file: contracts/layer1/provers/ProverSet.sol
  lines:
  - 164
  - 176
  has: function isValidSignature(
  says: 'the whole isValidSignature function: recovery with ECDSA then the isProver lookup, no call to the prover''s
    code'
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  source: '0x7efc4f401f7d89375219f62b0985d059263bb549'
  file: contracts/layer1/provers/ProverSet.sol
  lines:
  - 172
  - 173
  has: isProver[recovered]
  says: the recovered address is looked up in isProver
  for:
  - evidence-1
  - justification
  - what
- id: enable
  source: '0x7efc4f401f7d89375219f62b0985d059263bb549'
  file: contracts/layer1/provers/ProverSet.sol
  lines:
  - 75
  - 80
  has: function enableProver(address _prover, bool _isProver) external onlyAuthorized {
  says: enableProver sets isProver and carries onlyAuthorized
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x7efc4f401f7d89375219f62b0985d059263bb549'
  file: contracts/layer1/provers/ProverSet.sol
  lines:
  - 36
  - 42
  has: msg.sender == admin ||
  says: onlyAuthorized first tests the caller against admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0x7ac33f611c8db4fe7ca9f4b85b16635c3aa8f7d8'
  fn: admin()(address)
  is: '0xD6BB6847D2E976f146Dc6f07911acc745C605cbF'
  says: admin reads this address
  for:
  - action
  - what
- id: admin-code
  code: '0xd6bb6847d2e976f146dc6f07911acc745c605cbf'
  is: empty
  says: the admin address has no code
  for:
  - action
  - what
- id: holder-log
  logs: '0x7ac33f611c8db4fe7ca9f4b85b16635c3aa8f7d8'
  topic: '0x9f0c7298008bc8a24d3717fb47d215e91deb098d3486d802bf98cf6d177633a7'
  topics:
  - '0x000000000000000000000000dbaaa3712a6bb19dbdc6913b57bbef2e75d2d52f'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: 21087461
  to: 21087461
  min: 1
  says: ProverEnabled for this account with enabled = true in block 21,087,461
  for:
  - what
- id: holder-is
  call: '0x7ac33f611c8db4fe7ca9f4b85b16635c3aa8f7d8'
  fn: isProver(address)(bool)
  args:
  - '0xdbaaa3712a6bb19dbdc6913b57bbef2e75d2d52f'
  is: 'true'
  says: that account is an enabled prover at the block
  for:
  - what
- id: holder-code
  code: '0xdbaaa3712a6bb19dbdc6913b57bbef2e75d2d52f'
  is: empty
  says: that account has no code
  for:
  - what
- id: holder-nonce
  nonce: '0xdbaaa3712a6bb19dbdc6913b57bbef2e75d2d52f'
  is: 390
  says: that account has sent 390 transactions
  for:
  - what
- id: accept
  call: '0x7ac33f611c8db4fe7ca9f4b85b16635c3aa8f7d8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000beef'
  - '0x1b3c4d299030e0ba57c0157a9c044ae10a788ac42feb67ef772ad3e9c64ddf9f65397e63ab9623014448bb1f623bd23e1f5549bdcff9f527fa87d335c2cc45091c'
  is: '0x1626ba7e'
  override:
    '0x7ac33f611c8db4fe7ca9f4b85b16635c3aa8f7d8':
      stateDiff:
        '0x0950114818c148033734f1d3986ce43628e73370f82c07a55eb68fcb582b777f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a valid ECDSA signature of a throwaway key whose isProver is set returns the ERC-1271 magic value
  for:
  - what
- id: reject
  call: '0x7ac33f611c8db4fe7ca9f4b85b16635c3aa8f7d8'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x000000000000000000000000000000000000000000000000000000000000beef'
  - '0x1b3c4d299030e0ba57c0157a9c044ae10a788ac42feb67ef772ad3e9c64ddf9f65397e63ab9623014448bb1f623bd23e1f5549bdcff9f527fa87d335c2cc45091c'
  is: '0x00000000'
  says: the same signature without isProver set returns zero
  for:
  - notes
- id: name
  source: '0x7efc4f401f7d89375219f62b0985d059263bb549'
  file: contracts/layer1/provers/ProverSet.sol
  line: 21
  has: contract ProverSet is EssentialContract, IERC1271 {
  says: the contract's name
  for:
  - name
- id: impl-slot
  storage: '0x7ac33f611c8db4fe7ca9f4b85b16635c3aa8f7d8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007efc4f401f7d89375219f62b0985d059263bb549'
  says: the proxy's implementation slot names this implementation
  for:
  - proxy_of
- id: upgrade
  source: '0x7efc4f401f7d89375219f62b0985d059263bb549'
  file: contracts/shared/common/EssentialContract.sol
  line: 149
  has: function _authorizeUpgrade(address) internal virtual override onlyOwner { }
  says: the implementation can authorize an upgrade, guarded by the owner
  for:
  - upgradeable
- id: owner
  call: '0x7ac33f611c8db4fe7ca9f4b85b16635c3aa8f7d8'
  fn: owner()(address)
  is: '0xdBAaA3712a6bB19DBDc6913b57bbef2e75d2d52f'
  says: owner reads this address
  for:
  - admin
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x7ac33f61, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Looks up the recovered address; an enabled prover must be replaced before
    its account takes real code.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fn and lookup read the whole isValidSignature (ECDSA then isProver); accept/reject differ only in isProver; enable, guard, admin-code and holder-* back the rest."
  claims: "f515c97857cb92075c22184c7ae3160feb2c42bf0a40747f647f4b9b7f3923a0"
related: []
---

## What happens

isValidSignature recovers the signer with ECDSA and returns the ERC-1271 magic value when that address is an enabled prover. It does not call the prover's own code. enableProver accepts the admin address, which has no code; the enabled prover read has no code and has sent transactions.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x7efc4f401f7d89375219f62b0985d059263bb549#code) recovers with ECDSA and checks isProver of the recovered address.
- [enableProver](https://etherscan.io/address/0x7efc4f401f7d89375219f62b0985d059263bb549#code) is guarded by onlyAuthorized, which accepts the admin address.

## Reviewer notes

### Mechanism

fn reads the whole isValidSignature body: it recovers with ECDSA and returns the magic value only through the isProver lookup (lookup). accept and reject differ only in isProver of a throwaway signer: accepted with it set, 0x00000000 without. enable and guard show enableProver behind onlyAuthorized, whose first test is msg.sender == admin; admin and admin-code read that address, an account with no code. holder-log, holder-is, holder-code and holder-nonce read one enabled prover.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch for provers with code: fn covers the whole function and has none.
- Ruled out: A pause modifier on isValidSignature: fn covers the whole header and body.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
