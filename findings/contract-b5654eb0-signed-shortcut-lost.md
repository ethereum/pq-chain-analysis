---
id: contract-b5654eb0-signed-shortcut-lost
format: 2
title: eZUSD holders whose accounts take real code lose permit signatures
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed permit; approve stays open by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5654eb0e2a4cb1f2a4564a40ffbb24e2452e616'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5654eb0e2a4cb1f2a4564a40ffbb24e2452e616#code
  copies: 2
  family: 47a3125a64b4646ba23bd02fd9b43bcc
  upgradeable: 'no'
  admin: '0x94d58e48e92d8010a4b5b3ab0da63d2f7ea28157'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Approve spenders with a direct approve call from the account before moving it to real code, and stop signing
  permits.
evidence_level: bytecode
checks:
- id: permit
  selector: '0xb5654eb0e2a4cb1f2a4564a40ffbb24e2452e616'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xb5654eb0e2a4cb1f2a4564a40ffbb24e2452e616'
  fn: approve(address,uint256)
  says: the code has approve, a direct call that sets an allowance
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0xb5654eb0e2a4cb1f2a4564a40ffbb24e2452e616'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0xb5654eb0e2a4cb1f2a4564a40ffbb24e2452e616'
  fn: name()(string)
  is: Emission ZUSD
  says: the token is named Emission ZUSD
  for:
  - what
- id: symbol
  call: '0xb5654eb0e2a4cb1f2a4564a40ffbb24e2452e616'
  fn: symbol()(string)
  is: eZUSD
  says: the token symbol is eZUSD
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5654eb0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: eZUSD holders whose accounts take real code lose permit signatures. A signed shortcut (permit,
    signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice), was LOW. Filed as candidate. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks read permit (0xd505accf), approve (0x095ea7b3), no isValidSignature, name Emission ZUSD, symbol eZUSD; fits PQ-19 and the card states it is a bytecode candidate."
  claims: "ef658808bb409c4cdb203f6cffb4d344cd258291ca43ed1801f28d7233a3b415"
related: []
---

## What happens

Emission ZUSD (eZUSD) lets a holder set an allowance by an ECDSA permit signature or by calling approve. The token never asks the signer through ERC-1271, so a holder whose account takes real code can no longer permit; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0xb5654eb0e2a4cb1f2a4564a40ffbb24e2452e616#code) has the permit selector and no ERC-1271 isValidSignature selector.

## Reviewer notes

### Mechanism

Unverified code (bytecode only, no source or decompile read). It exposes permit(address,address,uint256,uint256,uint8,bytes32,bytes32) and approve, and has no isValidSignature selector. The scanner counted one ecrecover in the code. Not read: the permit body, so the recovered address comparison is inferred from the selector and the scanner count.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: ecrecover with a fixed gas: the call site forwards all gas (GAS before STATICCALL), so PQ-14 does not apply.
- Ruled out: balances held by the token: not read, so the card makes no claim about funds held.

### Questions

- The permit body is not read (unverified code); a source or decompile would confirm the recovered address is compared with the owner argument.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
