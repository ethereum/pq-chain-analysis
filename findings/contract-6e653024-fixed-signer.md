---
id: contract-6e653024-fixed-signer
format: 2
title: Pool's signed actions stop for good if its one fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, pool admins lose the co-signed call and can''t make it vouch; nothing replaces it.'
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
  family: 'dd3f0ebb66a0bbded204d47fee33369f'
value:
  usd: 83646
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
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
- id: "who-sends"
  tx: "0x351ce805c6b9fbb6b98c12e4c4aa064b0778c5204a6b320659da845043d46be4"
  to: "0x6e653024fe23e4a7f2a1c8e14c388f71dd44668f"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "exit"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000004600000000000000000000000006e653024fe23e4a7f2a1c8e14c388f71dd44668f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000384fffe58a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000006b316339eaf4edac4f7aa142504bff546310814300000000000000000000000039fd60c5d585644e2d6084b0d659adbe86d450ed00000000000000000000000066dd4c25dd0249c610e3a992807c4e04ab75797b000000000000000000000000815612815d7fb01b1e8a97fe4a0996e77245a3aa0000000000000000000000007a7148526bbce328ed92eb081ad1c4026ab6978300000000000000000000000083443bc737af694cd26fd961bc13d5982292edac000000000000000000000000de78d48e8572f45496132631808f1f4a8db3fa300000000000000000000000007b2ad6af37be6a77c95556d9453e4877b6a8437d00000000000000000000000027ca52818a435fd3a949fbb4ce7aacb8ce19d4d6000000000000000000000000ea3699d36d3618e411eb9e1dcb18800e26bfbbf5000000000000000000000000a0a7467b6d2216eca1bdfaccdaa465e47532c156000000000000000000000000ae33b5a52bf3801de6cb43643ad55afa66cc4ae40000000000000000000000005a17e6b71ff6bf4fdd3ff1a2f0b106dae0c04f710000000000000000000000006f74b0a18a64bd85dff55ea441e89e4d48b367cc0000000000000000000000003d5fb2963739974207f4829d37795803d543f05a0000000000000000000000008cb2d06e24da0ece6fb824ec4c53c554d6f753300000000000000000000000002bc98b4e3e2faa72ad581cd3cbc48518a657063900000000000000000000000049696da94f69a8bd657a182f943a34a1e6de643d000000000000000000000000a3aa6e119a42b5f608775360984d3721f12e3f2c000000000000000000000000f1c1cdf8a84a5e042eb2213623adaec37fe21eb6000000000000000000000000d7d121e06cb8e6bc333046470280d372bb5490cf0000000000000000000000009b6c689df6d21c1c585765199f418d2e2397ecf60000000000000000000000007a4a9b7d73cc376893ac8f7b24b21bb1433d7167000000000000000000000000a23cff7a4f319445e4584897941bf478b4931abc000000000000000000000000501901b1fef050c2d6a4acbdae449b0ab4c07f110000000000000000000000005ef9585e3a653243d30fc5c9c75e9812aa65a6b400000000000000000000000000000000000000000000000000000000000000000000000000000000ca11bde05977b3631167028862be2a173976ca110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000244d2301cc0000000000000000000000006e653024fe23e4a7f2a1c8e14c388f71dd44668f00000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a"
  says: "anyone pays the contributors back with no signature: 0xfffe58a2 with 26 of them named leaves the pool holding no ETH"
  for:
  - notes
  - what
  - whose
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
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: clone delegatecalls fixed code checking ecrecover == constant 0xaa0afc85 (bytecode), no bypass; state 0x020100, 46.35 ETH leaves via unsigned 0xfffe58a2; key no code; admins lose, unfixed third-party"
  claims: "e3318fbb504c95de5befda9401010368e09510f20ad6cf7295e594d8acd6d40a"
related: []
---

## What happens

This pool's signed actions all need an ECDSA signature from one key written into its fixed code. If that key's account takes real code, they stop for good and pool admins can't make it vouch. The 46.35 ETH held isn't touched: anyone can pay the contributors back without a signature.

## Evidence

- [The pool](https://etherscan.io/address/0x6e653024fe23e4a7f2a1c8e14c388f71dd44668f#code) delegates to fixed code that checks every signature against constant 0xaa0afc85.

## Reviewer notes

### Mechanism

The 107-byte clone delegatecalls the constant 0x273ca078 for every call, with no storage slot, so no upgrade. In that code one routine (0x2ffd) requires the message hash unused (mapping slot 0x11), a deadline not past, and the routine at 0x48ad, which hashes with the Ethereum Signed Message prefix, recovers with ecrecover and compares to the constant 0xaa0afc85 pushed at 0x3027. Seven signed paths jump to 0x2ffd (0xf83, 0x130f, 0x18ad, 0x1fad, 0x21e5, 0x272d, 0x2d10); each builds its hash from ADDRESS and CALLER, so no CALLER branch skips the recovery. The other CALLER==0xaa0afc85 comparisons (0x11c8, 0x3d91) guard separate direct-call functions, not a bypass of a signed one. The constant appears four times; no other signer is stored. Pool state slot0 = 0x020100 and it holds 46.35 ETH. Amended text: pool admins need the key's signature and lose the co-signed call when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 204 addresses run this code.
- Ruled out: a second signer or one in storage: the only signer constant is 0xaa0afc85 (four pushes) and the recovery routine is called from one site.
- Ruled out: a direct path past the recovery for the signer: CALLER is hashed into each signed message, and the CALLER==signer jumps (0x11c8 to 0x11d2, 0x3d91 to 0x34bd) are in direct-call functions.
- Ruled out: an upgrade: the clone's target is a constant.
- Ruled out: funds locked by the signer's migration: the refuter read that refund (fffe58a2) and claim (2d923501) take no signature and, called directly, bring the pool's 46.35 ETH and its UOS down to dust; the signed rescue (1fb75dbf) is not needed for them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
