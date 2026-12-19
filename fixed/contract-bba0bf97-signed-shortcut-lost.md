---
id: contract-bba0bf97-signed-shortcut-lost
format: 2
title: 'Archly Arc/WETH pool: holders whose accounts take real code lose permit'
status: candidate
severity: INFORMATIONAL
justification: Only signed approvals stop for holders who move to real code; approve stays open, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  project: archly
  code: bytecode
  code_url: https://etherscan.io/address/0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42#code
  copies: 2
  family: 84d37648183531167c9315aa214af27c
  upgradeable: 'no'
value:
  usd: 2
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity holders to call approve directly once their accounts take real code, as permit stops working
  for them.
evidence_level: bytecode
checks:
- id: name
  call: '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  fn: name()(string)
  args: []
  is: Archly DEX Volatile AMM - Arc/WETH
  says: the pool names itself the Archly DEX volatile Arc/WETH pool on chain
  for:
  - project
  - what
  - whose
- id: permit-sel
  selector: '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - evidence-2
- id: typehash
  bytecode: '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code builds the standard EIP-2612 Permit typehash
  for:
  - what
- id: sig-compare
  bytecode: '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  has: 6001600160a01b038116158015906122905750886001600160a01b0316816001600160a01b031614
  says: permit requires the address returned by the ecrecover precompile to be non-zero and equal to the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Pair: INVALID_SIGNATURE'
  says: a permit whose signature does not recover the owner reverts
  for:
  - evidence-1
  - what
- id: approve-call
  call: '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  is: 'true'
  says: any account can set an allowance by calling approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  fn: totalSupply()(uint256)
  args: []
  is: '50995710806106139053'
  says: liquidity tokens are in circulation, held by the pool's liquidity providers
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42'
  is: '928288945292464'
  says: the pool holds WETH reserves that back its liquidity tokens
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bba0bf97, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Archly Arc/WETH pool (unverified): permit requires a non-zero recovered signer equal to the owner
    (Pair: INVALID_SIGNATURE), no ERC-1271 path; direct approve works: migration notice, INFORMATIONAL (PQ-19),
    down from the study''s LOW. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-compare bytecode and bad-sig revert 'Pair: INVALID_SIGNATURE' show permit needs ecrecover == owner; approve-call returns true; name() names Archly, backing project"
  claims: "67dc23ef3f2dfa6bb223da317787535d730806ae81b163c7a7310087313066ea"
related: []
---

## What happens

This Archly Arc/WETH pool lets a holder of its liquidity token approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- The [pool's code](https://etherscan.io/address/0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42#code) accepts a permit only when the ECDSA-recovered address equals the named owner.
- The same [code](https://etherscan.io/address/0xbba0bf97d0b0fe0f2c50c421367e0ce9bbb15e42#code) has approve, which any holder calls directly with no signature.

## Reviewer notes

### Mechanism

Unverified code of a Solidly-style pair (name() is 'Archly DEX Volatile AMM - Arc/WETH', token0 Arc 0x9482c407..., token1 WETH). permit (selector 0xd505accf) checks the deadline, builds an EIP-712 domain and the standard Permit typehash with a per-owner nonce, calls the ecrecover precompile (address 1, all gas) and requires recovered != 0 and recovered == owner, else reverts 'Pair: INVALID_SIGNATURE'; it then sets the allowance. approve (0x095ea7b3) sets the same allowance for msg.sender with no signature. Under EIP-8151 an owner account with real code recovers nothing, so its permits revert; approve stays open. The pool holds the Arc and WETH reserves of its liquidity providers (WETH 928,288,945,292,464 wei at the block, 50.99 LP tokens in supply).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for owners with code: the permit path makes one static call, to the precompile at address 1, and compares its result with the owner argument (bytecode 0x2215-0x2290).
- Ruled out: a fixed gas amount: the precompile call forwards GAS, not a constant.
- Ruled out: a proxy or upgrade path: the tool reads upgradeable 'no' and no proxy; the pair has no owner function among its selectors.
- Ruled out: the dossier lists one other address with the same code (family of 2) that it does not name; this card covers this address only. Nothing called this address in the 90 days to the block (dossier lead, not a check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
