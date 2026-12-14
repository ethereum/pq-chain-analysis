---
id: davos-a48f322f-signed-shortcut-lost
format: 2
title: DUSD holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops once a holder's account takes real code, but approve grants the same allowance, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa48f322f8b3edff967629af79e027628b9dd1298'
  name: Davos
  code: verified
  code_url: https://etherscan.io/address/0x604a34798db956cd78fec52f857c728496692ec7#code
  proxy_of: '0x604a34798db956cd78fec52f857c728496692ec7'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa88b54e6b76fb97cdb8ecae868f1458e18a953f4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly before moving their accounts to real code; permit stops working for
  them.
evidence_level: source
checks:
- id: permit-recover
  source: '0x604a34798db956cd78fec52f857c728496692ec7'
  file: contracts/davos.sol
  line: 148
  has: require(holder == ECDSAUpgradeable.recover(digest, v, r, s), "Davos/invalid-permit");
  says: the permit signature is recovered
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x604a34798db956cd78fec52f857c728496692ec7'
  file: contracts/davos.sol
  line: 148
  has: require(holder == ECDSAUpgradeable.recover(digest, v, r, s), "Davos/invalid-permit");
  says: the recovery must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x604a34798db956cd78fec52f857c728496692ec7'
  file: contracts/davos.sol
  line: 113
  has: function approve(address usr, uint wad) external returns (bool) {
  says: approve grants the same allowance from the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa48f322f8b3edff967629af79e027628b9dd1298'
  fn: totalSupply()(uint256)
  is: '19112876837772716874323'
  says: the token has a supply at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a48f322f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy over the Davos implementation 0x604a3479 whose permit requires the holder''s ECDSA signature
    and whose approve grants the same allowance from the caller; no ERC-1271 path exists. PQ-19 migration notice,
    severity moved from the study''s LOW to INFORMATIONAL. The refuter agreed: a permit signed over the proxy''s
    own domain executes, isValidSignature reverts, and approve writes the same allowance.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: davos.sol requires holder == ECDSAUpgradeable.recover(digest, v, r, s) at line 148, approve (line 113) grants the caller's allowance, and no ERC-1271 selector exists."
  claims: "d685f5fa9efc00d8a6a60257b7af35ef266fda665a7dca30139f7e151c43e8e1"
related: []
---

## What happens

This token's permit grants an allowance from an off-chain ECDSA signature, accepted only when it recovers to the owner named in the call. A holder whose account takes real code recovers nothing, so permit stops working; approve, a direct call, still works.

## Evidence

- [The implementation](https://etherscan.io/address/0x604a34798db956cd78fec52f857c728496692ec7#code) recovers the permit signature and requires it to equal the owner named in the call.
- [The same source](https://etherscan.io/address/0x604a34798db956cd78fec52f857c728496692ec7#code) approves from the caller with no signature, so a holder keeps the direct path.

## Reviewer notes

### Mechanism

The proxy runs the implementation 0x604a34798db956cd78fec52f857c728496692ec7. Its permit recovers the signer at line 148 and requires it to equal the owner at line 148; approve at line 113 grants the same allowance from the caller. The token's supply at this address is 19112876837772716874323 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ECDSA recovery against the owner, with no signature check on that account.
- Ruled out: a direct path for the same act: approve grants the same allowance from the caller.
- Ruled out: a closed path: the token has a supply at the block.
- Ruled out: a fault usable today: the permit only moves the owner's own allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
