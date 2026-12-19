---
id: fibswap-354c9228-rotate-signer-before-migrating
format: 2
title: Fibswap router must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the router's account takes real code; the owner can approve a new router.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x354c92287fc0e5bb16f6ddd9dc17c0580d1902cb'
  name: Fibswap
  code: verified
  code_url: https://etherscan.io/address/0x7f00ea75d789fc91dd908d865338116047c0eb4d#code
  proxy_of: '0x7f00ea75d789fc91dd908d865338116047c0eb4d'
  copies: 2
  family: 19db5f9c13d9d9a3b930ebf8bc01004b
  upgradeable: 'yes'
  admin: '0x2227b9626a312ac73cd3eed84738f05aebfb6074'
value:
  usd: 134
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new router key with setupRouter before the router's account moves to real code.
evidence_level: source
checks:
- id: caller
  source: '0x7f00ea75d789fc91dd908d865338116047c0eb4d'
  file: Fibswap.sol
  line: 3201
  has: if (!approvedRouters(msg.sender) || msg.sender != _args.params.router) {
  says: execute requires the caller to be the approved router named in the transfer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7f00ea75d789fc91dd908d865338116047c0eb4d'
  file: Fibswap.sol
  line: 3212
  has: if (_args.params.router != _recoverSignature(routerHash, _args.routerSignature)) {
  says: the router's signature must recover to the router
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x7f00ea75d789fc91dd908d865338116047c0eb4d'
  file: Fibswap.sol
  line: 3236
  has: return ECDSAUpgradeable.recover(ECDSAUpgradeable.toEthSignedMessageHash(_signed), _sig);
  says: the recovery is plain ECDSA with no ERC-1271 path
  for:
  - what
- id: approved
  call: '0x354c92287fc0e5bb16f6ddd9dc17c0580d1902cb'
  fn: approvedRouters(address)(bool)
  args:
  - '0xdaacf9758bceebb986faedde7e31569753bb903a'
  is: 'true'
  says: a router is approved at the block
  for:
  - what
- id: setup
  source: '0x7f00ea75d789fc91dd908d865338116047c0eb4d'
  file: Fibswap.sol
  lines:
  - 2787
  - 2792
  has: ) external onlyOwner {
  says: the owner approves new routers with setupRouter
  for:
  - action
  - justification
- id: owner
  call: '0x354c92287fc0e5bb16f6ddd9dc17c0580d1902cb'
  fn: owner()(address)
  is: '0x2227b9626a312ac73cd3eed84738f05aebfb6074'
  says: the owner is set to a live account
  for:
  - action
  - justification
- id: safe
  call: '0x2227b9626a312ac73cd3eed84738f05aebfb6074'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - notes
- id: notpaused
  call: '0x354c92287fc0e5bb16f6ddd9dc17c0580d1902cb'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-354c9228-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: execute (line 3004) calls _executeSanityChecks, which requires msg.sender to be an approved router
    equal to params.router (lines 3201-3202), then recovers the router''s signature over the transfer id with OpenZeppelin
    ECDSA (lines 3212, 3236) and reverts if it differs. The approved router at the block is 0xdaacf9758bceebb986faedde7e31569753bb903a.
    setupRouter (lines 2787-2792) is onlyOwner and approves a new router; the owner is a Safe 1.3.0 with threshold
    2. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute requires the approved router's plain-ECDSA signature (lines 3201, 3212, 3236), and the owner Safe can approve a new router via setupRouter, so INFORMATIONAL PQ-17 applies. Liveness is the right impact because removeLiquidity pays the router's balance by msg.sender, with no signature."
  claims: "110718896c5c6ba05ce4005d3789a32458a3ae11ddd4dad2ee0cbd8df59251a5"
related: []
---

## What happens

Fibswap pays out a cross-chain transfer when an approved router calls execute and the router's ECDSA signature over the transfer recovers to that router. If the router's account takes real code, the signature stops recovering and execute reverts for it; an EIP-7702 delegation keeps working.

## Evidence

- [_executeSanityChecks](https://etherscan.io/address/0x7f00ea75d789fc91dd908d865338116047c0eb4d#code) requires the caller to be the approved router and its ECDSA signature to recover to it.

## Reviewer notes

### Mechanism

execute (line 3004) calls _executeSanityChecks, which requires msg.sender to be an approved router equal to params.router (lines 3201-3202), then recovers the router's signature over the transfer id with OpenZeppelin ECDSA (lines 3212, 3236) and reverts if it differs. The approved router at the block is 0xdaacf9758bceebb986faedde7e31569753bb903a. setupRouter (lines 2787-2792) is onlyOwner and approves a new router; the owner is a Safe 1.3.0 with threshold 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: _recoverSignature calls ECDSA recover only (line 3236).
- Ruled out: a direct path without signature: execute always runs _executeSanityChecks (line 3006).
- Ruled out: paused: paused() is false at the block.
- Ruled out: fixed gas: the recovery is a plain ecrecover through OpenZeppelin ECDSA, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
