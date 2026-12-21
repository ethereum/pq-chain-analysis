---
id: contract-2065dd60-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2065dd6095ffd9eb51d1160906e77efa3e34ddd7'
  code: bytecode
  code_url: https://etherscan.io/address/0x2065dd6095ffd9eb51d1160906e77efa3e34ddd7#code
  proxy_of: '0x081c3ebf5146f9e058d61a4181dac38777aca6aa'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit working.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x2065dd6095ffd9eb51d1160906e77efa3e34ddd7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000081c3ebf5146f9e058d61a4181dac38777aca6aa'
  says: the proxy runs the code at 0x081c3ebf
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x081c3ebf5146f9e058d61a4181dac38777aca6aa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the EIP-2612 permit function (0xd505accf)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x081c3ebf5146f9e058d61a4181dac38777aca6aa'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: ecrec
  bytecode: '0x081c3ebf5146f9e058d61a4181dac38777aca6aa'
  has: 60015afa
  says: the code calls the ecrecover precompile with all gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x081c3ebf5146f9e058d61a4181dac38777aca6aa'
  fn: approve(address,uint256)
  says: approve sets an allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x081c3ebf5146f9e058d61a4181dac38777aca6aa'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - evidence-1
  - justification
  - what
- id: no1271shift
  bytecode: '0x081c3ebf5146f9e058d61a4181dac38777aca6aa'
  has: 2c4d74fc
  absent: true
  says: nor its one-bit-shifted form
  for:
  - what
- id: supply
  call: '0x2065dd6095ffd9eb51d1160906e77efa3e34ddd7'
  fn: totalSupply()(uint256)
  is: '2006257836092887604000'
  says: the token has a supply at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2065dd60, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: permit reads no pause flag (its guards are deadline, nonce and signature only), so ''not
    paused, so permit is live'' misstates its guards; say instead that permit has no pause or other state guard
    and the token has a supply, so permit is live. (the card was edited after this answer)'
- who: reader-116, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running unverified token code (implementation 0x081c3ebf, removed as not in use): from
    the bytecode, permit recovers with ecrecover and has no ERC-1271 path, approve is the direct twin; tokens are
    in supply. PQ-19 migration notice, INFORMATIONAL, impact liveness, evidence bytecode, so a candidate with its
    open question. The refuter objected that the card treated ''not paused'' as a guard on permit; reader correction:
    that sentence now rests on supply alone and the pause checks are dropped (refuter''s answer kept as refute-before-edit.json).
    Row added from the implementation''s removal.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: permit selector and Permit typehash present, ecrecover call compiled, no ERC-1271 selector in either form, approve present; supply read; candidate with its question"
  claims: "ad36064d251af5591ee4cb4e8af99abf075181f70a2eb46ca4fee21c7d7a9431"
related: []
---

## What happens

This upgradeable token lets a holder set an allowance by a signed permit, checked with ECDSA and never through ERC-1271. Tokens are in supply, so holders have balances to approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Approve still works.

## Evidence

- The [code](https://etherscan.io/address/0x081c3ebf5146f9e058d61a4181dac38777aca6aa#code) this proxy runs has permit and approve, calls ecrecover, and has no ERC-1271 check.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy whose implementation slot holds 0x081c3ebf, a token implementation with no verified source, judged from its bytecode only. That code has the permit selector 0xd505accf, the EIP-2612 Permit typehash (the only signing typehash among its constants), one call to the ecrecover precompile with all gas (PUSH1 1, GAS, STATICCALL) after the secp256k1 half-order s check, and approve 0x095ea7b3 as the direct way to set the same allowance. Neither the ERC-1271 selector 0x1626ba7e nor its one-bit-shifted form appears, so a holder whose account has real code cannot be asked as a contract. That the recovered address is compared with the permit's owner follows the usual ERC20Permit shape and is not traced in the bytecode. At the block, totalSupply through the proxy is 2006257836092887604000 base units and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 2c4d74fc is in the implementation's runtime code.
- Ruled out: the implementation address as the card's subject: its own row was removed (initializers disabled, no supply there); this proxy is the address in use.
- Ruled out: a closed path: the supply through the proxy is not zero and paused() is false at the block.

### Questions

- The implementation has no verified source: does permit compare the recovered address with the owner, and does a pause cover permit and approve? Both rest on the bytecode's shape until source is verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
