---
id: chickentoken-297c338d-signed-shortcut-lost
format: 2
title: ChickenToken holders lose signed delegation once their accounts take real code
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
  address: '0x297c338da24beecd4c412a3537650ac9010ea628'
  name: ChickenToken
  code: bytecode
  code_url: https://etherscan.io/address/0x297c338da24beecd4c412a3537650ac9010ea628#code
  copies: 5
  family: df1b1339be282b4426ba2a638b5e0a55
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 74
impact: liveness
action: Tell holders that signed delegation stops once their account takes real code; the delegate call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  fn: name()(string)
  is: ChickenToken
  says: the token's own name is ChickenToken
  for:
  - name
- id: sigfn
  selector: '0x297c338da24beecd4c412a3537650ac9010ea628'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the signed delegation function
  for:
  - evidence-1
  - what
- id: directfn
  selector: '0x297c338da24beecd4c412a3537650ac9010ea628'
  fn: delegate(address)
  says: the code has a direct delegate function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  fn: DELEGATION_TYPEHASH()(bytes32)
  is: '0xe48329057bfd03d55e49b547132e39cffd9c1820ad7b9d4c5307691425d15adf'
  says: 'the signed message is a delegatee, a nonce and an expiry: the EIP-712 delegation type'
  for:
  - what
- id: sig-ok
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c992a708c32fb9f7f51b7a4a2b50da297ca70db05f7cded8eb7c4e5db8c4d13ad443d9895c51b334a085504be578daad8b8a47e91b9dc3416c7a4dc1b25d6427b'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a delegation signed by a fresh key is accepted, whoever sends it
  for:
  - evidence-2
  - what
- id: sig-zero
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'CHKN::delegateBySig: invalid signature'
  says: a recovery that returns no address reverts with invalid signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sig-nonce
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c992a708c32fb9f7f51b7a4a2b50da297ca70db05f7cded8eb7c4e5db8c4d13ad443d9895c51b334a085504be578daad8b8a47e91b9dc3416c7a4dc1b25d6427b'
  reverts_with: 'CHKN::delegateBySig: invalid nonce'
  says: the signature must carry the signer's current nonce
  for:
  - evidence-2
  - what
- id: sig-expired
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  data: '0xc3cda520000000000000000000000000258e30bd203471992a6cfb51700de337b92d377200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c750ceff325298702a36943b8d6a706efc531604cbeb804c1caf528ca53f7ede279648eab16f733e4574b53a1544c70db9ed29c897c3951a72bbdafbfd62dc52f'
  reverts_with: 'CHKN::delegateBySig: signature expired'
  says: a signature past its expiry reverts
  for:
  - evidence-2
  - what
- id: direct-call
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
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
  bytecode: '0x297c338da24beecd4c412a3537650ac9010ea628'
  has: 5b610a8e3382611856565b5056
  says: the delegate(address) entry passes the caller into the delegation routine
  for:
  - notes
- id: no-1271
  bytecode: '0x297c338da24beecd4c412a3537650ac9010ea628'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x297c338da24beecd4c412a3537650ac9010ea628'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-pause
  selector: '0x297c338da24beecd4c412a3537650ac9010ea628'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: supply
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  fn: totalSupply()(uint256)
  is: 580000000000000000000000000
  says: the token has a supply at this address
  for:
  - notes
- id: cap
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  fn: cap()(uint256)
  is: 580000000000000000000000000
  says: 'the cap equals the supply: minting is closed'
  for:
  - notes
- id: transfer
  logs: '0x297c338da24beecd4c412a3537650ac9010ea628'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26435050
  count: 1
  says: one CHKN transfer went through at block 26,435,050
  to: 26435050
  for:
  - evidence-3
- id: transfer-tx
  tx: '0xafe19300c7f704240749689829f376ce26467960799e8ba79feac48b60919882'
  to: '0x0c8c5891a41078cEF36970932D5C05DC1de7288b'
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
- id: holder-nonce
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  fn: nonces(address)(uint256)
  args:
  - '0x94039E06bCEee1B1A8108c46Be224C66Fc99C87e'
  is: 0
  says: the larger minter's account has never used the signed route
  for:
  - notes
