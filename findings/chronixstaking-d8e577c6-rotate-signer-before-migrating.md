---
id: chronixstaking-d8e577c6-rotate-signer-before-migrating
format: 2
title: Deposit signer must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer account has no code and the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd8e577c6f71edb1819368ff4b8c9b38b2bd8e54d'
  name: ChronixStaking
  code: verified
  code_url: https://etherscan.io/address/0x4bf6386daeee0ca0ca3882b0ca4a4c6e7f081e7c#code
  proxy_of: '0x4bf6386daeee0ca0ca3882b0ca4a4c6e7f081e7c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1195a2d412dcdc109d794eb08fda6467bfc363fe'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSignerAddress before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x4bf6386daeee0ca0ca3882b0ca4a4c6e7f081e7c'
  file: contracts/ChronixStaking.sol
  line: 10
  has: contract ChronixStaking is Initializable
  says: the implementation's contract declaration
  for:
  - name
- id: impl-slot
  storage: '0xd8e577c6f71edb1819368ff4b8c9b38b2bd8e54d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004bf6386daeee0ca0ca3882b0ca4a4c6e7f081e7c'
  says: the address's implementation slot names this implementation
  for:
  - proxy_of
  - upgradeable
- id: admin-slot
  storage: '0xd8e577c6f71edb1819368ff4b8c9b38b2bd8e54d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000001195a2d412dcdc109d794eb08fda6467bfc363fe'
  says: the address's admin slot names the proxy admin
  for:
  - admin
  - upgradeable
- id: validate
  source: '0x4bf6386daeee0ca0ca3882b0ca4a4c6e7f081e7c'
  file: contracts/ChronixStaking.sol
  lines:
  - 238
  - 249
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: the whole _validateSignature body recovers with ECDSA and compares the result to signerAddress
  for:
  - evidence-1
  - what
- id: signer
  call: '0xd8e577c6f71edb1819368ff4b8c9b38b2bd8e54d'
  fn: signerAddress()(address)
  is: '0x605dfab9628e69053b2a21440b951d1953a47306'
  says: the stored signer address at the block
  for:
  - what
- id: signer-code
  code: '0x605dfab9628e69053b2a21440b951d1953a47306'
  is: empty
  says: the signer account holds no code
  for:
  - justification
  - what
- id: signer-nonce
  nonce: '0x605dfab9628e69053b2a21440b951d1953a47306'
  is: 0
  says: the signer account has sent no transactions
  for:
  - what
- id: setter
  source: '0x4bf6386daeee0ca0ca3882b0ca4a4c6e7f081e7c'
  file: contracts/ChronixStaking.sol
  lines:
  - 321
  - 323
  has: function updateSignerAddress(address _signer) public onlyOwner
  says: the signer setter is guarded by onlyOwner
  for:
  - action
- id: owner
  call: '0xd8e577c6f71edb1819368ff4b8c9b38b2bd8e54d'
  fn: owner()(address)
  is: '0xcf214c32bb1da5b49dd7ea80119b89a50f4c7e98'
  says: the owner the guard compares the caller with
  for:
  - justification
  - what
- id: rotate-guard
  call: '0xd8e577c6f71edb1819368ff4b8c9b38b2bd8e54d'
  fn: updateSignerAddress(address)
  args:
  - '0x605dfab9628e69053b2a21440b951d1953a47306'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a caller that is not the owner is refused
  for:
  - action
  - justification
  - what
- id: rotate-ok
  call: '0xd8e577c6f71edb1819368ff4b8c9b38b2bd8e54d'
  data: '0x8fa2a9f0000000000000000000000000605dfab9628e69053b2a21440b951d1953a47306'
  from: '0xcf214c32bb1da5b49dd7ea80119b89a50f4c7e98'
  reverts: false
  says: the same call from the owner passes
  for:
  - action
  - justification
  - what
- id: unpaused
  call: '0xd8e577c6f71edb1819368ff4b8c9b38b2bd8e54d'
  fn: depositPaused()(bool)
  is: false
  says: the deposit pause flag at the block
  for:
  - what
- id: launched
  call: '0xd8e577c6f71edb1819368ff4b8c9b38b2bd8e54d'
  fn: stakingLaunched()(bool)
  is: true
  says: the staking launched flag at the block
  for:
  - what
- id: deposit-gate
  source: '0x4bf6386daeee0ca0ca3882b0ca4a4c6e7f081e7c'
  file: contracts/ChronixStaking.sol
  lines:
  - 84
  - 85
  has: if (tokenTraits.length > 0 && contractType == ContractTypes.CRX) {
  says: deposit calls the signature check when token traits are passed for the first collection type
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xd8e577c6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer account has no code and the owner can replace it.; the refuter
    was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ECDSA recover compared to signerAddress (validate lines 238-249), signer 0x605d.. has no code and nonce 0, owner-only setter with a failing non-owner call and a passing owner call, depositPaused false, stakingLaunched true, deposit-gate lines 84-85."
  claims: "cdc82245b90454027d33794deb464a7f42a62ed38c03ca7f9406f4b1f1c5abb3"
related: []
---

## What happens

A deposit that passes token traits is checked with a signature recovered with ECDSA and compared to a stored signer address. The signer account has no code and has sent no transactions; the owner can replace it. The deposit pause flag reads false and staking launched reads true.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x4bf6386daeee0ca0ca3882b0ca4a4c6e7f081e7c#code) recovers the signer with ECDSA and compares it to the stored signer address.

## Reviewer notes

### Mechanism

validate and signer show the whole signature check; setter, owner-guard, rotate-guard, rotate-ok and owner show who can replace the signer; unpaused and launched read the deposit guards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: validate covers the whole signature check function, which has no other recovery branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
