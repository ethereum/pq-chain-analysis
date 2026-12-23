---
id: paholder-3fed135c-rotate-signer-before-migrating
format: 2
title: PAHolder signer must be rotated before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer takes real code; the operator can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  name: PAHolder
  code: verified
  code_url: https://etherscan.io/address/0x3fed135c3d8ffe36ce0cb835cef57c4566f25852#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Call changeSigner with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  file: contracts/PAHolder.sol
  has: contract PAHolder {
  says: the contract is named PAHolder
  line: 585
  for:
  - name
- id: fn1
  source: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  file: contracts/PAHolder.sol
  has: function transferToHolder(
  says: the function is named transferToHolder
  line: 708
  for:
  - what
- id: fn2
  source: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  file: contracts/PAHolder.sol
  has: function returnToken(
  says: the function is named returnToken
  line: 733
  for:
  - what
- id: ecdsa
  source: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  file: contracts/PAHolder.sol
  has: require(signer == hash.recover(_signature), "Unauthorized Signature");
  says: the recovered address must equal the stored signer
  line: 648
  for:
  - evidence-1
  - justification
  - what
- id: uses
  source: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  file: contracts/PAHolder.sol
  has: isValidSignature(_transactionId, msg.sender, address(this), _id, _signature)
  says: transferToHolder carries the signature modifier
  line: 718
  for:
  - what
- id: uses2
  source: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  file: contracts/PAHolder.sol
  has: isValidSignature(_transactionId, address(this), msg.sender, _id, _signature)
  says: returnToken carries the signature modifier
  line: 742
  for:
  - what
- id: signer
  storage: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  slot: '0x1'
  is: '0x00000000000000000000000034e80264f020b5ce469c3faf4374c1d8607a3930'
  says: the stored signer slot is set
  for:
  - justification
  - what
- id: signercode
  code: '0x34e80264f020b5ce469c3faf4374c1d8607a3930'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x34e80264f020b5ce469c3faf4374c1d8607a3930'
  min: 1
  says: the signer account has sent transactions
  for:
  - what
- id: t-nopause
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0x1f10caa30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004155df197b0d22fc7574fa46e982666c5f0a035b3da52afbe73974cbfa3025973212032807df8830cb9a69c5fc0cb66c71d343fbe764be19e321cbb1b0a58a73b01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: with the stored signer unchanged, another key's signature reverts for the signature, not for the pause
  reverts_with: Unauthorized Signature
  for:
  - what
- id: t-pause
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0x1f10caa30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004155df197b0d22fc7574fa46e982666c5f0a035b3da52afbe73974cbfa3025973212032807df8830cb9a69c5fc0cb66c71d343fbe764be19e321cbb1b0a58a73b01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: 'the same call with the flag byte of slot 6 set to 1 reverts Contract is paused: slot 6 holds the pause
    flag'
  reverts_with: Contract is paused
  override:
    '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000210eee3eda7028fdc3665ec0a5addc7b679a2986'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000c8fc994f5f760b351b976aa0a46ee61416895cc301'
  for:
  - what
- id: t-own
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0x1f10caa30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041f9ee2ef26a493cf60f7782c0d9138012df80b9cd8179c4ec6502a09030db274b7ac9c5470a455e7d909a7f8398a0d0f0c0d69b2779e10c186d839359752385a51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: with the signer slot set to a throwaway key, that key's signature passes the signature check and reverts
    at a later check
  reverts_with: 'HOLDER: incorrect token'
  override:
    '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000210eee3eda7028fdc3665ec0a5addc7b679a2986'
  for:
  - what
- id: t-other
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0x1f10caa30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004155df197b0d22fc7574fa46e982666c5f0a035b3da52afbe73974cbfa3025973212032807df8830cb9a69c5fc0cb66c71d343fbe764be19e321cbb1b0a58a73b01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: the same call with another key's signature reverts Unauthorized Signature
  reverts_with: Unauthorized Signature
  override:
    '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000210eee3eda7028fdc3665ec0a5addc7b679a2986'
  for:
  - what
- id: r-own
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0x906ea24b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004130706eefac06417fd1deaf5cd49deeade9bceae13f52d36567ea599ad0f5845e125da4015cf7208cc2c5ddbf493d6cd4347ff205bff30ee2e8ce6b8368bd692a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: with the signer slot set to a throwaway key, that key's signature passes the signature check and reverts
    at a later check
  reverts_with: not owner
  override:
    '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000210eee3eda7028fdc3665ec0a5addc7b679a2986'
  for:
  - what
- id: r-other
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0x906ea24b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000416ee18d669d295d38922694ce7775200a50a658084c6e84e86e423519fd4cbf6318ff2b425ec66366a45c9a4a7478ade7430a5108b1cdfc53592aa6292cf835711b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: the same call with another key's signature reverts Unauthorized Signature
  reverts_with: Unauthorized Signature
  override:
    '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000210eee3eda7028fdc3665ec0a5addc7b679a2986'
  for:
  - what
- id: r-nopause
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0x906ea24b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000416ee18d669d295d38922694ce7775200a50a658084c6e84e86e423519fd4cbf6318ff2b425ec66366a45c9a4a7478ade7430a5108b1cdfc53592aa6292cf835711b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: returnToken with the stored signer unchanged and another key's signature reverts for the signature, not
    for the pause
  reverts_with: Unauthorized Signature
  for:
  - what
- id: r-pause
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0x906ea24b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000416ee18d669d295d38922694ce7775200a50a658084c6e84e86e423519fd4cbf6318ff2b425ec66366a45c9a4a7478ade7430a5108b1cdfc53592aa6292cf835711b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: the same call with the flag byte in slot 6 set to 1 reverts Contract is paused
  reverts_with: Contract is paused
  override:
    '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000210eee3eda7028fdc3665ec0a5addc7b679a2986'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000c8fc994f5f760b351b976aa0a46ee61416895cc301'
  for:
  - what
- id: stub
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0x1f10caa30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004155df197b0d22fc7574fa46e982666c5f0a035b3da52afbe73974cbfa3025973212032807df8830cb9a69c5fc0cb66c71d343fbe764be19e321cbb1b0a58a73b01c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: 'a signer slot set to an account with code returning the ERC-1271 magic value: another key''s signature
    still reverts Unauthorized Signature'
  reverts_with: Unauthorized Signature
  override:
    '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000002222222222222222222222222222222222222222'
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: setter
  source: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  file: contracts/PAHolder.sol
  has: function changeSigner(address _signer) external onlyOperator {
  says: changeSigner replaces the signer
  lines:
  - 789
  - 792
  for:
  - action
  - evidence-2
  - justification
- id: opguard
  source: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  file: contracts/PAHolder.sol
  has: require(msg.sender == operator, "Not operator");
  says: the operator modifier requires the caller to be the operator
  line: 669
  for:
  - action
  - evidence-2
  - justification
- id: operator
  storage: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  slot: '0x2'
  is: '0x000000000000000000000000ddcc87f1d5801ba46dee90932fb83509d5c9947c'
  says: the operator slot holds this address
  for:
  - action
- id: opcode
  code: '0xddcc87f1d5801ba46dee90932fb83509d5c9947c'
  is: empty
  says: the operator account has no code
  for:
  - action
- id: opnonce
  nonce: '0xddcc87f1d5801ba46dee90932fb83509d5c9947c'
  min: 1
  says: the operator account has sent transactions
  for:
  - action
- id: cs-ok
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0xaad2b7230000000000000000000000001111111111111111111111111111111111111111'
  from: '0xddcc87f1d5801ba46dee90932fb83509d5c9947c'
  says: changeSigner from the operator account does not revert
  reverts: false
  for:
  - action
  - evidence-2
  - justification
- id: cs-stranger
  call: '0x3fed135c3d8ffe36ce0cb835cef57c4566f25852'
  data: '0xaad2b7230000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  says: changeSigner from another account reverts Not operator
  reverts_with: Not operator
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
- who: r-0x3fed135c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the stored signer takes real code; the operator can replace
    that key first.; the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecdsa (line 648) compares stored signer to recovered address; uses/uses2 show the modifier on both functions; signer slot, no code and nonce 10 read; own/other-key override pairs pass/revert as stated for both functions; t-nopause/r-nopause revert for the signature and t-pause/r-pause only with the flag set, so the pause reads off (live path); stub shows an ERC-1271-returning signer is not asked; changeSigner lines 789-792 set signer under onlyOperator (line 669), operator slot read, cs-ok/cs-stranger confirm."
  claims: "a2fc28ea8d0e720c5ee676dd2735db9ca55e1c557e29f2d232e5ae8319d3eaea"
related: []
---

## What happens

transferToHolder and returnToken revert unless a signature recovers to the stored signer; a signer account that holds code returning the ERC-1271 magic value is not asked. The signer account has no code and has sent transactions, and the pause flag reads off.

## Evidence

- [Signature modifier](https://etherscan.io/address/0x3fed135c3d8ffe36ce0cb835cef57c4566f25852#code) requires the stored signer to equal the ECDSA-recovered address.
- [changeSigner](https://etherscan.io/address/0x3fed135c3d8ffe36ce0cb835cef57c4566f25852#code) lets the operator replace the signer.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address compared with the stored signer; uses and uses2 show the modifier on both transfer functions; t-own, t-other, r-own and r-other change only the signature (signer slot set to a throwaway key); setter, opguard, cs-ok and cs-stranger show the operator-only replacement; operator, opcode and opnonce show the operator account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub shows a signer account with code returning the magic value does not rescue another key's signature.
- Ruled out: A closed path: t-nopause and r-nopause revert for the signature, t-pause and r-pause revert for the pause only with the flag byte set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
