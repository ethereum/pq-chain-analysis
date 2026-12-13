---
id: converter-023bd59e-signed-shortcut-lost
format: 2
title: Signed vote delegation stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder can still delegate by calling delegate itself, so only the signed shortcut is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x023bd59eb800b56975f2057caafec57d1bb2f1c0'
  name: Converter
  code: verified
  code_url: https://etherscan.io/address/0xc292e535de850f7aec3e69301a03dfe4edbe0a10#code
  proxy_of: '0xc292e535de850f7aec3e69301a03dfe4edbe0a10'
  copies: 70
  family: c8b1cb7419156225705b0ea65398e14c
  upgradeable: 'no'
  admin: '0x4e30235a3c556ff509cd4f71ad6168ec60c89b28'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Delegate votes by calling delegate from your own account before moving that account to real code.
evidence_level: source
checks:
- id: sig
  source: '0xc292e535de850f7aec3e69301a03dfe4edbe0a10'
  file: Converter.sol
  line: 1719
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  source: '0xc292e535de850f7aec3e69301a03dfe4edbe0a10'
  file: Converter.sol
  lines:
  - 1720
  - 1722
  has: nonces[signatory]++
  says: the signed function checks only the nonce and expiry, then delegates for the signatory
  for:
  - evidence-1
- id: direct
  source: '0xc292e535de850f7aec3e69301a03dfe4edbe0a10'
  file: Converter.sol
  lines:
  - 1670
  - 1672
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - justification
  - what
- id: issue
  source: '0xc292e535de850f7aec3e69301a03dfe4edbe0a10'
  file: Converter.sol
  lines:
  - 1976
  - 1989
  has: _mint(issuer, amount);
  says: issue mints the tokens
  for:
  - what
- id: clone
  code: '0x023bd59eb800b56975f2057caafec57d1bb2f1c0'
  is: contract
  bytes: 45
  says: the address holds a 45-byte clone
  for:
  - notes
- id: impl
  bytecode: '0x023bd59eb800b56975f2057caafec57d1bb2f1c0'
  has: c292e535de850f7aec3e69301a03dfe4edbe0a10
  says: the clone forwards to the implementation whose source is read
  for:
  - notes
- id: supply
  call: '0x023bd59eb800b56975f2057caafec57d1bb2f1c0'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is zero at the block
  for:
  - what
- id: active
  call: '0x023bd59eb800b56975f2057caafec57d1bb2f1c0'
  fn: active()(bool)
  is: 'false'
  says: tokens have not been issued at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-023bd59e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: signed vote delegation recovers with ecrecover alone; a direct
    delegate call from the holder''s own account still works; no tokens exist at the block so a delegation moves
    no votes today.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (Converter.sol:1719-1722) recovers with ecrecover alone; delegate(msg.sender) at 1670 remains; totalSupply 0 and active false at the block back the dormant state."
  claims: "c2bd388baa9567f7be00406ea971ef1b746faa4b7e001c80bf15e8192fc2fde1"
related: []
---

## What happens

This token contract lets a holder delegate its votes with an ECDSA signature, or by calling delegate itself. A holder whose account takes real code can no longer sign, so only the direct call is left. No tokens exist yet and issuing has not happened, so a delegation moves no votes today.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xc292e535de850f7aec3e69301a03dfe4edbe0a10#code) recovers the signer with ecrecover and delegates that signer's votes.

## Reviewer notes

### Mechanism

sig: delegateBySig recovers the signatory with ecrecover and rejects the zero address. nonce: it then checks the nonce and expiry and delegates for the signatory. direct: delegate takes no signature. issue: tokens are minted when issue runs. clone/impl/supply/active show this address is a clone with no supply and not issued.

### Checks

- Header facts: this address alone, at block 26,438,999; 70 addresses run this code.
- Ruled out: No ERC-1271 branch: sig recovers with ecrecover alone.
- Ruled out: No pause or window guard on the signed function: nonce shows only the nonce and expiry checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
