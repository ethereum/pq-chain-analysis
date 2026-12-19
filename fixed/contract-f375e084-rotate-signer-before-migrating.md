---
id: contract-f375e084-rotate-signer-before-migrating
format: 2
title: Signed call has a verifier address that the owner can set
status: candidate
severity: INFORMATIONAL
justification: The owner can replace the verifier.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  code: bytecode
  code_url: https://etherscan.io/address/0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432#code
  proxy_of: '0x083126fa23002bf88c2236001e5775a97d14f99f'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa2fd5d5df00a124e094aac4425081af02f38f5ab'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier with setVerifier before its account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000083126fa23002bf88c2236001e5775a97d14f99f'
  says: the address's EIP-1967 implementation slot holds the implementation address
  for:
  - notes
- id: verifier-sel
  selector: '0x083126fa23002bf88c2236001e5775a97d14f99f'
  fn: verifier()
  says: the selector of verifier() is in the implementation's runtime code
  for:
  - notes
- id: verifier-read
  call: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  fn: verifier()(address)
  is: '0xb0b249e653618325920c319731b96c02ca5723ed'
  says: verifier() reads this address at the block
  for:
  - what
- id: verifier-code
  code: '0xb0b249e653618325920c319731b96c02ca5723ed'
  is: empty
  says: the verifier account holds no code
  for:
  - action
  - what
- id: verifier-nonce
  nonce: '0xb0b249e653618325920c319731b96c02ca5723ed'
  is: 0
  says: the verifier account has sent no transaction
  for:
  - what
- id: deadline
  call: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  data: '0x10cab065'
  is: '0x0000000000000000000000000000000000000000000000000000000067c1a540'
  says: the call to selector 0x10cab065 returns 1740874048
  for:
  - what
- id: block-time
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block timestamp at the pinned block reads 1794969479
  for:
  - what
- id: signed-deadline
  call: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  data: '0xe4ed1df80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000203333333333333333333333333333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000004165e45b59fe187e9cab142dda7974454d17e72fb273c28023431c7dc8bdf4659a0122d567bbc260deee5612edfa4b8ec5f252ce12b4859f9b796908bbbb0015381c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000dead1'
  says: the signed call from a throwaway sender with a signature by a throwaway key reverts with data 0x99ec7b2e
  reverts_with: '0x99ec7b2e'
  for:
  - notes
- id: signed-mismatch
  call: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  data: '0xe4ed1df80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000203333333333333333333333333333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000004165e45b59fe187e9cab142dda7974454d17e72fb273c28023431c7dc8bdf4659a0122d567bbc260deee5612edfa4b8ec5f252ce12b4859f9b796908bbbb0015381c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000dead1'
  says: the same call with only storage slot 7 raised to a later time reverts with data 0x4f4057f9
  override:
    '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x00000000000000000000000000000000000000000000000000000000f4000000'
  reverts_with: '0x4f4057f9'
  for:
  - evidence-1
  - what
- id: signed-match
  call: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  data: '0xe4ed1df80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000203333333333333333333333333333333333333333333333333333333333333333000000000000000000000000000000000000000000000000000000000000004165e45b59fe187e9cab142dda7974454d17e72fb273c28023431c7dc8bdf4659a0122d567bbc260deee5612edfa4b8ec5f252ce12b4859f9b796908bbbb0015381c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000dead1'
  says: the same call with slot 7 set and slot 3 set to 0xb3606bdf…15b3 reverts with TRANSFER_FROM_FAILED
  override:
    '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x00000000000000000000000000000000000000000000000000000000f4000000'
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x000000000000000000000000b3606bdfd817f76cc61beec510ef3cacf26515b3'
  reverts_with: TRANSFER_FROM_FAILED
  for:
  - evidence-1
  - what
- id: set-sel
  selector: '0x083126fa23002bf88c2236001e5775a97d14f99f'
  fn: setVerifier(address)
  says: the selector of setVerifier(address) is in the implementation's runtime code
  for:
  - action
  - evidence-2
  - justification
- id: owner-read
  call: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  fn: owner()(address)
  is: '0xa2fd5d5df00a124e094aac4425081af02f38f5ab'
  says: owner() reads this address at the block
  for:
  - action
- id: owner-code
  code: '0xa2fd5d5df00a124e094aac4425081af02f38f5ab'
  is: empty
  says: the owner account holds no code
  for:
  - action
- id: set-guard
  call: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  fn: setVerifier(address)
  args:
  - '0xb3606bdfd817f76cc61beec510ef3cacf26515b3'
  from: '0x00000000000000000000000000000000000dead1'
  reverts_with: '0x118cdaa7'
  says: a caller that is not the owner is refused with data 0x118cdaa7
  for:
  - action
  - evidence-2
  - justification
- id: set-owner
  call: '0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432'
  data: '0x5437988d000000000000000000000000b3606bdfd817f76cc61beec510ef3cacf26515b3'
  from: '0xa2fd5d5df00a124e094aac4425081af02f38f5ab'
  reverts: false
  says: the same call from the owner does not revert
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xf375e084, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: remark: the card states read values only (slot 7 reads 1740874048, block time 1794969479, call reverts
    0x99ec7b2e) and lists whether anything can change slot 7 under Questions; it makes no ''closed'' claim; remark:
    ''slot 7 reads N'' is a literal storage read, not a claim about what the slot is'
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The owner can replace the verifier. (candidate); the refuter was agree,
    with these remarks the reader accepted as wording or stated limits: remark: the card states read values only
    (slot 7 reads 1740874048, block time 1794969479, call reverts 0x99ec7b2e) and lists whether anything can change
    slot 7 under Questions; it makes no ''closed'' claim; remark: ''slot 7 reads N'' is a literal storage read,
    not.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence of What happens, both Evidence bullets, justification and action is backed word for word by a check that returned it (verifier-read/code/nonce, deadline 1740874048, block-time 1794969479, signed-mismatch 0x4f4057f9, signed-match TRANSFER_FROM_FAILED, set-guard 0x118cdaa7, set-owner no revert, owner-code empty). Candidate; empty whose with usd 0 is correct; the signed path is shown expired (deadline < block time) and the open questions (slot 7 mutability, other guards, implementation upgradeability) are stated."
  claims: "03fc9f77992f1000fd1b271e668e93658d53655fc08ba27db47b6abef2567447"
related: []
---

## What happens

The signed call reverts with 0x4f4057f9 once slot 7 is raised, and with TRANSFER_FROM_FAILED once slot 3 is also set. verifier() is an address with no code that has sent no transaction. The call to selector 0x10cab065 returns 1740874048; the block time is 1794969479.

## Evidence

- [Runtime code](https://etherscan.io/address/0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432#code): the signed call's revert changes when slot 3 is set.
- [setVerifier](https://etherscan.io/address/0xf375e084f9e6de4a41e3865922a9ebfaaaa5e432#code) refuses a caller that is not owner() with data 0x118cdaa7; the owner's call does not revert.

## Reviewer notes

### Mechanism

impl: the implementation slot holds the implementation address. signed-deadline reverts 0x99ec7b2e; signed-mismatch (same call with slot 7 raised) reverts 0x4f4057f9; signed-match (slots 7 and 3 set) reverts TRANSFER_FROM_FAILED. set-sel: setVerifier(address) selector is in the implementation code; set-guard: a non-owner caller is refused; set-owner: the owner's call does not revert; owner-code: the owner has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: not read; the checks run one signature by a throwaway key.

### Questions

- Whether anything can change the value read at slot 7 is not read.
- Whether a valid signature for a real caller passes every other guard of the signed call is not read.
- Whether the implementation is upgradeable is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
