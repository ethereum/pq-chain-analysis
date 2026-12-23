---
id: satsfunfactory-48f8d651-rotate-signer-before-migrating
format: 2
title: Satsfun launch signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer account takes real code; the owner can replace the stored signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48f8d651a692e436988061424e1cd9789d802142'
  name: SatsfunFactory
  code: verified
  code_url: https://etherscan.io/address/0x48f8d651a692e436988061424e1cd9789d802142#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaa8f9dacfc6ff6dd944cfaf5fffa110d7203cbdb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Call setSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x48f8d651a692e436988061424e1cd9789d802142'
  file: src/SatsfunFactory.sol
  line: 558
  has: ECDSA.recover(quoteDigest(lh, startTick), signerSig) != signer
  says: the signer signature is recovered with ECDSA and compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: creatorsig
  source: '0x48f8d651a692e436988061424e1cd9789d802142'
  file: src/SatsfunFactory.sol
  line: 557
  has: SignatureChecker.isValidSignatureNow(creator
  says: the creator signature goes through SignatureChecker
  for:
  - notes
- id: setter
  source: '0x48f8d651a692e436988061424e1cd9789d802142'
  file: src/SatsfunFactory.sol
  line: 303
  has: function setSigner(address s) external onlyOwner
  says: setSigner replaces the stored signer and is owner-only
  for:
  - action
  - justification
  - what
- id: launchguard
  source: '0x48f8d651a692e436988061424e1cd9789d802142'
  file: src/SatsfunFactory.sol
  line: 502
  has: if (paused) revert Paused();
  says: launch reverts while paused
  for:
  - notes
- id: paused
  call: '0x48f8d651a692e436988061424e1cd9789d802142'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: signer
  call: '0x48f8d651a692e436988061424e1cd9789d802142'
  fn: signer()(address)
  is: '0xaa8f9dacfc6ff6dd944cfaf5fffa110d7203cbdb'
  says: the stored signer is this address
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x48f8d651a692e436988061424e1cd9789d802142'
  fn: owner()(address)
  is: '0xaa8f9dacfc6ff6dd944cfaf5fffa110d7203cbdb'
  says: the owner is the same address as the signer
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0xaa8f9dacfc6ff6dd944cfaf5fffa110d7203cbdb'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0xaa8f9dacfc6ff6dd944cfaf5fffa110d7203cbdb'
  min: 31
  says: the signer account has sent transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-48f8d651, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): launches need an ECDSA signature by the stored signer
    that the owner replaces with setSigner; not paused; the creator signature goes through SignatureChecker.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/signercode/signer/owner/setter/paused checks back the signer path, onlyOwner replace and not-paused state; the 7702-keeps-working and fails-on-real-code claims restate rules.md's PQ-17/EIP-8151 definition, not a contract-specific fact"
  claims: "99cfa4c8c02bad349e0579d245d634d648af2f5c441d9f774dc8ef54417cf0c4"
- who: "skylenet:T-01a266fe-6c55-75a3-b8e8-e50629ea4193, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: launch requires ECDSA.recover(quoteDigest, signerSig) == signer (558) and setSigner is owner-only (303); paused is false and pair 0xe98e... is enabled at the block, so the signed path is live."
  claims: "99cfa4c8c02bad349e0579d245d634d648af2f5c441d9f774dc8ef54417cf0c4"
related: []
---

## What happens

Launches need a signature that ECDSA recovery matches to the stored signer address. The signer account has no code; if it takes real code, launches fail. An EIP-7702 delegation keeps working. The contract is not paused, and the owner can replace the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x48f8d651a692e436988061424e1cd9789d802142#code) recovers the signer signature with ECDSA and compares it to the stored signer.

## Reviewer notes

### Mechanism

recover: launch calls _verify, which recovers the signer signature with ECDSA and compares it to the stored signer. setter: setSigner replaces it. launchguard: launch reverts when paused; paused reads false (paused).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The creator signature goes through SignatureChecker, so creators with contract accounts are not affected (creatorsig).
- Ruled out: Who holds the owner and signer keys is the same address at the block (owner, signer).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
