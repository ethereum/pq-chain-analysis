---
id: contract-871a6c4f-rotate-signer-before-migrating
format: 2
title: New depositors need a signer key that must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can then set a new signer or turn the whitelist
  off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  code: bytecode
  code_url: https://etherscan.io/address/0x871a6c4f6c59717f24f5f2468f7cdad562b632c9#code
  proxy_of: '0x39161651f6bab7b3d101121a9c05057e96880a81'
  copies: 1
  upgradeable: 'yes'
  admin: '0x686103772635b9930529b4525685b1b2898c392d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the signer key's account moves to real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000039161651f6bab7b3d101121a9c05057e96880a81'
  says: the proxy runs the code at 0x39161651
  for:
  - evidence-2
- id: signer
  call: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  fn: signer()(address)
  is: '0x686103772635b9930529B4525685B1b2898C392d'
  says: the stored signer key at the block
  for:
  - action
  - evidence-2
  - what
- id: signer-slot
  storage: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  slot: '0x6'
  is: '0x000000000000000000000000686103772635b9930529b4525685b1b2898c392d'
  says: slot 6, which bind compares the recovered address with, holds the signer
  for:
  - evidence-1
- id: owner
  call: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  fn: owner()(address)
  is: '0x686103772635b9930529B4525685B1b2898C392d'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
- id: signer-eoa
  code: '0x686103772635b9930529b4525685b1b2898c392d'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
- id: signer-live
  nonce: '0x686103772635b9930529b4525685b1b2898c392d'
  min: 1070
  says: 'the signer account has sent at least 1,070 transactions: a live key'
  for:
  - evidence-2
- id: wl-on
  call: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  fn: whitelistEnabled()(bool)
  is: 'true'
  says: the whitelist is on at the block
  for:
  - evidence-2
  - what
- id: bind-ok
  call: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  data: '0x333b6fb30000000000000000000000000000000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041ca3abf1623006c3252683ac776438544d23dbfc47f9c18f270b62b1fa8e9e0595cf3fa8b969f85fc3e548779ac66ba1902a1693e46dab54af116cb78af69f9ca1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  is: 0x
  says: with the signer slot stubbed to a test key, bind accepts that key's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: bind-bad
  call: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  data: '0x333b6fb30000000000000000000000000000000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041ca3abf1623006c3252683ac776438544d23dbfc47f9c18f270b62b1fa8e9e0595cf3fa8b969f85fc3e548779ac66ba1902a1693e46dab54af116cb78af69f9ca1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: the same signature from a key that is not the stored signer reverts InvalidSignature()
  for:
  - evidence-1
  - what
- id: deposit-gated
  call: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  data: '0xbddf53f300000000000000000000000000000000000000000000000000000000000f42400000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x584a7938'
  says: a deposit (selector 0xbddf53f3) from an address that has not bound reverts NotWhitelisted() while the whitelist
    is on
  for:
  - what
- id: rotate
  call: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  is: 0x
  says: the owner can set a new signer with setSigner
  for:
  - action
  - justification
  - what
- id: rotate-guarded
  call: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  data: '0x6c19e7830000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: setSigner is owner-only (OwnableUnauthorizedAccount for anyone else)
  for:
  - notes
- id: wl-off
  call: '0x871a6c4f6c59717f24f5f2468f7cdad562b632c9'
  data: '0x052d9e7e0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x686103772635b9930529b4525685b1b2898c392d'
  is: 0x
  says: the owner can turn the whitelist off with setWhitelistEnabled(false)
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-871a6c4f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: turning the whitelist off does not let addresses bind (bind reverts NotWhitelisted when
    it is off); it removes the need to bind. Say: ''no new address can deposit until the owner sets a new signer
    or turns the whitelist off.'' (the card was edited after this answer)'
- who: reader-110, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vault entry proxy (runs 0x39161651, unverified; bytecode evidence, so a candidate): while the
    whitelist is on, USDC deposits need a prior bind, and bind accepts only an ECDSA signature recovering to the
    stored signer (slot 6), with no ERC-1271 path. The signer, also the owner, has no code and is live; setSigner
    is owner-only. A migration notice, INFORMATIONAL. The refuter objected that turning the whitelist off does not
    let new addresses bind (bind reverts NotWhitelisted then), only removes the need to; the sentence now says no
    new address can deposit until the owner sets a new signer or turns the whitelist off. Resubmitted and accepted.'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: bind recovers to stored signer slot 6 (signer-slot, bind-ok, bind-bad); setSigner is owner-only and live; no ERC-1271 selector in the implementation; a bound caller's deposit reaches the USDC pull at the block."
  claims: "27360d381c6c36214785dd21a7656c72e1dbaea2867ec0cd9e1fc8cdcbf2c1c0"
related: []
---

## What happens

This vault entry takes USDC deposits only from addresses that bound a code signed by its signer key, while its whitelist is on, as it is now. If the signer's account moves to real code, no new address can deposit until the owner sets a new signer or turns the whitelist off.

## Evidence

- [The code](https://etherscan.io/address/0x39161651f6bab7b3d101121a9c05057e96880a81#code) accepts a bind only when the ECDSA signature recovers to the stored signer.
- [The proxy](https://etherscan.io/address/0x871a6c4f6c59717f24f5f2468f7cdad562b632c9#readProxyContract) has its whitelist on; its signer and owner are one account without code, still in use.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind an ERC1967 proxy. bind(bytes32 code, bytes sig) (selector 0x333b6fb3, body at 0x0d18) requires the whitelist flag (slot 5, bit 168), that the caller has not bound (mapping slot 8) and the code is unused (mapping slot 7); it hashes abi.encode(caller, code) with no EIP-191 prefix, recovers with ECDSA (STATICCALL to precompile 1 with all gas at 0x23cd) and reverts InvalidSignature unless the result equals slot 6 (signer). On success it stores code->caller and caller->code. The deposit function 0xbddf53f3 (body at 0x113b) reverts NotWhitelisted when the flag is on and the caller has no binding, then pulls USDC from the caller. setSigner and setWhitelistEnabled are owner-only; the owner is the signer account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the bind recovers with ECDSA and compares with slot 6 only; no isValidSignature selector (0x1626ba7e) is dispatched.
- Ruled out: a second way to bind: slot 8 is written only in bind (0x0e69); the owner can instead turn the whitelist off, which the card says.
- Ruled out: a fixed gas amount: the recovery call passes GAS, all remaining gas.
- Ruled out: the implementation 0x39161651 alone: its row was removed as code not in use on its own; this proxy is the address in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
