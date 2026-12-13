---
id: firetoken-f0cb7baf-signed-shortcut-lost
format: 2
title: FireToken holders whose accounts take real code lose signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder that moves to real code loses only delegation by signature; the direct delegate call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  name: FireToken
  code: bytecode
  code_url: https://etherscan.io/address/0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xecb4118a02564efb3d5330a75b48b7f1159e00c3'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to delegate by calling delegate directly, not by signature.
evidence_level: bytecode
checks:
- id: signed
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000f0cb7bafc4dce55dcfd48e942ffa83807a10af7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c4c3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001be9b27d675fd1269673accf53319143927a2690f6832c50cdeba270a3c52bdab458698d4490ffd38bad6fdc3f92695cbe149541ee5a478d99f9d0928cc03d3b4c00000000000000000000000000000000000000000000000000000000000000000000000000000000f0cb7bafc4dce55dcfd48e942ffa83807a10af7b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000024587cde1e000000000000000000000000a07ff9b4e52dc6f7bd0fc0990c9d0d51fe4baccc00000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111'
  says: 'via Multicall3: a fresh key''s delegateBySig, then delegates(signer) returns 0x1111...1111: anyone submits
    a holder''s signature'
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  data: '0x82ad56cb0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000f0cb7bafc4dce55dcfd48e942ffa83807a10af7b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000245c19a95c000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000f0cb7bafc4dce55dcfd48e942ffa83807a10af7b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000024587cde1e000000000000000000000000ca11bde05977b3631167028862be2a173976ca1100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001111111111111111111111111111111111111111'
  says: 'via Multicall3: delegate(0x1111...1111), then delegates(Multicall3) returns 0x1111...1111, with no signature'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: zero
  call: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  data: '0xc3cda5200000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'PFV2::delegateBySig: invalid signature'
  says: 'a signature that recovers no address (r = s = 0) is refused with PFV2::delegateBySig: invalid signature'
  for:
  - evidence-1
  - justification
  - what
- id: nopause
  selector: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: no1271
  selector: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: guards
  bytecode: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  has: 504656323a3a64656c656761746542795369673a20696e76616c6964206e6f6e6365
  says: 'the code holds the revert string PFV2::delegateBySig: invalid nonce'
  for:
  - notes
- id: expiry
  bytecode: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  has: 504656323a3a64656c656761746542795369673a207369676e61747572652065787069726564
  says: 'the code holds the revert string PFV2::delegateBySig: signature expired'
  for:
  - notes
- id: gas
  bytecode: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  has: 5afa
  says: the code's STATICCALL follows GAS, forwarding all remaining gas
  for:
  - notes
- id: name
  call: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  fn: name()(string)
  is: FireToken
  says: name() returns FireToken
  for:
  - name
- id: no1271-legacy
  selector: '0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 isValidSignature(bytes,bytes) either
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-f0cb7baf, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FireToken (FIR), unverified (bytecode, so a candidate): delegateBySig recovers with ECDSA only
    (precompile staticcall, all gas; no ERC-1271, no pause), and delegate works by direct call, even from an account
    with code. Live: a fresh key''s delegateBySig succeeds at the block. 3.08M FIR exist. LOW -> INFORMATIONAL PQ-19,
    liveness. name FireToken from name(). The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned-block signed, direct and zero checks establish live signed delegation, surviving direct delegation and rejection of zero recovery; PQ-19 fits, and no duplicate is filed."
  claims: "0f4e56d52621c069a2b6508e474a823a5a3f791fd2ad113c6ddff748ba25ff70"
related: []
---

## What happens

FireToken lets a holder pick a vote delegate by a direct call, or by a signature any account can submit; the signed path is live. A holder whose account takes real code recovers as zero and its signature is refused; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b#code) sets the signer's delegate when any account submits its signature, and refuses one that recovers zero.
- [delegate](https://etherscan.io/address/0xf0cb7bafc4dce55dcfd48e942ffa83807a10af7b#code) sets the caller's own delegate with no signature.

## Reviewer notes

### Mechanism

Unverified code, 7,417 bytes, a Compound-style governance token (revert strings start PFV2::). delegateBySig(delegatee, nonce, expiry, v, r, s) recovers the signer of an EIP-712 Delegation digest whose domain is the name FireToken, chain 1 and this address; its revert strings name three guards: invalid signature, invalid nonce, signature expired. Run at the block through Multicall3: a fresh key's signature with nonce 0 and an expiry in 2100, submitted by Multicall3, makes delegates(signer) return the delegatee 0x1111...1111 in the same call; delegate(0x1111...1111) sent by Multicall3 makes delegates(Multicall3) return it with no signature; a signature with r = s = 0, which recovers nothing, reverts PFV2::delegateBySig: invalid signature. Under EIP-8151 ecrecover returns nothing for a signer with real code, so its signature meets the same revert, while an EIP-7702 delegation still recovers. The code has no pause function and no isValidSignature call (neither ERC-1271 selector), so the signed path is live and asks a holder with code no other way.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the code has neither isValidSignature selector.
- Ruled out: a dormant or closed path: no pause function, and the signed call succeeds at the block.
- Ruled out: a rated issue: the code's only STATICCALL forwards all remaining gas (GAS before STATICCALL), so no fixed gas amount; the signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
