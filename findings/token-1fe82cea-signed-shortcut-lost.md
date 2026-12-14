---
id: token-1fe82cea-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder's permit signature stops working once the account takes real code; approve from the holder
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fe82cea124d1506cbf89b47b4b9d841e8fff99e'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x1fe82cea124d1506cbf89b47b4b9d841e8fff99e#code
  copies: 2
  family: 38911534b6f3fbfb0e7e3f24b2984d2b
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: ok
  call: '0x1fe82cea124d1506cbf89b47b4b9d841e8fff99e'
  says: a permit signed by the owner's own key passes
  data: '0xd505accf000000000000000000000000d2431ca38735c2fd438e2caa23f094191d89675b00000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c558bbe77dbd1ec74b16c0a942965134d8faec2254f79d71fe9492d3f6c05dda923c3bb2783257c58e5f64de12b21d377a8bfcbe9186b39700e8bf3ca899a289e'
  is: 0x
  for:
  - justification
  - what
- id: plain
  call: '0x1fe82cea124d1506cbf89b47b4b9d841e8fff99e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000d4'
  - '0x00000000000000000000000000000000000000b2'
  - 1
  - 99999999999
  - 28
  - '0x558bbe77dbd1ec74b16c0a942965134d8faec2254f79d71fe9492d3f6c05dda9'
  - '0x23c3bb2783257c58e5f64de12b21d377a8bfcbe9186b39700e8bf3ca899a289e'
  reverts_with: '0x4b800e460000000000000000000000009cb9a7d71f89bcae47c5cbfdbceb35364fb3994600000000000000000000000000000000000000000000000000000000000000d4'
  says: a signature from another key is refused for an owner with no code
  for:
  - notes
- id: stub
  call: '0x1fe82cea124d1506cbf89b47b4b9d841e8fff99e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000d4'
  - '0x00000000000000000000000000000000000000b2'
  - 1
  - 99999999999
  - 28
  - '0x558bbe77dbd1ec74b16c0a942965134d8faec2254f79d71fe9492d3f6c05dda9'
  - '0x23c3bb2783257c58e5f64de12b21d377a8bfcbe9186b39700e8bf3ca899a289e'
  override:
    '0x00000000000000000000000000000000000000d4':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e460000000000000000000000009cb9a7d71f89bcae47c5cbfdbceb35364fb3994600000000000000000000000000000000000000000000000000000000000000d4'
  says: the same call is refused with the same revert when the owner has code answering the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x1fe82cea124d1506cbf89b47b4b9d841e8fff99e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - 1
  from: '0x00000000000000000000000000000000000000d4'
  is: 'true'
  says: approve from the holder succeeds
  for:
  - justification
  - what
- id: supply
  call: '0x1fe82cea124d1506cbf89b47b4b9d841e8fff99e'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): the permit accepts the owner''s
    ECDSA signature and an ERC-1271 stub at the owner changes nothing, approve works; supply 0; the refuter was
    unsure (20 delegatecalls untraced, an empty action), no objection to a claim.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ok passes a permit by the owner's key; plain and stub revert identically with the ERC-1271 stub in place; direct approve succeeds; supply 0 states the path's state."
  claims: "9d3a5a07e61ab5c316013d2b0429f4ea633a01ac912d08ee2d0c6f95a26d6962"
related: []
---

## What happens

The contract accepts a permit when the signature recovers to the owner. A stub with code that answers the ERC-1271 magic value is not asked: the same call reverts. A holder can still call approve itself. Total supply is 0 and no one holds a balance at the block.

## Evidence

- [Contract code](https://etherscan.io/address/0x1fe82cea124d1506cbf89b47b4b9d841e8fff99e#code) bytecode; the permit call reverts for an owner with ERC-1271 code and a signature from another key.

## Reviewer notes

### Mechanism

Check ok: a permit signed by the owner's key passes with no code at the owner. Checks plain and stub: the same permit call with a signature by another key reverts identically whether or not the owner has code that answers the ERC-1271 magic value, so the signature is compared with the recovered address only. Check direct: approve from an account succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch for owners with code: checks plain and stub revert the same way with the stub in place.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
