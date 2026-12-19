---
id: verifyingpaymaster2-792ed802-rotate-signer-before-migrating
format: 2
title: Verifying signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures stop matching if the signer account takes real code; the owner can replace the signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  name: VerifyingPaymaster2
  code: verified
  code_url: https://etherscan.io/address/0x792ed80200135f0cadce19933866f05bb6bf8b3f#code
  copies: 1
  admin: '0x0000007ca619ae568b42cde96625c28a827a832d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the verifying signer with setVerifyingSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  file: contracts/samples/VerifyingPaymaster2.sol
  line: 18
  has: contract VerifyingPaymaster2 is BasePaymaster {
  says: the contract's declared name
  for:
  - name
- id: body
  source: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  file: contracts/samples/VerifyingPaymaster2.sol
  lines:
  - 101
  - 120
  has: ECDSA.recover(hash, signature)
  says: the whole signed-path function recovers with ECDSA and checks the result against the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  file: contracts/samples/VerifyingPaymaster2.sol
  line: 113
  has: ECDSA.recover(hash, signature)
  says: line 113 calls ECDSA.recover on the signature
  for:
  - what
- id: compare
  source: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  file: contracts/samples/VerifyingPaymaster2.sol
  line: 113
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: line 113 compares the stored signer with the recovered address
  for:
  - evidence-1
  - justification
- id: setter
  source: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  file: contracts/samples/VerifyingPaymaster2.sol
  line: 52
  has: function setVerifyingSigner(address _verifyingSigner) public onlyOwner {
  says: the setter that replaces the stored signer is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  fn: verifyingSigner()(address)
  is: '0xdfef15290a7e5774406f3d0d7103450d4b5e2354'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0xdfef15290a7e5774406f3d0d7103450d4b5e2354'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xdfef15290a7e5774406f3d0d7103450d4b5e2354'
  is: 0
  says: the signer account has sent no transaction
  for:
  - what
- id: owner
  call: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  fn: owner()(address)
  is: '0x0000007ca619ae568b42cde96625c28a827a832d'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x0000007ca619ae568b42cde96625c28a827a832d'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
  - what
- id: ep-source
  source: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  file: contracts/core/BasePaymaster.sol
  line: 19
  has: IEntryPoint immutable public entryPoint;
  says: the EntryPoint is the immutable entryPoint
  for:
  - what
- id: ep
  call: '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the EntryPoint address
  for:
  - what
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x792ed80200135f0cadce19933866f05bb6bf8b3f'
  is: '2923240004113423'
  says: the EntryPoint deposit of this paymaster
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
- who: r-0x792ed802, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures stop matching if the signer account takes real code; the owner
    can replace the signer.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Line 113 compares verifyingSigner with ECDSA.recover; setVerifyingSigner is onlyOwner (line 52); signer has no code and nonce 0; no pause or end guard in the function (lines 101-120)."
  claims: "b3311508431461ba88705e4e5370fb18b891e7c987e420d80db874c1d3987e8b"
related: []
---

## What happens

The signed path compares the recovered address with the stored signer, an account with no code that has sent no transaction. Line 113 calls ECDSA.recover, then compares with the stored signer; the owner account can replace it. The EntryPoint reads a deposit of 2923240004113423 wei for it.

## Evidence

- [The signed path](https://etherscan.io/address/0x792ed80200135f0cadce19933866f05bb6bf8b3f#code) recovers the signature and compares the result with the stored signer.

## Reviewer notes

### Mechanism

body shows the signed path; compare shows the recovered address compared with the stored signer; signer, signer-code and signer-nonce read that signer; setter and owner show who can replace it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: body shows no ERC-1271 call in the whole function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
