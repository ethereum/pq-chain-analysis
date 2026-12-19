---
id: hmutable-a71361cb-signed-shortcut-lost
format: 2
title: hMU holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  name: Hmutable
  code: verified
  code_url: https://etherscan.io/address/0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9b5edffa26f812add2672f0a012c378f513ac4b3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Tell hMU holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-eq
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 448
  - 454
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit calls ecrecover with all gas and reverts unless the recovered address is the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: lib/solady/src/tokens/ERC20.sol
  line: 463
  has: sstore(keccak256(0x2c, 0x34), value)
  says: after the check, permit writes the owner's allowance for the spender
  for:
  - evidence-1
  - what
  - whose
- id: approve
  source: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 204
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  fn: totalSupply()(uint256)
  is: '99850469567145838562783'
  says: about 99,850 hMU are in supply, whose holders can sign permits
  for:
  - whose
- id: seeded
  call: '0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e'
  fn: seeded()(bool)
  is: 'true'
  says: the token's pool has been seeded and the token is live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a71361cb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hmutable (hMU): permit recovers with ECDSA against the named owner, all gas, no ERC-1271; approve
    is direct. PQ-19 notice, INFORMATIONAL (was LOW). Refuter agreed. Second issue found by author and refuter:
    Hmutable''s own isValidSignature (lines 229-235) accepts the stored owner''s ECDSA signature on approved hashes;
    added as its own rotate-signer row.'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit reverts InvalidPermit unless ecrecover equals owner (lines 448-454); approve direct; checks pass"
  claims: "60a745078fd1f66c9649c89666b58fd3a14f1f68dcae3363686232da697192c8"
- who: "skylenet:T-01a2645f-2eb8-7158-bd60-437e93290338, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit compares ecrecover result to owner (448-454); approve writes caller() allowance (186-203); supply 99,850.47 hMU at 18 dp"
  claims: "60a745078fd1f66c9649c89666b58fd3a14f1f68dcae3363686232da697192c8"
- who: "skylenet:T-01a26608-2e5f-7085-9286-4aa73d0398a9, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Solady permit compares ecrecover to the named owner (ERC20.sol 448-454) and reverts InvalidPermit; approve writes caller() (186-203); supply 99,850.47 hMU at 18 decimals"
  claims: "60a745078fd1f66c9649c89666b58fd3a14f1f68dcae3363686232da697192c8"
related: []
---

## What happens

The hMU token lets a holder approve a spender with an ECDSA-signed permit or by calling approve directly. Once a holder's account takes real code, its permits stop working; an EIP-7702 delegation keeps working, and a direct approve still does.

## Evidence

- [permit](https://etherscan.io/address/0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e#code) sets an allowance only when the address ecrecover returns equals the owner named in the call.
- [approve](https://etherscan.io/address/0xa71361cb0dd30ae39dc904714e57bc42d7b8d29e#code) sets the caller's own allowance without any signature.

## Reviewer notes

### Mechanism

permit (Solady ERC20, lines 389-467) builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals the owner argument (line 454); it then writes the allowance (line 463). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so the comparison fails. approve (line 186) writes the allowance of caller() (line 203) with no signature, so the holder keeps the act. Permit2's allowance is fixed at infinity for every holder and is untouched.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the permit staticcall passes gas() (line 448), and so does the ECDSA library used by isValidSignature.
- Ruled out: an ERC-1271 path for holders with code: permit has none, but approve is a direct path for the same act.
- Ruled out: a dormant token: the pool was seeded (seeded() is true) and the supply is in circulation (totalSupply about 99,850 hMU).
- Ruled out: the contract's own isValidSignature (Hmutable.sol lines 229-235) recovers the stored owner's key for armed digests; that is a separate issue of a replaceable stored key (owner 0x9b5e…4b3 can transferOwnership), not this card's permit path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
