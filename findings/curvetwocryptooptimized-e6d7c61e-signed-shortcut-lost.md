---
id: curvetwocryptooptimized-e6d7c61e-signed-shortcut-lost
format: 2
title: Curve pool permit stops for LP holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until a holder moves the account to real code; the holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  name: CurveTwocryptoOptimized
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell LP holders to grant allowances by a direct approve call before moving their accounts to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit grants the allowance only when the signature recovers the owner the call names
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  file: CurveTwocryptoOptimized.vy
  lines:
  - 1408
  - 1409
  has: self._approve(_owner, _spender, _value)
  says: a matching permit only burns the nonce and records the allowance for that owner
  for:
  - what
- id: approve-direct
  source: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  file: CurveTwocryptoOptimized.vy
  line: 1361
  has: self._approve(msg.sender, _spender, _value)
  says: approve sets the same allowance from the caller, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lp-mint
  source: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  file: CurveTwocryptoOptimized.vy
  line: 542
  has: self.mint(receiver, d_token)
  says: a deposit mints this pool's own token to the depositor, so the pool is the LP token
  for:
  - what
- id: no-erc1271
  selector: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 entry point beside the recovery
  for:
  - evidence-2
- id: supply-zero
  call: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  fn: totalSupply()(uint256)
  is: 0
  says: no LP tokens are outstanding at the block
  for:
  - what
- id: coin0-zero
  call: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  fn: balances(uint256)(uint256)
  args:
  - 0
  is: 0
  says: the pool holds none of its first coin at the block
  for:
  - what
- id: coin1-zero
  call: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  fn: balances(uint256)(uint256)
  args:
  - 1
  is: 0
  says: the pool holds none of its second coin at the block
  for:
  - what
- id: token-name
  call: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  fn: name()(string)
  is: stTestCU
  says: the pool's own token is named stTestCU on chain
  for:
  - notes
- id: no-proxy-slot
  storage: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: team
  source: '0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3'
  file: CurveTwocryptoOptimized.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi the pool's author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe6d7c61e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-123, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Curve pool (token named stTestCU): its EIP-2612 permit recovers with Vyper 0.3.10''s builtin
    ecrecover, forwards all gas, and compares the result only with the _owner argument, so a holder whose account
    takes real code loses only permit while direct approve (line 1361) keeps working; an EIP-7702 delegation still
    recovers, and no ERC-1271 selector exists in the runtime code. PQ-19 (signed-shortcut-lost) re-rated LOW to
    INFORMATIONAL as a migration notice; no fixed-gas angle and nothing pauses permit. The pool is idle at the block
    (zero supply, zero balances, $0 held), so nobody is affected today, and the notice stays live because nothing
    closes the path. Author and refuter agree; the 90-day activity figure and copy count stay the scaffold''s reads
    the card does not claim; no correction was needed.'
- who: "reader-123"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit's sole recovery (CurveTwocryptoOptimized.vy:1406) must equal the named owner and approve (:1361) grants the same allowance by direct call; no ERC-1271 entry, no pause, and no other card covers it."
  claims: "ffe2439751ce5e906a9efcb891411520bce3c3163dde726cbc362fddd27bca6c"
related: []
---

## What happens

This idle Curve pool is also its LP token: a holder grants an allowance by a direct approve call or an offline permit. permit records the allowance only if the signature recovers the owner the call names. A holder whose account takes real code loses permit, keeps approve, and locks nothing.

## Evidence

- permit of the [verified source](https://etherscan.io/address/0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3#code) recovers the signature and requires it to return the owner the call names.
- The same allowance goes to the caller by [approve](https://etherscan.io/address/0xe6d7c61e6ad41f9901d7f932e34a7a52cc9358e3#code) with no signature; the code has no ERC-1271 entry point.

## Reviewer notes

### Mechanism

permit (lines 1366-1410) takes the owner as an argument, rejects a zero owner (line 1392), and recovers the signature from the EIP-2612 digest with the ecrecover precompile (line 1406). The compiler emits that recovery as a staticcall to the precompile with all gas forwarded (Vyper 0.3.10, the version in the pragma), so the higher recovery price alone breaks nothing: an owner whose account takes real code instead recovers as an empty value, the assertion against the named owner fails, and permit reverts; an EIP-7702 delegation still recovers. A matching permit only burns the nonce and sets that owner's allowance (lines 1408-1409). approve (line 1361) sets the same allowance from the caller with no signature, and transferFrom spends it. The verified source holds one recovery site and no ERC-1271 entry point. State at the block: total supply 0, both coin balances 0, the EIP-1967 implementation slot empty, and the pool's own token named stTestCU on chain. Nothing in the source pauses permit, so the signed path stands open for any future holder; the pool is idle, not dead.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with code: the final ERC-1271 selector is absent from the runtime code, and the verified source holds a single recovery (line 1406).
- Ruled out: A stored or fixed signer behind the comparison: the recovery is compared only with the owner the call names, and the contract keeps no key storage.
- Ruled out: A signature another party holds and the contract checks later: the signature is checked in the same call that uses it.
- Ruled out: Not implementation code behind a proxy: the EIP-1967 implementation slot is empty at the block and the row holds no copies.
- Ruled out: The signed path is not closed: the source has no pause and no kill, and a zero supply is not a gate; the pool is idle and open to any depositor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
