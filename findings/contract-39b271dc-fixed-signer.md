---
id: contract-39b271dc-fixed-signer
format: 2
title: Signed trades stop if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A trader can't make the fixed signer vouch if its account takes real code, and nothing replaces the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  code: bytecode
  code_url: https://etherscan.io/address/0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafe3917e40b7eb4dca79b4bc6d0645e82203a56c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy again with a
  new signer first.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  has: 6040830152606082015282805260015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  has: 6001600160a01b037f000000000000000000000000302c486f2375a2695529e396a39372af579dafae8116911603611ef657
  says: the recovered address is compared with the constant signer 0x302c486f, and a mismatch reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  data: '0x188d4d79'
  is: '0x000000000000000000000000302c486f2375a2695529e396a39372af579dafae'
  says: the contract reports the fixed signer address
  for:
  - justification
  - what
- id: signer-code
  code: '0x302c486f2375a2695529e396a39372af579dafae'
  is: empty
  says: the signer is a plain account today
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: 'permit2'
  call: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  fn: 'permit2()(address)'
  is: '0x000000000022d473030f116ddee9f6b43ac78ba3'
  says: 'the contract names Uniswap''s Permit2 as the way it takes tokens from a trader'
  for:
  - what
  - notes
- id: 'executor'
  call: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  fn: 'executioner()(address)'
  is: '0xcc12b218a415c24716f43141c53e7f1953e6bab9'
  says: 'the contract names one executor contract, fixed at deployment, that carries out its trades'
  for:
  - what
  - notes
- id: 'live'
  call: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  fn: 'isBricked()(bool)'
  is: false
  says: 'the contract is not switched off at the block, so its signed functions can run'
  for:
  - notes
- id: 'who-sends-a'
  call: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  data: '0xbcdc6f8700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xf645eedf'
  says: 'a call from any account to the first signed function is refused only at the signature check'
  for:
  - evidence-2
  - justification
  - notes
- id: 'who-sends-b'
  call: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  data: '0x585aaf8800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xf645eedf'
  says: 'a call from any account to the second signed function is refused only at the signature check'
  for:
  - evidence-2
  - justification
  - notes
- id: 'signer-nonce'
  nonce: '0x302c486f2375a2695529e396a39372af579dafae'
  is: '0'
  says: 'the signer account has sent no transaction'
  for:
  - notes
- id: executor-owner
  call: '0xcc12b218a415c24716f43141c53e7f1953e6bab9'
  fn: owner()(address)
  is: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  says: the executor is owned by this contract
  for:
  - notes
- id: owner-code
  code: '0xafe3917e40b7eb4dca79b4bc6d0645e82203a56c'
  is: empty
  says: 'the owner has no code'
  for:
  - notes
- id: owner-nonce
  nonce: '0xafe3917e40b7eb4dca79b4bc6d0645e82203a56c'
  min: 1
  says: 'the owner is an account that sends transactions'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-39b271dc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first: the signer keeps its account free of code
    (or uses only an EIP-7702 delegation), or the team redeploys with a new signer (the card was edited after this
    answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified escrow: one ecrecover with all remaining gas, compared with a signer fixed in the
    code (0x302c486f, plain, never sent), no ERC-1271 path, not bricked, 0 ETH. Re-rated from MEDIUM to INFORMATIONAL
    PQ-17. The refuter''s objection is corrected: the action now says to keep the signer free of real code or redeploy
    with a new signer; the reader also dropped ''over a typed message'', which no check showed. Stays a candidate
    (bytecode only).'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks rec, cmp and signer show an ecrecover compared with the immutable signer 0x302c486f, with a revert on mismatch; signer-code shows a plain account; eth shows 0 held"
  claims: "b78bae4ca573ec13eef3d62746cf49bf3a4691b2408dea9a4c84a250ba157fbe"
- who: "skylenet:T-01a2cad3-efca-726d-8a5a-22958802e4c7, DeepSeek"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares ecrecover with the immutable signer 0x302c486f; both signed calls refuse only at the signature check; not bricked; no ETH; signer and owner (nonce 2) are plain accounts"
  claims: "26449a335b574aeb080e4314470898c479cd679341d38bc994333f25d0fd5a63"
related: []
---

## What happens

This unverified contract settles token trades on a quote signed by one signer address fixed in its code. The signed call has no sender check; the trader can't make that signer vouch. If the signer's account takes real code, signed trades revert (an EIP-7702 delegation works). It holds no ETH.

## Evidence

- The [bytecode](https://etherscan.io/address/0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6#code) compares the recovered address with the constant signer and reverts on a mismatch.
- [Both signed functions](https://etherscan.io/address/0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6#code) have no sender check: a call from a different account is refused only at the signature check.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (not decompiled). Two external functions (selectors 0xbcdc6f87 and 0x585aaf88) take an order, a Permit2 transfer permission and two signatures. Each is non-reentrant, refuses when the owner has bricked the contract, builds an EIP-712 digest (0x1901 prefix, fixed domain separator, offset 7792), recovers it with the ecrecover precompile forwarding all gas (offset 8738-8741) and compares the result with the immutable 0x302c486f2375a2695529e396a39372af579dafae (offset 7883), reverting with 0x7d27b9b9 on a mismatch. CALLER is read only in the owner checks and as an event topic; nothing compares the sender with a signed or stored address, so the trader, a relayer or the signer's holder can send the call (who-sends-a, who-sends-b). Two other functions (0xde16148d, 0x76e94720) pass a trader's own Permit2 transfer on and never reach the signature check. The code writes four storage slots only (owner, pending owner, a reentrancy flag, the bricked flag), has no deposit or balance record and holds no ETH at the block, so nothing a trader hands over waits behind the signature: the call that checks it is the call that moves the tokens, and a refused signature reverts it whole. The signer and the owner (0xafe3917e…, which deployed it at block 23,535,995) are plain accounts; the executor 0xcc12b218… is a contract owned by this one (executor-owner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery passes GAS to the precompile (5a fa), so no PQ-14 issue.
- Ruled out: a proxy or upgrade path: no DELEGATECALL, EIP-1967 slots empty; the signer is a runtime constant.
- Ruled out: the signer already having code: it is an empty account with nonce 0 at the block (presumed live).
- Not shown: a signed call from start to end, which needs the signer's key; Etherscan lists no transaction to the contract after its deployment (not re-checkable here), so how it is used in practice is not known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: who sends the signed call, and so who loses when it is refused, isn't established (the census on #6011).
- 2026-12-28: #6112: answered who sends the signed call (any account: who-sends-a, who-sends-b) and what it holds (no ETH, no deposit or balance record; a refused signature reverts the whole call). The trader can't make the signer vouch, so it says `unfixed: third-party`; INFORMATIONAL stands, as nothing is held. Left in triage/ as a candidate.
- 2026-12-29: screened for a reader: "it holds nothing" now says what was read, no ETH (#209).
