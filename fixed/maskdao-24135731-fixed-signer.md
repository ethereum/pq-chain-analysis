---
id: maskdao-24135731-fixed-signer
format: 2
title: MaskDAO claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the claim signer moves its own account to real code; the signer is set once in the
  constructor.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x241357313e802e16eeb9380f2b027224e90b56dd'
  name: MaskDAO
  code: verified
  code_url: https://etherscan.io/address/0x241357313e802e16eeb9380f2b027224e90b56dd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 130
impact: liveness
action: Keep the claim signer key on a plain account (an EIP-7702 delegation keeps working) while claims are still
  issued.
evidence_level: source
checks:
- id: recover
  source: '0x241357313e802e16eeb9380f2b027224e90b56dd'
  file: contracts/MaskDAO.sol
  lines:
  - 157
  - 159
  has: 'require(signer == _signer, "MaskDAO: Invalid signer");'
  says: the recovered signer must equal _signer
  for:
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x241357313e802e16eeb9380f2b027224e90b56dd'
  file: contracts/MaskDAO.sol
  line: 62
  has: _signer = signer;
  says: _signer is set in the constructor
  for:
  - justification
  - what
- id: slot
  storage: '0x241357313e802e16eeb9380f2b027224e90b56dd'
  slot: '0xb'
  is: '0x00000000000000000000000077eec03a0f18002058c23861eba205873a67f461'
  says: stored signer
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x77eec03a0f18002058c23861eba205873a67f461'
  is: empty
  says: signer has no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-24135731, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MaskDAO: claim needs _signer, set once in the constructor (slot 11, a plain account), with no
    owner or setter; the claim is still open: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter
    agreed.'
related: []
---

## What happens

MaskDAO mints a claim to the caller only with a signature from a signer fixed at deployment, recovered with ecrecover. If that signer's account takes real code, every claim reverts; no function can replace the signer.

## Evidence

- [claim](https://etherscan.io/address/0x241357313e802e16eeb9380f2b027224e90b56dd#code) requires ecrecover to return the stored signer before minting.

## Reviewer notes

### Mechanism

claim (MaskDAO.sol lines 146-163) recovers a signature over (MINT_CALL_HASH_TYPE, msg.sender, amount) with ecrecover and requires it to equal _signer, then mints. _signer is written only in the constructor (line 62); the contract has no owner and no other write to it. Storage slot 11 holds 0x77eec03a…f461, the address recovered in 11,176 claims up to block 23,429,461; it has no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: claim has none.
- Ruled out: a setter: no function writes _signer after the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
