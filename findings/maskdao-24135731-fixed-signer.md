---
id: maskdao-24135731-fixed-signer
format: 2
title: MaskDAO claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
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
unfixed: third-party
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
- id: who-sends
  source: '0x241357313e802e16eeb9380f2b027224e90b56dd'
  file: 'contracts/MaskDAO.sol'
  line: 154
  has: 'keccak256(abi.encode(MINT_CALL_HASH_TYPE, msg.sender, amount))'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the claim; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "db2208d9fba3c63c4d61b3ce505ddf84e7924121eed92e8ee54b4b581c0e314a"
related: []
---

## What happens

MaskDAO mints a claim to the caller only with a signature from a signer fixed at deployment, recovered with ecrecover. If that signer's account takes real code, every claim reverts; no function can replace the signer. Claimants can't make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0x241357313e802e16eeb9380f2b027224e90b56dd#code) requires ecrecover to return the stored signer before minting.

## Reviewer notes

### Mechanism

claim (MaskDAO.sol lines 146-163) recovers a signature over (MINT_CALL_HASH_TYPE, msg.sender, amount) with ecrecover and requires it to equal _signer, then mints. _signer is written only in the constructor (line 62); the contract has no owner and no other write to it. Storage slot 11 holds 0x77eec03a…f461, the address recovered in 11,176 claims up to block 23,429,461; it has no code and nonce 0 at the block. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: claim has none.
- Ruled out: a setter: no function writes _signer after the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
