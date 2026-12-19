---
id: contract-2c66aef1-signed-shortcut-lost
format: 2
title: Share token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose only the signed approval; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c66aef1a89cfe7b25e3011e029d8460c60dc035'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c66aef1a89cfe7b25e3011e029d8460c60dc035#code
  copies: 1
value:
  usd: 121
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x2c66aef1a89cfe7b25e3011e029d8460c60dc035'
  fn: name()(string)
  is: mortgagefi-earn-usdc-wbtc
  says: the token names itself mortgagefi-earn-usdc-wbtc
  for:
  - what
- id: permit
  selector: '0x2c66aef1a89cfe7b25e3011e029d8460c60dc035'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x2c66aef1a89cfe7b25e3011e029d8460c60dc035'
  fn: approve(address,uint256)
  says: the code has approve, the direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x2c66aef1a89cfe7b25e3011e029d8460c60dc035'
  has: 6020604051602081039080840390855afa
  says: ecrecover is called with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x2c66aef1a89cfe7b25e3011e029d8460c60dc035'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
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
- who: r-2c66aef1-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code. The dispatcher has permit (0xd505accf), nonces (0x7ecebe00), DOMAIN_SEPARATOR
    (0x3644e515) and approve (0x095ea7b3), the OpenZeppelin ERC20Permit layout. The only call to precompile 1 is
    Solidity''s ecrecover, a STATICCALL with all remaining gas (bytes 6020604051602081039080840390855afa). The ERC-1271
    selector 0x1626ba7e is absent. approve sets the caller''s allowance directly, per the decompiled code. INFORMATIONAL
    PQ-19 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks confirm permit beside a direct approve, ecrecover forwarding all gas and no ERC-1271 path; that is PQ-19, an INFORMATIONAL migration notice with impact liveness and a valid action."
  claims: "4e4c68e71011e66d93134b61c8927e2945ab3d13664dacf45247a8cf536aac34"
related: []
---

## What happens

This share token, named mortgagefi-earn-usdc-wbtc, has a permit function that checks the holder's ECDSA signature and no ERC-1271 path. A holder whose account takes real code can no longer sign a permit; it can still call approve itself. An EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x2c66aef1a89cfe7b25e3011e029d8460c60dc035#code) holds permit and approve and calls ecrecover, with no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified code. The dispatcher has permit (0xd505accf), nonces (0x7ecebe00), DOMAIN_SEPARATOR (0x3644e515) and approve (0x095ea7b3), the OpenZeppelin ERC20Permit layout. The only call to precompile 1 is Solidity's ecrecover, a STATICCALL with all remaining gas (bytes 6020604051602081039080840390855afa). The ERC-1271 selector 0x1626ba7e is absent. approve sets the caller's allowance directly, per the decompiled code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all gas (GAS before STATICCALL), so EIP-8151's price breaks nothing by itself.
- Ruled out: ERC-1271: selector 0x1626ba7e is not in the code.
- Ruled out: token in use: totalSupply is about 6.0 million base units at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
