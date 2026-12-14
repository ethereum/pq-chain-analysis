---
id: auctiontest-92d1f7e2-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses signed approvals; direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  name: Auctiontest
  code: verified
  code_url: https://etherscan.io/address/0x92d1f7e25590869cc648af1032773023bfb5a4e1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders by calling approve from the account before moving it to real code, not by permit.
evidence_level: source
checks:
- id: goodplain
  call: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  data: '0xd505accf000000000000000000000000cc594a1185cb4b97f13c692682337dd9bd16e32b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b886b5b53d39cb899b257f5cd12a8737f656acf2e964be75c662cc33afdba46ff541670e769b168d63126d6528e6f56298a953d741a1408d454ee1b72ce5475a4'
  says: a permit signed by the owner's key is accepted
  is: 0x
  for:
  - what
- id: goodstub
  call: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  data: '0xd505accf000000000000000000000000cc594a1185cb4b97f13c692682337dd9bd16e32b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b886b5b53d39cb899b257f5cd12a8737f656acf2e964be75c662cc33afdba46ff541670e769b168d63126d6528e6f56298a953d741a1408d454ee1b72ce5475a4'
  says: the same permit is accepted when the owner's address holds code that answers the ERC-1271 magic value
  is: 0x
  override:
    '0xcc594a1185cb4b97f13c692682337dd9bd16e32b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
- id: badplain
  call: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  data: '0xd505accf000000000000000000000000cc594a1185cb4b97f13c692682337dd9bd16e32b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c72435e10c9994d4548811261c9b864d00410e2ad8f3ec687ef5041f6928899031a8dccb51f2a10219202263ae63cb31bfd2d1d3b545078e1338cc98669eef2e9'
  says: a permit signed by another key is refused
  reverts_with: '0x4b800e46'
  for:
  - what
- id: badstub
  call: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  data: '0xd505accf000000000000000000000000cc594a1185cb4b97f13c692682337dd9bd16e32b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c72435e10c9994d4548811261c9b864d00410e2ad8f3ec687ef5041f6928899031a8dccb51f2a10219202263ae63cb31bfd2d1d3b545078e1338cc98669eef2e9'
  says: the same wrong-key permit is still refused when the owner's address holds code that answers the ERC-1271
    magic value
  reverts_with: '0x4b800e46'
  override:
    '0xcc594a1185cb4b97f13c692682337dd9bd16e32b':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approve
  call: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0xcc594a1185cb4b97f13c692682337dd9bd16e32b'
  is: true
  says: the same address can approve directly by calling approve itself
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  fn: totalSupply()(uint256)
  is: 686714788799697637483136713
  says: total supply is 686714788799697637483136713, so the token has holders
  for:
  - what
- id: nm
  call: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  fn: name()(string)
  is: Auctiontest
  says: the token's name reads Auctiontest
  for:
  - name
- id: decl
  source: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  file: Auctiontest.sol
  line: 5174
  has: contract Auctiontest is ERC20, ERC20Burnable, AccessControl, ERC20Permit {
  says: the contract is named Auctiontest
  for:
  - name
- id: rec
  source: '0x92d1f7e25590869cc648af1032773023bfb5a4e1'
  file: Auctiontest.sol
  lines:
  - 5144
  - 5147
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and refuses unless it equals the owner argument, with no ERC-1271
    call
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x92d1f7e2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rec reads ECDSA.recover compared to owner with revert; badplain/badstub refuse wrong key with and without ERC-1271 stub; approve works directly; supply and name read."
  claims: "21b63cce886fd05f257470c99bd1522581b819382591eb29df3d6edd225d7c38"
related: []
---

## What happens

A permit is accepted only when its signature recovers to the owner address; a wrong-key signature fails even when the owner address holds code answering ERC-1271. Holders whose accounts take real code lose permit; calling approve directly still works. Total supply is 686714788799697637483136713.

## Evidence

- [permit](https://etherscan.io/address/0x92d1f7e25590869cc648af1032773023bfb5a4e1#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

rec shows permit recovering the signer with ECDSA and comparing it to the owner argument. goodplain and goodstub accept a valid signature; badplain and badstub refuse a wrong-key signature with and without ERC-1271-answering code at the owner, so the owner's code is never asked. approve shows the direct call from the same address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub refuses a wrong signature although the owner address answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
