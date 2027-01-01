---
id: contract-7251febe-signer-key
format: 2
title: Swap router trusts one ECDSA operator key that its owner can replace
status: candidate
severity: LOW
justification: 'One live plain account owns the router and its ProxyAdmin: it can replace the operator key or upgrade.'
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7251febeabb01ec9de53ece7a96f1c951f886dd2'
  code: decompiled
  code_url: code/0xbc87c9cf36e7f0fbfc10cd4f3a16df4997f46aa3ab8310bbe48b7f0d7aad46c1.sol
  proxy_of: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbfd7909f709abdb12999fd541beba56e299c817d'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 3462
impact: funds-loss
action: From owner 0x66a2, call setOperator to retire the exposed key, and upgrade the router to a post-quantum
  route check.
evidence_level: bytecode
checks:
- id: sel-operator
  selector: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  fn: operator()
  says: the implementation exposes operator()
  for:
  - evidence-1
- id: sel-setoperator
  selector: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  fn: setOperator(address)
  says: the implementation has setOperator(address)
  for:
  - action
  - justification
- id: slot-operator
  storage: '0x7251febeabb01ec9de53ece7a96f1c951f886dd2'
  slot: '0x9a'
  is: '0x000000000000000000000000fe651ec9eeb964d814c8a628a6312462e9456712'
  says: the operator key is 0xfe651ec9
  for:
  - evidence-1
  - what
- id: owner
  call: '0x7251febeabb01ec9de53ece7a96f1c951f886dd2'
  fn: owner()(address)
  is: '0x66a2d663f73d151e7ef552196de163d8023bc39e'
  says: the router owner
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x66a2d663f73d151e7ef552196de163d8023bc39e'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
- id: replay-today
  replay: '0x1332b0f800c21c6f0b1cc9910a962bbfd9263271d340c04a54ccdce5eed385b1'
  run: today
  ok: true
  says: a real swap succeeds today
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0x1332b0f800c21c6f0b1cc9910a962bbfd9263271d340c04a54ccdce5eed385b1'
  run: eip8151_signer_code
  ok: false
  says: it fails when the operator has real code, so the operator signature gates it
  for:
  - evidence-2
  - what
- id: admin-owner
  call: '0xbfd7909f709abdb12999fd541beba56e299c817d'
  fn: owner()(address)
  is: '0x66a2d663f73d151e7ef552196de163d8023bc39e'
  says: the ProxyAdmin is owned by the router owner
  for:
  - action
  - justification
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7251febeabb01ec9de53ece7a96f1c951f886dd2'
  is: '746771707000000'
  says: router holds 0.00075 ETH
  for:
  - what
- id: flag-set
  storage: '0x7251febeabb01ec9de53ece7a96f1c951f886dd2'
  slot: '0x9e'
  is: '0x000000000000000000000001eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  says: the owner flag byte is 1
  for:
  - what
- id: flag-read
  call: '0x7251febeabb01ec9de53ece7a96f1c951f886dd2'
  data: '0x0a9aa6a9'
  is: '0000000000000000000000000000000000000000000000000000000000000001'
  says: the flag getter returns true
  for:
  - what
- id: vcl-revert
  bytecode: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  has: 621590d360ea1b
  says: the 'VCL' revert used while the flag is set
  for:
  - what
- id: unsigned-entry
  bytecode: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  has: 63016cba5f
  says: the second swap entry 0x016cba5f is dispatched
  for:
  - what
- id: flag-setter
  bytecode: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  has: 6321afdeee
  says: the owner-only flag setter 0x21afdeee is dispatched
  for:
  - notes
- id: claim-caller
  bytecode: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  has: 630a5ea466926114da9216903390
  says: claimTokens takes CALLER as the source
  for:
  - what
- id: no-1271
  bytecode: '0x85461e163c64f99a8709dff3bab0db808c358bd6'
  has: 1626ba7e
  absent: true
  says: no ERC-1271
  for:
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review10 (bytecode and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-7251febe-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): signed swaps rest on the ECDSA operator key 0xfe651ec9; a second entry
    without a signature check is shut at the block by an owner flag; one live plain account owns both the router
    and its ProxyAdmin and can replace the key by a setting; a forged route reaches only the router''s own ~$1.
    LOW. Re-rated MEDIUM to LOW. The first refuter''s objections were applied; a second round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setOperator is owner-only and the entry compares the recovered address with slot 0x9a; the real swap passes and fails with code at the operator; nothing shows whose the $1 is, so it stays a candidate."
  claims: "46c479c4decfacf827c4f9360e1365227f5f3ac78c5e11fd1f41969d938a979b"
related: []
---

## What happens

This router's signed swap entry runs a route only with a signature from its operator key, recovered with ECDSA; an unsigned entry is shut by an owner flag. A quantum attacker with that key signs routes the operator never approved; tokens come from the caller, so it reaches the router's own balance.

## Evidence

- [operator()](https://etherscan.io/address/0x7251febeabb01ec9de53ece7a96f1c951f886dd2#code) returns 0xfe651ec9, the only signer recovered in the router's recent swaps.
- [A real swap](https://etherscan.io/tx/0x1332b0f800c21c6f0b1cc9910a962bbfd9263271d340c04a54ccdce5eed385b1) succeeds today and fails when the operator's account has real code, so the route check rests on it.

## Reviewer notes

### Mechanism

Proxy 0x7251febe (EIP-1967) runs unverified code 0x85461e16. The swap entry 0xec5b999d hashes the route, recovers the signer with ECDSA and compares it with slot 0x9a, which operator() returns; at the block it is 0xfe651ec9, the only address recovered in 394 calls of the two-week window. A second swap entry 0x016cba5f reaches no recovery; at the block it reverts 'VCL' because an owner flag (slot 0x9e, byte 20, getter 0x0a9aa6a9) is set, and the owner-only setter 0x21afdeee can clear it. setOperator is owner-only. Tokens move through approveProxy.claimTokens with CALLER as the source, so a forged route spends the caller's own funds and the router's balance (0.000747 ETH and dust). Router owner and ProxyAdmin owner are the same plain account 0x66a2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: other users' approvals: every claimTokens call passes CALLER as the source.
- Ruled out: an ERC-1271 path: no 0x1626ba7e in the code, and the replay with code at the operator fails.
- Whose money: not shown. The router holds 0.00075 ETH, worth $1, left over from its users' swaps. No function to withdraw it was found in the decompiled code.

### Questions

- Whose is the $1 left in the router: the operator's, or that of the users whose swaps left it? The rating doesn't depend on it.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: whose read again and left open (#7059).
