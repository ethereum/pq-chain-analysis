---
id: contract-b8732b9b-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit but keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only when a holder moves to real code, and that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669#code
  copies: 229
  family: 7cf1e46fefefd1d5e1e7b425b06d5aea
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call once a holder account takes real code; permit stops working
  for it.
evidence_level: bytecode
checks:
- id: name
  call: '0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669'
  fn: name()(string)
  is: Tether USDT
  says: the token's name() returns Tether USDT
  for:
  - what
- id: permitsel
  selector: '0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - evidence-1
  - what
- id: approvesel
  selector: '0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - action
  - evidence-2
  - what
- id: cmp
  bytecode: '0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146106a157808a6040517f4b800e46
  says: permit compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner when
    they differ
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecrec
  bytecode: '0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669'
  has: 90855afa1580
  says: the recovery is a STATICCALL that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approvebody
  bytecode: '0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669'
  has: 5f8061036161073a565b905061036e818585610741565b6001
  says: approve calls _approve with _msgSender() as the owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8732b9b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified OpenZeppelin-5-style ERC20Permit whose name() returns ''Tether USDT'' (the card does
    not say whose it is): permit checks ECDSA only, no ERC-1271; direct approve stays open. PQ-19, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode evidence. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover vs owner revert (4b800e46), no 1271 selector, and approve calling _approve(_msgSender()) all found in the code at block 26438999; PQ-19 fits"
  claims: "bf9ba0e80a79cd8aaf56b419ac548786e6f9215a9fb6a35ebe4a5f89da6ddee4"
related: []
---

## What happens

This token, which calls itself Tether USDT, lets a holder approve a spender by a signed permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669#code) recovers the signer with ecrecover and reverts unless it is the owner named in the call; no ERC-1271 path.
- [approve](https://etherscan.io/address/0xb8732b9b88eaab4ff6611de61a9aaab2bf0bd669#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly; it matches OpenZeppelin 5's ERC20Permit. permit (0xd505accf) hashes the EIP-712 message, recovers the signer (internal call at 0x0629; ecrecover is a STATICCALL forwarding all gas at 0x10bb), compares it with the owner argument (0x0630-0x0662) and otherwise reverts with ERC2612InvalidSigner (0x4b800e46); on a match it calls _approve (0x0741). approve (0x095ea7b3, body at 0x0357) calls _approve(_msgSender(), spender, value), with _msgSender at 0x073a returning CALLER. The ERC-1271 selector 0x1626ba7e does not occur in the code, so a holder with real code has no signed path. The token has no owner, mint, pause or upgrade function and makes no CALL or DELEGATECALL.

### Checks

- Header facts: this address alone, at block 26,438,999; 229 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: an implementation used only by proxies: the address keeps its own state (totalSupply is 1e24 and eip712Domain names this address as the verifying contract) and is not a proxy.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (0x10ba-0x10bb), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a setter or admin that could change the check: the dispatcher has only the ERC-20, permit, nonces, DOMAIN_SEPARATOR and eip712Domain functions, and the code makes no CALL or DELEGATECALL.
- Ruled out: copies: the study counts 228 other addresses in this code family; the dossier names none, and each copy in use is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
