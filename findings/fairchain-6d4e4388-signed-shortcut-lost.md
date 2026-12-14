---
id: fairchain-6d4e4388-signed-shortcut-lost
format: 2
title: Fairchain holders lose signed delegation once their accounts take real code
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
  address: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  name: Fairchain
  code: bytecode
  code_url: https://etherscan.io/address/0x6d4e4388c0d71740f99670bb58d37eb1480b4458#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5fce529a66e43fca22cf28f2fe0640be0bbbced4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Tell holders that signed delegation stops once their account takes real code; the delegate call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  fn: name()(string)
  is: Fairchain
  says: the token's own name is Fairchain
  for:
  - name
  - what
- id: sigfn
  selector: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegation function
  for:
  - evidence-1
  - what
- id: directfn
  selector: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  fn: delegate(address)
  says: the code has a direct delegate function
  for:
  - action
  - evidence-1
  - what
- id: typehash
  call: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  fn: DELEGATION_TYPEHASH()(bytes32)
  is: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: 'the signed message is a delegatee, a nonce and an expiry: the EIP-712 delegation type'
  for:
  - what
- id: sig-ok
  call: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bfbfed4f84b2d29014479b5b373044d51a0935238711d49d615a7fb47dec47985002c6cb9ad3dc076ecef25d4722620066cdd99db0bee1e9575cb6f1c3eaf878b'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a delegation signed by a fresh key is accepted, whoever sends it
  for:
  - evidence-2
  - what
- id: sig-zero
  call: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'FAC::delegateBySig: invalid signature'
  says: a recovery that returns no address reverts with invalid signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sig-nonce
  call: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001bfbfed4f84b2d29014479b5b373044d51a0935238711d49d615a7fb47dec47985002c6cb9ad3dc076ecef25d4722620066cdd99db0bee1e9575cb6f1c3eaf878b'
  reverts_with: 'FAC::delegateBySig: invalid nonce'
  says: the signature must carry the signer's current nonce
  for:
  - evidence-2
  - what
- id: sig-expired
  call: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b89f8680d70d669e2ab8ecb33c201b3f9ce677a79cf7b5a92f18e1a5c9f374733248de18749edb7a756277fc651e14859daf188055ba172708213610d428cfcef'
  reverts_with: 'FAC::delegateBySig: signature expired'
  says: a signature past its expiry reverts
  for:
  - evidence-2
  - what
- id: direct-call
  call: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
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
  bytecode: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  has: 5b610865338261165b565b5056
  says: the delegate(address) entry passes the caller into the delegation routine
  for:
  - notes
- id: no-1271
  bytecode: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: transfer
  logs: '0x6d4e4388c0d71740f99670bb58d37eb1480b4458'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26434219
  to: 26434219
  count: 1
  says: one FAC transfer went through at block 26,434,219
  for:
  - evidence-3
- id: transfer-tx
  tx: '0x4337bb6777b0b05a4493b5b0e2ed0662a757bb1d8b8b13a1049193d8679cc742'
  to: '0x7a250d5630B4cF539739dF2C5dAcb4c659F2488D'
  ok: true
  says: the transaction in that block succeeded
  for:
  - evidence-3
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change makes ecrecover return nothing only for an account with real code, and a 7702 delegation still
    recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d4e4388, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fairchain (FAC), unverified (bytecode and decompile; live calls back it): delegateBySig recovers
    the signer with all-gas ecrecover and checks recovery, nonce and expiry only, no ERC-1271 or code-size branch;
    delegate(address) runs the same routine for the caller. A holder whose account takes real code loses only the
    signed route: PQ-19, INFORMATIONAL (the old row said LOW). In use: a FAC transfer at block 26,434,219. Refuter
    agreed on every part. Candidate: bytecode evidence. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: calls at the block: a fresh key's delegateBySig passes, zero recovery, wrong nonce and expiry revert; delegate(address) passes the caller to the same routine; no ERC-1271 selector in any form"
  claims: "af61244fcab520a6d7b9bacd62db23969fbbe6d211dcedb904dc7b05102eb041"
related: []
---

## What happens

Fairchain (FAC) sets a holder's delegate from an ECDSA signature anyone can submit, and the holder can call delegate itself. An account with real code loses the signed route; an EIP-7702 delegation does not. The route is live: a fresh signature works, and only the signer's nonce and expiry guard it.

## Evidence

- [Fairchain's code](https://etherscan.io/address/0x6d4e4388c0d71740f99670bb58d37eb1480b4458#code) has delegateBySig beside a direct delegate, and no ERC-1271 check for a signer with code.
- [A signed delegation](https://etherscan.io/address/0x6d4e4388c0d71740f99670bb58d37eb1480b4458#code) by a fresh key works from any sender; one that recovers no address, a wrong nonce or a past expiry reverts.
- The token is in use: FAC moved in block 26,434,219 ([transaction](https://etherscan.io/tx/0x4337bb6777b0b05a4493b5b0e2ed0662a757bb1d8b8b13a1049193d8679cc742)).

## Reviewer notes

### Mechanism

delegateBySig(address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s) rebuilds the EIP-712 digest from DOMAIN_TYPEHASH, keccak(name), chainid and address(this), and DELEGATION_TYPEHASH over (delegatee, nonce, expiry); it recovers with all gas (GAS STATICCALL at 0x0e31) and requires a nonzero result, else FAC::delegateBySig: invalid signature. It then increments the signer's nonce, requires the argument to equal it, requires block.timestamp <= expiry, and runs the internal delegation routine at 0x165b with the recovered signer. delegate(address) (entry 0x085b) pushes CALLER and jumps to the same routine, so a direct call sets the caller's own delegate. The code has no pause and no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: the fixed-gas pattern: the only STATICCALL forwards all gas (GAS STATICCALL at 0x0e31).
- Ruled out: a closed route: no paused() selector in the code, and a fresh signed delegation succeeds at the block.
- Ruled out: a replay: the study lists none for this code; nothing here rests on an execution under the change.
- Ruled out: copies: the dossier lists none; this card is about this address alone, which had 12 calls in the 90 days to the block.
- Ruled out: whose money: the contract holds no ETH or priced tokens; it is a token whose holders delegate votes, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
