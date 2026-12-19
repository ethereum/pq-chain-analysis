---
id: liquiditygaugev6-7b6c14cc-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; a direct approve call from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b6c14ccca515d6d1f234054254bdced56ac173e'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7b6c14ccca515d6d1f234054254bdced56ac173e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code; an EIP-7702 delegation
  is not affected.
evidence_level: source
checks:
- id: recover
  source: '0x7b6c14ccca515d6d1f234054254bdced56ac173e'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: valid
  call: '0x7b6c14ccca515d6d1f234054254bdced56ac173e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 4102444800
  - 28
  - '0x760b4cb762eda0b79c41488a0557fe31eb21817def99ea3ed7cd980c787a6c6b'
  - '0x11a8f4a24082eb951d6a819dd191db63d9ab86d18e3f73f7662767392b95812c'
  is: true
  says: a valid ECDSA permit signature of a code-less owner is accepted
  for:
  - what
- id: stub
  call: '0x7b6c14ccca515d6d1f234054254bdced56ac173e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - 1000
  - 4102444800
  - 27
  - '0x760b4cb762eda0b79c41488a0557fe31eb21817def99ea3ed7cd980c787a6c6b'
  - '0x11a8f4a24082eb951d6a819dd191db63d9ab86d18e3f73f7662767392b95812c'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: an owner with code that answers the ERC-1271 magic value is refused
  for:
  - action
  - what
- id: approve
  call: '0x7b6c14ccca515d6d1f234054254bdced56ac173e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: the direct approve call from a holder succeeds
  for:
  - action
  - justification
- id: supply
  call: '0x7b6c14ccca515d6d1f234054254bdced56ac173e'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x7b6c14ccca515d6d1f234054254bdced56ac173e'
  fn: is_killed()(bool)
  is: true
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7b6c14cc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: check stub: vacuous (reverts for any non-signer even without code, and uses a code-override stub);
    replace with the whole-code absence check that ERC-1271 is never called; what-2: card should state the gauge
    is dormant but deposit stays open, not closed'
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works. The first refuter called the ERC-1271 stub check vacuous (a bad signature
    reverts for any non-signer) and wanted the word dormant; the card''s claim rests on the whole-source check,
    and it states plain read values.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); valid ECDSA permit succeeds, ERC-1271 stub owner reverts, approve works, supply 0 and killed true read"
  claims: "e3f02c896412cf7dbd85eba9a591611b53287d68521be1a26bee2c588293da5a"
related: []
---

## What happens

Permit accepts a signature only if ECDSA recovers the owner's address; a stub owner with ERC-1271 code is refused. Total supply reads 0 and the killed flag reads true; permit has a valid signature accepted anyway.

## Evidence

- [permit](https://etherscan.io/address/0x7b6c14ccca515d6d1f234054254bdced56ac173e#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

recover: permit compares the ecrecover result with the owner. valid: a throwaway key's signature is accepted. stub: the same call for an owner with ERC-1271-answering code reverts, so no ERC-1271 branch is reached. approve: the direct call from the holder succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No guard closes permit: valid passes with supply 0 and killed true (supply, killed).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
