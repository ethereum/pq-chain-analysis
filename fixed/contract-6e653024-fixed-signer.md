---
id: contract-6e653024-fixed-signer
format: 2
title: Pool's signed actions stop for good if its one fixed signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the one signer moves its own account to real code; the key is a constant with no update.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e653024fe23e4a7f2a1c8e14c388f71dd44668f'
  code: bytecode
  code_url: https://etherscan.io/address/0x6e653024fe23e4a7f2a1c8e14c388f71dd44668f#code
  copies: 204
  family: dd3f0ebb66a0bbded204d47fee33369f
value:
  usd: 83646
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep key 0xaa0afc85 without real code (an EIP-7702 delegation keeps working), or finish any signed rescue
  first.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x6e653024fe23e4a7f2a1c8e14c388f71dd44668f'
  has: 73273ca078df99670c5613522cc32703cf7f473dfd903660008237602081368185600019f4
  says: the pool delegatecalls a constant code address
  for:
  - evidence-1
  - justification
  - what
- id: const
  bytecode: '0x273ca078df99670c5613522cc32703cf7f473dfd'
  has: 73aa0afc85bc509270345bb579e6b3f4dffe4d8777
  says: the signer 0xaa0afc85 is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  bytecode: '0x273ca078df99670c5613522cc32703cf7f473dfd'
  has: 61304273aa0afc85bc509270345bb579e6b3f4dffe4d877783836148ad56
  says: the shared signature routine checks the recovered signer against 0xaa0afc85
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prefix
  bytecode: '0x273ca078df99670c5613522cc32703cf7f473dfd'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3634
  says: signatures are over an Ethereum Signed Message hash
  for:
  - what
- id: callerbind
  bytecode: '0x273ca078df99670c5613522cc32703cf7f473dfd'
  has: '203033'
  says: signed hashes include the contract address and the caller
  for:
  - what
- id: signer
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - justification
- id: signernonce
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 223
  says: the signer is a used key
  for:
  - action
- id: state
  storage: '0x6e653024fe23e4a7f2a1c8e14c388f71dd44668f'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000020100'
  says: pool state word at the block
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6e653024fe23e4a7f2a1c8e14c388f71dd44668f'
  is: '46352840455163776919'
  says: the pool holds 46.35 ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-6e653024, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pool clone: seven signed actions recover one signer fixed as a constant (0xaa0afc85);
    the CALLER==signer jumps sit in direct-call functions, so none skips the signature. Refund and claim take no
    signature and, per the refuter''s read, empty the pool''s ETH and UOS to dust; so the signer''s migration stops
    the signed actions only: liveness. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The reader replaced the author''s
    open question with the refuter''s answer.'
related: []
---

## What happens

This pool runs fixed code whose signed actions all need an ECDSA signature from one key, 0xaa0afc85, written into the code. The caller is bound into the signed message, so even the key's own direct call needs the signature. Once that account takes real code, these actions stop for good.

## Evidence

- [The pool](https://etherscan.io/address/0x6e653024fe23e4a7f2a1c8e14c388f71dd44668f#code) delegates to fixed code that checks every signature against constant 0xaa0afc85.

## Reviewer notes

### Mechanism

The 107-byte clone delegatecalls the constant 0x273ca078 for every call, with no storage slot, so no upgrade. In that code one routine (0x2ffd) requires the message hash unused (mapping slot 0x11), a deadline not past, and the routine at 0x48ad, which hashes with the Ethereum Signed Message prefix, recovers with ecrecover and compares to the constant 0xaa0afc85 pushed at 0x3027. Seven signed paths jump to 0x2ffd (0xf83, 0x130f, 0x18ad, 0x1fad, 0x21e5, 0x272d, 0x2d10); each builds its hash from ADDRESS and CALLER, so no CALLER branch skips the recovery. The other CALLER==0xaa0afc85 comparisons (0x11c8, 0x3d91) guard separate direct-call functions, not a bypass of a signed one. The constant appears four times; no other signer is stored. Pool state slot0 = 0x020100 and it holds 46.35 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 204 addresses run this code.
- Ruled out: a second signer or one in storage: the only signer constant is 0xaa0afc85 (four pushes) and the recovery routine is called from one site.
- Ruled out: a direct path past the recovery for the signer: CALLER is hashed into each signed message, and the CALLER==signer jumps (0x11c8 to 0x11d2, 0x3d91 to 0x34bd) are in direct-call functions.
- Ruled out: an upgrade: the clone's target is a constant.
- Ruled out: funds locked by the signer's migration: the refuter read that refund (fffe58a2) and claim (2d923501) take no signature and, called directly, bring the pool's 46.35 ETH and its UOS down to dust; the signed rescue (1fb75dbf) is not needed for them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
