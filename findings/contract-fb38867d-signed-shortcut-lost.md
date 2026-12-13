---
id: contract-fb38867d-signed-shortcut-lost
format: 2
title: Wrapped Iskander Coin holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Permit accepts only a holder's ECDSA signature; a holder with real code keeps approve, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb38867d064df981f159b886007f1273a346b0bb'
  code: bytecode
  code_url: https://etherscan.io/address/0xfb38867d064df981f159b886007f1273a346b0bb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 191
impact: liveness
action: Tell holders that permit stops working once their account takes real code, and that a direct approve still
  works.
evidence_level: bytecode
checks:
- id: name
  call: '0xfb38867d064df981f159b886007f1273a346b0bb'
  fn: symbol()(string)
  is: wISK
  says: the token's symbol is wISK
  for:
  - what
- id: supply
  call: '0xfb38867d064df981f159b886007f1273a346b0bb'
  fn: totalSupply()(uint256)
  is: '23867275000000'
  says: the token has a supply held by its holders
  for:
  - whose
- id: typehash
  bytecode: '0xfb38867d064df981f159b886007f1273a346b0bb'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - evidence-1
- id: permit-ok
  call: '0xfb38867d064df981f159b886007f1273a346b0bb'
  data: '0xd505accf0000000000000000000000009965507d1a55bcc2695c58ba16fb37d819b0a4dc000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c83185ae5658c88e9bf79d3adf2049443e2b6fbb0b282ee1ba91eaba92630911f6b43ca06aebd8813fd0a5f4250a47ec7e42f715527c76f7637e96146b3af157f'
  is: 0x
  says: a permit signed with ECDSA by the holder's key succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xfb38867d064df981f159b886007f1273a346b0bb'
  data: '0xd505accf0000000000000000000000009965507d1a55bcc2695c58ba16fb37d819b0a4dc000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c83185ae5658c88e9bf79d3adf2049443e2b6fbb0b282ee1ba91eaba92630911f6b43ca06aebd8813fd0a5f4250a47ec7e42f715527c76f7637e96146b3af157f'
  reverts_with: '0x4b800e460000000000000000000000004588ba67b2ec382a7b154115b4f8d1f30b8228ca0000000000000000000000009965507d1a55bcc2695c58ba16fb37d819b0a4dc'
  says: a signature that recovers another address than the owner is refused with ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xfb38867d064df981f159b886007f1273a346b0bb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no1271legacy
  bytecode: '0xfb38867d064df981f159b886007f1273a346b0bb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-2
  - what
- id: approve
  call: '0xfb38867d064df981f159b886007f1273a346b0bb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1000'
  from: '0x9965507D1a55bcC2695C58ba16FB37d819B0A4dc'
  is: 'true'
  says: a holder sets an allowance by calling approve directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb38867d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Wrapped Iskander Coin (unverified): permit''s only signature check is the ecrecover precompile
    with all gas, no ERC-1271; direct approve stays open; not paused. PQ-19, INFORMATIONAL (re-rated from LOW),
    candidate on bytecode evidence. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok succeeds and permit-bad reverts ERC2612InvalidSigner at 26438999; no 1271 selectors; direct approve returns true; name() is Wrapped Iskander Coin"
  claims: "b9493b4488d71df81974f78ea857ac6afce262fd911caf42b02f751a2d88fcc2"
related: []
---

## What happens

Wrapped Iskander Coin (wISK) is a token whose permit sets an allowance when the holder signs it with ECDSA. A holder whose account moves to real code can no longer use permit; the direct approve call stays open to it.

## Evidence

- [permit](https://etherscan.io/address/0xfb38867d064df981f159b886007f1273a346b0bb#code) accepts a holder's ECDSA signature and rejects one that recovers another address.
- The [code](https://etherscan.io/address/0xfb38867d064df981f159b886007f1273a346b0bb#code) holds no ERC-1271 selector, and approve works by a direct call.

## Reviewer notes

### Mechanism

Unverified code (6,239 bytes) with the selectors of an OpenZeppelin 5 ERC20Permit token with AccessControl, Pausable, mint and burn, plus mintWrapped(address,uint256,string) and two unnamed functions (0x74c30f28, 0xa0892ffb). The only STATICCALL in the code (offset 0x1194) is ECDSA.tryRecover's call to the precompile, with the high-s check before it. Its wrapper (0x0ee5) has one caller, at 0x09d3, inside permit: after the deadline check (ERC2612ExpiredSignature) it hashes the permit typehash with the owner's nonce, recovers the signer, and reverts with ERC2612InvalidSigner unless it equals owner, then approves. A simulated permit signed by a public test key (nonce 0 here) at block 26,438,999 succeeds; the same signature with a changed value reverts with ERC2612InvalidSigner. approve(address,uint256) sets the same allowance by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and the code makes no call other than the one STATICCALL to the precompile.
- Ruled out: another signed function: the recovery wrapper has one caller, inside permit; mintWrapped and the two unnamed functions do not reach it.
- Ruled out: a closed path: paused() is false at the block and a simulated permit succeeds there; the address had 191 calling transactions in the 90 days to the block (dossier lead, not cited).
- Ruled out: unused implementation: the address is not a proxy target in the scan, has no copies, and holds its own supply and name.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
