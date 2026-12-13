---
id: contract-8984444c-signed-shortcut-lost
format: 2
title: NINJA token holders lose signed delegation once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed route, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  code: bytecode
  code_url: https://etherscan.io/address/0x8984444c8d85f567eafdcdd1dabc0d693d48961b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf6dfb8e2fb058c53d20da3d682228e039bffb62'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 77
impact: liveness
action: Tell holders that signed delegation stops once their account takes real code; the delegate call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  fn: symbol()(string)
  is: NINJA
  says: the token's symbol is NINJA
  for:
  - what
- id: sigfn
  selector: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegation function
  for:
  - evidence-1
  - justification
  - what
- id: directfn
  selector: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  fn: delegate(address)
  says: the code has a direct delegate function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  call: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  fn: DELEGATION_TYPEHASH()(bytes32)
  is: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: 'the signed message is a delegatee, a nonce and an expiry: the EIP-712 delegation type'
  for:
  - what
- id: sig-ok
  call: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b50cd701b9b8d1e4a14f550891a34a8ac988c6d76d3475eeb948218f3cd981e603181c21f962939fb733ca7471fdac6898b92596255e6fa2a1695033933281fc8'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a delegation signed by a fresh key for its own votes is accepted, whoever sends it
  for:
  - evidence-2
  - what
  - whose
- id: sig-zero
  call: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'NINJA::delegateBySig: invalid signature'
  says: a recovery that returns no address reverts with invalid signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sig-nonce
  call: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001ccab2bb1fc5afde9c208fd6e3f8203810994a128d128fc8962f1637a14094c92b4bdf9c9d0825b987803ed0f1c4edea5ab204c2b47be7b2fecc8f130ab3388e11'
  reverts_with: 'NINJA::delegateBySig: invalid nonce'
  says: the signature must carry the signer's current nonce
  for:
  - evidence-2
  - what
- id: sig-expired
  call: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001be93721652aec0f69e238f4d029be87c80d4f568c57f58fa41e42438da34411e821badbc3fb99e49d9f5db7875022e621e6db17bdc7ff3cbd45de47b7e6a16136'
  reverts_with: 'NINJA::delegateBySig: signature expired'
  says: a signature past its expiry reverts
  for:
  - evidence-2
  - what
- id: direct-call
  call: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  fn: delegate(address)()
  args:
  - '0x258E30bd203471992A6CFB51700DE337b92d3772'
  from: '0x0000000000000000000000000000000000000002'
  is: 0x
  says: a direct delegate call from any address succeeds with no signature
  for:
  - action
  - justification
  - what
- id: direct-caller
  bytecode: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  has: 5b610e04338261272f56
  says: the delegate(address) entry passes the caller into the delegation routine, so each holder delegates its
    own votes
  for:
  - whose
- id: no-1271
  bytecode: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-pause
  selector: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: holder-transfer
  logs: '0x8984444c8d85f567eafdcdd1dabc0d693d48961b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000008e381a0b59686ad12c90939bca5e1bcbf4eeb3cb'
  from: 26436830
  to: 26436830
  count: 1
  says: a holder account sold NINJA at block 26,436,830
  for:
  - evidence-3
  - whose
- id: holder-7702
  code: '0x8e381a0b59686ad12c90939bca5e1bcbf4eeb3cb'
  is: delegation
  says: that holder is a user account with an EIP-7702 delegation, not the token's operator
  for:
  - whose
- id: transfer-tx
  tx: '0x47f71034096a75b544bb594417bd3aa3800ae2e88eea8758842180192661efc5'
  to: '0xac4c6e212a361c968f1725b4d055b47e63f80b75'
  ok: true
  says: the transaction in that block succeeded
  for:
  - evidence-3
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change makes ecrecover return nothing only for an account with real code, and a 7702 delegation still
    recovers
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8984444c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NINJA token (Sushi-style), unverified: delegateBySig uses ECDSA only, with no ERC-1271 path and no
    pause, guarded by the signer''s nonce and expiry; delegate still works directly. Candidate INFORMATIONAL PQ-19
    from bytecode, live. whose users: each holder delegates only its own votes; the owner contract holds about 83%
    but has no delegate function. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers with no ERC-1271 path (sig-ok, sig-zero, no-1271) beside direct delegate (direct-call); no pause selector, so the route is live as stated"
  claims: "ae9a06ea8b3ba85612ac5b4e193af5fb5742af6fcd28196695bbdea52faa4182"
related: []
---

## What happens

The NINJA token sets a holder's vote delegate from an ECDSA signature anyone can submit, and the holder can call delegate itself. An account with real code loses the signed route; an EIP-7702 delegation keeps it. The route is live: there is no pause, and only the signer's nonce and expiry guard it.

## Evidence

- [The token's code](https://etherscan.io/address/0x8984444c8d85f567eafdcdd1dabc0d693d48961b#code) has delegateBySig beside a direct delegate, and no ERC-1271 check for a signer with code.
- [A signed delegation](https://etherscan.io/address/0x8984444c8d85f567eafdcdd1dabc0d693d48961b#code) by a fresh key works from any sender; one that recovers no address, a wrong nonce or a past expiry reverts.
- The token is in use: NINJA moved in block 26,436,830 ([transaction](https://etherscan.io/tx/0x47f71034096a75b544bb594417bd3aa3800ae2e88eea8758842180192661efc5)).

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode at the block. delegateBySig (selector 0xc3cda520) rebuilds the EIP-712 digest from DOMAIN_TYPEHASH, keccak(name), chainid and address(this), and DELEGATION_TYPEHASH over (delegatee, nonce, expiry); it recovers with all gas (GAS STATICCALL to 0x1 at 0x1810) and requires a nonzero result (NINJA::delegateBySig: invalid signature), then requires the nonce to equal nonces[signer] and block.timestamp <= expiry, and delegates the signer's votes. delegate(address) (entry 0x0dfa) pushes CALLER and jumps to the same routine at 0x272f, so a direct call sets the caller's own delegate with no signature. The dispatcher has no pause, no ERC-1271 selector and no setter touching delegation; the owner (a MasterChef-style contract at 0xdf6d...fb62) can only mint, renounce or transfer ownership.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, so a signer with real code is never asked.
- Ruled out: The fixed-gas pattern: the recovery forwards all gas (GAS STATICCALL at 0x1810).
- Ruled out: A closed route: a fresh signed delegation succeeds from an unrelated sender at the block; the dispatcher has no pause selector, and the owner's functions (mint, transferOwnership, renounceOwnership) do not touch delegation.
- Ruled out: No replay: the study lists none for this code, so nothing on this card rests on an execution.
- Ruled out: Source: neither Etherscan nor Sourcify has verified source for this address on 2026-12-13, so the card stays bytecode evidence.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