- id: holder-checkpoints
  call: '0x297c338da24beecd4c412a3537650ac9010ea628'
  fn: numCheckpoints(address)(uint32)
  args:
  - '0x94039E06bCEee1B1A8108c46Be224C66Fc99C87e'
  is: 0
  says: the larger minter has never changed a delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-297c338d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ChickenToken (CHKN) at 0x297c338d, unverified code read at the block: delegateBySig rebuilds
    the EIP-712 delegation digest and recovers with all gas (GAS STATICCALL to the precompile), requiring a nonzero
    result; a direct delegate(address) pushes the caller into the same routine, so a holder sets its own delegate
    without a signature. No ERC-1271 selector is in the code, and the route is live (a fresh signed delegation succeeds
    from an unrelated sender; only the signer''s nonce and expiry guard it; no pause function in the dispatcher).
    PQ-19 migration notice, INFORMATIONAL rather than the study''s LOW. Refuter re-read the bytecode and agreed,
    noting that no-pause proves less than the sentence and that the supply/cap/holder checks support no part of
    the card; the card keeps the sentence because the refuter confirmed the whole ABI has no pause selector. Card
    checked with tools/verify_card.py; unverified code, so the card is a candidate.'
- who: "reader-69"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: delegateBySig recovers with all gas and sets the signer's delegate, delegate(address) sets it for the caller, no ERC-1271 path exists, and the route is live (a fresh signed delegation succeeds, only nonce and expiry guard it)."
  claims: "82903f52aa3f5fb17e7bb69ac574696e676141e2e8a6e54cf3b74f65206981cb"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: delegateBySig recovers with all gas and reverts on zero, a fresh signed delegation succeeds, delegate(address) needs none, and no ERC-1271 selector exists."
  claims: "82903f52aa3f5fb17e7bb69ac574696e676141e2e8a6e54cf3b74f65206981cb"
related: []
---

## What happens

ChickenToken sets a holder's delegate from an ECDSA signature anyone can submit, and the holder can call delegate itself. An account with real code loses the signed route; an EIP-7702 delegation does not. The route is live: no pause function exists, and the only window is the signer's own expiry.

## Evidence

- [ChickenToken's code](https://etherscan.io/address/0x297c338da24beecd4c412a3537650ac9010ea628#code) has delegateBySig beside a direct delegate, and no ERC-1271 check for a signer with code.
- [A signed delegation](https://etherscan.io/address/0x297c338da24beecd4c412a3537650ac9010ea628#code) by a fresh key works from any sender; one that recovers no address, a wrong nonce or a past expiry reverts.
- The token is in use: CHKN moved in block 26,435,050 ([transaction](https://etherscan.io/tx/0xafe19300c7f704240749689829f376ce26467960799e8ba79feac48b60919882)).

## Reviewer notes

### Mechanism

delegateBySig(address delegatee, uint256 nonce, uint256 expiry, uint8 v, bytes32 r, bytes32 s) rebuilds the EIP-712 digest from DOMAIN_TYPEHASH, keccak(name), chainid and address(this), and DELEGATION_TYPEHASH over (delegatee, nonce, expiry); it recovers with all gas (GAS STATICCALL to 0x1 at 0x0fda) and requires the result, so a zero result reverts with CHKN::delegateBySig: invalid signature. It then increments nonces[signer] (mapping at slot 0x0b), requires the argument to equal it, requires block.timestamp <= expiry, and calls the internal routine at 0x1856 with the recovered signer. delegate(address) (entry 0x044c) pushes CALLER and jumps to the same routine, so a direct call sets the caller's own delegate. The code has no pause, no setter for the delegation and no ERC-1271: nothing in the contract can close the signed route.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: No ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, so a signer with real code is never asked.
- Ruled out: Not the fixed-gas pattern: the ecrecover call forwards all gas (GAS STATICCALL at 0x0fda), so a 3,000-gas recovery is not the issue here.
- Ruled out: The cap equals the supply, so minting is closed; that does not touch the delegation route, and no role can switch delegation off.
- Ruled out: Four other addresses run this code; this card is about this address alone, which is in use: 74 calls in the 90 days to 2026-11-18 and a CHKN transfer at block 26,435,050.
- Ruled out: No holder I read has used the signed route: the larger minter has nonces 0 and numCheckpoints 0 at the block, so the route is unused there, not closed.
- Ruled out: No replay: the study lists none for this code, so nothing on this card rests on an execution.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
