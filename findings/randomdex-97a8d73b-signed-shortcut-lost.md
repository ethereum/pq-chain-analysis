---
id: randomdex-97a8d73b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit works only through ECDSA; the holder's direct approve keeps working, so only the signed route
  is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97a8d73bdc5cc23d268e871fe1018893d543e832'
  name: RandomDEX
  code: verified
  code_url: https://etherscan.io/address/0x97a8d73bdc5cc23d268e871fe1018893d543e832#code
  copies: 2
  family: ade53c83154b0d405326dd445387347b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: supply
  call: '0x97a8d73bdc5cc23d268e871fe1018893d543e832'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: permitok
  call: '0x97a8d73bdc5cc23d268e871fe1018893d543e832'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000100000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b4f941a4d4668fb4a1f2c97cf4102a4cd0301f02d948e9e108ab7e00b29d99733077fcce8a31dc63cfcd26b77b84b2d9ead39378747c3a3f0feea9ef63e822fb0'
  is: 0x
  says: a permit signed by the owner's key is accepted
  for:
  - what
- id: permitbad
  call: '0x97a8d73bdc5cc23d268e871fe1018893d543e832'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000100000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b4f941a4d4668fb4a1f2c97cf4102a4cd0301f02d948e9e108ab7e00b29d997330000000000000000000000000000000000000000000000000000000000000005'
  reverts_with: '0x4b800e46000000000000000000000000b23fa07e4ad1df7d165b7274668dec019eb7b3c40000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: a permit with a wrong signature reverts
  for:
  - justification
  - what
- id: permitstub
  call: '0x97a8d73bdc5cc23d268e871fe1018893d543e832'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000100000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b4f941a4d4668fb4a1f2c97cf4102a4cd0301f02d948e9e108ab7e00b29d997330000000000000000000000000000000000000000000000000000000000000005'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46000000000000000000000000b23fa07e4ad1df7d165b7274668dec019eb7b3c40000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: the same wrong signature still reverts when the owner address holds code that answers the ERC-1271 magic
    value
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x97a8d73bdc5cc23d268e871fe1018893d543e832'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1000000000000000000000000000000000000002'
  - 5
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  says: the holder's direct approve succeeds
  for:
  - justification
  - what
- id: name
  source: '0x97a8d73bdc5cc23d268e871fe1018893d543e832'
  file: contracts/RandomDEX.sol
  line: 15
  has: contract RandomDEX is
  says: the contract's declaration
  for:
  - name
- id: recover
  source: '0x97a8d73bdc5cc23d268e871fe1018893d543e832'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner; no other signature check in
    the function
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x97a8d73b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-1/header: card says Code: verified but the code is unverified (dossier verified false);
    fix the header to bytecode; the card does not state that the token is dormant (supply 0, no calls, $0); it must
    say so; action is empty (the card was edited after this answer)'
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works. The first refuter disagreed on the header (verified code) and the missing
    name; the author rewrote the card as a verified-code card with the contract name and source checks.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover and reverts unless signer==owner (ERC20Permit.sol:61-64); permitstub reverts identically with ERC-1271 stub code; approve succeeds; permitok accepted, so live."
  claims: "a9b8871c065a947023da39492579d654c4150f7dfaef6f3465ade34e62ea894c"
related: []
---

## What happens

The token accepts a permit signature only if it recovers to the owner; an owner address holding code that answers ERC-1271 is not asked. A holder whose account takes real code loses permit, but can still call approve itself. Total supply reads 0.

## Evidence

- [Permit](https://etherscan.io/address/0x97a8d73bdc5cc23d268e871fe1018893d543e832#code) recovers the signer with ECDSA and reverts unless it equals the owner, even when the owner address holds ERC-1271 code.

## Reviewer notes

### Mechanism

recover: permit recovers the signer with ECDSA and compares it with the owner. permitok: a valid signature by the owner's key is accepted. permitbad and permitstub: a bad signature reverts with the same data whether or not the owner address holds code answering the ERC-1271 magic value. approve: the holder's direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch for owners with code: permitstub shows none for the split v, r, s permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
