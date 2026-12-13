---
id: contract-7545aa3e-signed-shortcut-lost
format: 2
title: Noop token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  code: bytecode
  code_url: https://etherscan.io/address/0x7545aa3e15b4fcc9c370295a6540664a9abd3696#code
  copies: 2
  family: 241bf239ebb64cd34c739c9f2be09e29
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 65
impact: liveness
action: Tell holders to approve spenders by direct call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: token-name
  call: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  fn: name()(string)
  args: []
  is: Noop
  says: the token is named Noop on chain
  for:
  - what
- id: permit-recover
  bytecode: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  has: 60015afa
  says: the code calls precompile 1 (ecrecover) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  bytecode: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  has: 6001600160a01b031684810361029657506102949350610b3b
  says: permit compares the recovered address with the owner and approves only on a match
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-invalid-signer
  bytecode: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  has: 6325c0072360e11b
  says: a mismatch reverts with ERC2612InvalidSigner (0x4b800e46)
  for:
  - notes
- id: permit-deadline
  bytecode: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  has: '84421161'
  says: permit reverts only when block.timestamp is past the signature's deadline, besides the signature check
  for:
  - what
- id: permit-selector
  selector: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit
  for:
  - notes
- id: no-1271
  bytecode: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  has: 6024359033610b3b
  says: approve passes CALLER as owner to the internal approve, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-pause
  selector: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  fn: paused()
  absent: true
  says: the token has no pause
  for:
  - what
- id: no-upgrade
  selector: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - what
- id: no-proxy
  storage: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - what
- id: pool-balance
  call: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '16095188158303321834945'
  says: the Uniswap v4 PoolManager holds NOOP, so the token is traded by users
  for:
  - whose
- id: issuer-token
  call: '0x3834fdcb55266515675b63d47120d27447bc721e'
  fn: token()(address)
  args: []
  is: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  says: the token's issuer contract names this address as its token
  for:
  - notes
- id: live-since
  call: '0x7545aa3e15b4fcc9c370295a6540664a9abd3696'
  fn: liveSince()(uint256)
  args: []
  is: '1791398663'
  says: goLive already ran (2026-10-07)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7545aa3e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Noop (NOOP) token (unverified, OpenZeppelin 5.x ERC20Permit by its error selectors): permit recovers
    with an all-gas ecrecover and accepts only the owner argument, no ERC-1271; direct approve works. Live: permit''s
    only guards are deadline, nonce and signature; no pause, proxy or upgrade. In use: issuer 0x3834…721e returns
    it from token(). PQ-19, INFORMATIONAL (re-rated from LOW), candidate (bytecode). Refuter agrees.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit at 0x17b checks only deadline, nonce and ecrecover==owner then calls _approve (0xb3b) with no other guard; approve passes CALLER; no 1271, pause or upgrade: path live"
  claims: "19e534c9cd6f84efcc62c30b2ce88f1ae6673cf220003d1a96241e80dad0306d"
related: []
---

## What happens

Noop lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. Permit is live: it checks only the signature, nonce and deadline, and the token has no pause or upgrade. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7545aa3e15b4fcc9c370295a6540664a9abd3696#code) recovers the signer with ecrecover, requires it to be the owner and never asks the owner's code (ERC-1271).
- [approve](https://etherscan.io/address/0x7545aa3e15b4fcc9c370295a6540664a9abd3696#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode, read from the disassembly. permit (0xd505accf, entry 0x17b) reverts with the expired-signature error when block.timestamp is past the deadline (0x1b2-0x1b8), increments the owner's nonce (slot 7 mapping), builds the EIP-712 permit digest with the standard Permit typehash, and recovers it at 0xbdc-0xc52 by a STATICCALL to precompile 1 with all remaining gas (PUSH1 1, GAS, STATICCALL). At 0x279-0x289 the recovered address must equal the owner argument, else it reverts with ERC2612InvalidSigner (0x25c00723 shifted left by one bit = 0x4b800e46); on a match it calls the internal approve (0xb3b), which writes allowance[owner][spender]. approve (0x095ea7b3, entry 0x7fe) calls the same internal approve with CALLER as owner and no signature. This is OpenZeppelin 5.x ERC20 + ERC20Permit (EIP-712 domain 'Noop', version '1'); the only extra functions are issuer, goLive(address) (issuer-only, once: liveSince is set), locker, VR and liveSince, none of which touch permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the code and permit has only the ecrecover comparison.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL forwards GAS, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a pause or closed path: there is no paused() selector, no proxy slot and no upgrade function; goLive is one-shot and already done (liveSince 1791398663, 2026-10-07) and does not gate permit.
- Ruled out: unused implementation: the address is not a proxy target; it is the token itself, its issuer contract's token() returns it, and the Uniswap v4 PoolManager holds about 16,095 NOOP.
- Ruled out: the copy with the same code (the row's family has 2 addresses) is not named in the dossier and is not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
