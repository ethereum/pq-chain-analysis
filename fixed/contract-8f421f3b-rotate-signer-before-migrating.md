---
id: contract-8f421f3b-rotate-signer-before-migrating
format: 2
title: Paymaster signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981'
  code: bytecode
  code_url: https://etherscan.io/address/0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Have the owner set a new signer with setSigningAuthority(address) before the signer's account takes real
  code.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981'
  has: 60015afa
  says: the code calls the ecrecover precompile (PUSH1 1, GAS, STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: getter
  call: '0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981'
  fn: signingAuthority()(address)
  args: []
  is: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  says: the stored signer at the block
  for:
  - evidence-1
  - justification
  - what
- id: scode
  code: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  is: empty
  says: the signer's account has no real code today
  for:
  - what
- id: set
  selector: '0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981'
  fn: setSigningAuthority(address)
  says: the code has the signer setter
  for:
  - action
  - justification
  - what
- id: setok
  call: '0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981'
  data: '0xb7737ac100000000000000000000000038cead400a1cec1cbb81827bdd923a54665e60e9'
  from: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  is: 0x
  says: the owner can call the setter
  for:
  - action
  - justification
  - what
- id: setno
  call: '0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981'
  data: '0xb7737ac100000000000000000000000038cead400a1cec1cbb81827bdd923a54665e60e9'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot
  for:
  - action
  - justification
- id: owner
  call: '0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981'
  fn: owner()(address)
  args: []
  is: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x38cead400a1cec1cbb81827bdd923a54665e60e9'
  is: empty
  says: the owner is an account key
  for:
  - action
  - justification
- id: deposit
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981'
  is: '22529436213781248'
  says: the paymaster's EntryPoint deposit
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981'
  is: '0'
  says: the paymaster holds no ETH
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f421f3b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Paymaster signer must be rotated before its account takes real code. This paymaster checks an ECDSA
    signature from a stored signer before it sponsors user operations. If that signer''s account takes real code,
    sponsored operations fail until the owner sets another; an EIP-7702 delegation keeps working. It holds no ETH;
    its EntryPoint deposit is about 0.0225 ETH. Have the owner set a new signer with setSigningAuthority(address)
    before the signer''s account takes real INFORMATIONAL PQ-17 (candidate), kept from the old INFORMATIONAL entry.
    Refuter agreed.'
related: []
---

## What happens

This paymaster checks an ECDSA signature from a stored signer before it sponsors user operations. If that signer's account takes real code, sponsored operations fail until the owner sets another; an EIP-7702 delegation keeps working. It holds no ETH; its EntryPoint deposit is about 0.0225 ETH.

## Evidence

- [Bytecode](https://etherscan.io/address/0x8f421f3b1be7d12c5df2be6e56f64df5e73b3981#code) calls the ecrecover precompile once and stores a signingAuthority.

## Reviewer notes

### Mechanism

The code is unverified. validatePaymasterUserOp is in its dispatch table; calls the ecrecover precompile once and stores a signingAuthority. The stored signer reads as 0x38cead400a1cec1cbb81827bdd923a54665e60e9 at the block (the owner's own address, no code, nonce 26). setSigningAuthority(address) succeeds when called from the owner 0x38cead400a1cec1cbb81827bdd923a54665e60e9 and reverts from another address (read-only calls at the block). The signer is the owner itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a break with nobody migrating: not tested; the code is unverified and no replay is listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
