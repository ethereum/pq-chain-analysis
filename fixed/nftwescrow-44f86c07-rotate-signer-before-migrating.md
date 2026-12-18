---
id: nftwescrow-44f86c07-rotate-signer-before-migrating
format: 2
title: Stored signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: The stored signer is matched by ECDSA recovery; the owner role can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9'
  name: NFTWEscrow
  code: verified
  code_url: https://etherscan.io/address/0x44f86c0786ccbaa3c0e61278f9889c873c8848c9#code
  copies: 1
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
  source: '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9'
  file: contracts/NFTWEscrow.sol
  line: 19
  has: contract NFTWEscrow is
  says: the contract declaration names NFTWEscrow
  for:
  - name
- id: init-head
  source: '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9'
  file: contracts/NFTWEscrow.sol
  line: 105
  has: function initialStake(uint[] calldata tokenIds
  says: the function takes a signature argument
  for:
  - what
- id: init-verify
  source: '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9'
  file: contracts/NFTWEscrow.sol
  lines:
  - 114
  - 115
  has: require(_verifySignerSignature(keccak256(
  says: initialStake requires the signature check to pass
  for:
  - evidence-1
  - what
- id: verify
  source: '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9'
  file: contracts/NFTWEscrow.sol
  lines:
  - 285
  - 287
  has: recover(signature) == signer;
  says: the whole function recovers the signer and compares it with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9'
  file: contracts/NFTWEscrow.sol
  line: 78
  has: function setSigner(address _signer) external onlyRole(OWNER_ROLE) {
  says: setSigner is guarded by the owner role
  for:
  - justification
  - what
- id: signer-slot
  storage: '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9'
  slot: '0x0000000000000000000000000000000000000000000000000000000000002724'
  is: '0x000000000000000000000000505cda4e0911db1e47218dcac21ba21d9324ed84'
  says: the stored value reads the signer address
  for:
  - justification
  - what
- id: signer-code
  code: '0x505cda4e0911db1e47218dcac21ba21d9324ed84'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0x505cda4e0911db1e47218dcac21ba21d9324ed84'
  is: 29
  says: the signer account has sent 29 transactions
  for:
  - what
- id: swap-pass
  call: '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9'
  data: '0x64fe8577000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412ed1d9e714354ac2733253ac3bcbca238607a0f4e46fc4bfc179ab8344d5f64c3ae8a49058c7973275d0e8ac79d55d5416516d73849950a9531a8ba3fff1c5331c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000002724': '0x000000000000000000000000551c4e3bbc42d9ec13d6207ade08b71a306d2923'
  is: 0x
  says: with the stored value replaced by the address of a throwaway signer and its signature, initialStake runs
    through
  for:
  - what
- id: swap-no
  call: '0x44f86c0786ccbaa3c0e61278f9889c873c8848c9'
  data: '0x64fe8577000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001400000000000000000000000002222222222222222222222222222222222222222000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412ed1d9e714354ac2733253ac3bcbca238607a0f4e46fc4bfc179ab8344d5f64c3ae8a49058c7973275d0e8ac79d55d5416516d73849950a9531a8ba3fff1c5331c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024537000000000000000000000000000000000000000000000000000000000000'
  says: the same call and signature without the replacement is refused with the reason E7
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
- who: r-0x44f86c07, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer is matched by ECDSA recovery; the owner role can replace
    it.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: initialStake requires _verifySignerSignature (NFTWEscrow.sol:114-115, 285-287), recovered signer == stored slot 0x2724 = 0x505cda.. (no code, nonce 29); setSigner is onlyRole(OWNER_ROLE) (line 78)."
  claims: "5cc7a2fd1dacbfb3233c6a3f2bacaca403a0e3970a351f1b4e6408aefcebd616"
related: []
---

## What happens

initialStake needs a signature that recovers to the stored signer address. The stored signer reads 0x505cda4e0911db1e47218dcac21ba21d9324ed84; its account has no code and has sent 29 transactions. setSigner is limited to the owner role.

## Evidence

- [initialStake](https://etherscan.io/address/0x44f86c0786ccbaa3c0e61278f9889c873c8848c9#code) passes its signature to a recovery that is compared with the stored signer.

## Reviewer notes

### Mechanism

init-verify and verify show the signature recovered and compared with the stored signer. swap-pass and swap-no show the same call accepted with the stored value replaced by a throwaway signer's address and a signature of that signer, and refused without the replacement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: whole-function check verify: the compare is the whole function body, recovery against the stored signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
