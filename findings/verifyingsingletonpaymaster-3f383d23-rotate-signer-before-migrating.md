---
id: verifyingsingletonpaymaster-3f383d23-rotate-signer-before-migrating
format: 2
title: Verifying signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signature check recovers the signer with ECDSA; the owner can replace the signer key, so it can
  be rotated first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f383d232344e297c1d98ea4b59217ae338b6223'
  name: VerifyingSingletonPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x3f383d232344e297c1d98ea4b59217ae338b6223#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e189a30a8a056ff750e85009ffac794e8b0abba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x3f383d232344e297c1d98ea4b59217ae338b6223'
  file: contracts/smart-account/paymasters/verifying/singleton/VerifyingSingletonPaymaster.sol
  line: 20
  has: contract VerifyingSingletonPaymaster is
  says: the contract's name
  for:
  - name
- id: recover
  source: '0x3f383d232344e297c1d98ea4b59217ae338b6223'
  file: contracts/smart-account/paymasters/verifying/singleton/VerifyingSingletonPaymaster.sol
  lines:
  - 234
  - 237
  has: verifyingSigner !=
  says: the stored signer is compared with the ECDSA recovery of the signature
  for:
  - evidence-1
  - justification
  - what
- id: len
  source: '0x3f383d232344e297c1d98ea4b59217ae338b6223'
  file: contracts/smart-account/paymasters/verifying/singleton/VerifyingSingletonPaymaster.sol
  line: 232
  has: if (sigLength != 65) revert InvalidPaymasterSignatureLength(sigLength);
  says: a signature that is not 65 bytes reverts
  for:
  - what
- id: setter
  source: '0x3f383d232344e297c1d98ea4b59217ae338b6223'
  file: contracts/smart-account/paymasters/verifying/singleton/VerifyingSingletonPaymaster.sol
  line: 93
  has: function setSigner(address _newVerifyingSigner) external payable onlyOwner {
  says: setSigner is restricted to the owner
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x3f383d232344e297c1d98ea4b59217ae338b6223'
  fn: verifyingSigner()(address)
  is: '0x0E189A30A8a056fF750E85009FFac794E8b0abbA'
  says: the stored signer
  for:
  - action
  - what
- id: owner
  call: '0x3f383d232344e297c1d98ea4b59217ae338b6223'
  fn: owner()(address)
  is: '0x0E189A30A8a056fF750E85009FFac794E8b0abbA'
  says: the owner is the same address
  for:
  - action
  - what
- id: signer-code
  code: '0x0e189a30a8a056ff750e85009ffac794e8b0abba'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x0e189a30a8a056ff750e85009ffac794e8b0abba'
  is: 51
  says: the signer account has sent 51 transactions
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
- who: r-0x3f383d23, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signature check recovers the signer with ECDSA; the owner can replace
    the signer key, so it can be rotated first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover (VerifyingSingletonPaymaster.sol:234-237) compares verifyingSigner with ECDSA recover; setSigner (line 93) is onlyOwner; signer=owner, no code, nonce 51 read at block."
  claims: "d54be4daf13b783ea5a474ca046f13a259ef5905541710185faeb96842f6766a"
related: []
---

## What happens

Paymaster approval compares the stored verifying signer with the address recovered by ECDSA from a 65-byte signature. The signer reads an account with no code and 51 sent transactions. The owner reads the same address. If the signer account moves to real code, its signatures stop recovering.

## Evidence

- [Signature check](https://etherscan.io/address/0x3f383d232344e297c1d98ea4b59217ae338b6223#code) compares the stored signer with the ECDSA recovery.
- [setSigner](https://etherscan.io/address/0x3f383d232344e297c1d98ea4b59217ae338b6223#code) is restricted to the owner.

## Reviewer notes

### Mechanism

recover and len show the signature path; setter shows the owner-restricted replacement; signer, owner, signer-code and signer-nonce show the values read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: len and recover show a 65-byte signature recovered with ECDSA and compared with the stored signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
